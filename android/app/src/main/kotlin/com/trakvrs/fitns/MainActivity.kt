package com.trakvrs.fitns

import android.Manifest
import android.content.ContentValues
import android.content.Intent
import android.content.pm.PackageManager
import android.hardware.Sensor
import android.hardware.SensorManager
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.os.PowerManager
import android.provider.MediaStore
import android.provider.OpenableColumns
import android.provider.Settings
import android.view.WindowManager
import com.google.zxing.integration.android.IntentIntegrator
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

/**
 * Hosts the sensor bridges. No plugins: a step counter, an accelerometer and
 * a proximity sensor are a few hundred lines here, where a plugin would bring
 * Google Play Services or a dependency F-Droid has to vet.
 *
 * Channel names must match `lib/core/steps/step_sensor.dart` and
 * `lib/core/motion/motion_sensors.dart` byte for byte — no test can cover
 * the pairing.
 */
class MainActivity : FlutterActivity() {
    private var pendingPermission: MethodChannel.Result? = null

    /** Backup file being saved: the Dart call to answer, and what to write. */
    private var pendingSave: Pair<MethodChannel.Result, String>? = null
    private var pendingOpen: MethodChannel.Result? = null
    private var pendingNotifications: MethodChannel.Result? = null

    /** A progress photo being taken or picked, and the camera's target. */
    private var pendingPhoto: MethodChannel.Result? = null
    private var pendingLibrary: MethodChannel.Result? = null
    private var pendingHeart: MethodChannel.Result? = null
    private var cameraUri: Uri? = null
    private var pendingScan: MethodChannel.Result? = null

    /** The water channel, to tell Dart about drinks logged from a notification. */
    private var water: MethodChannel? = null

    /** A page a notification opened FITNS on, until Dart asks for it. */
    private var pendingPage: String? = null

    /** Songs being picked to import, and the player that plays them. */
    private var pendingMusic: MethodChannel.Result? = null
    private var music: MusicPlayer? = null

    private var conectr: ConectrBridge? = null

    /** Health Connect, on Android 8+ only — the class isn't touched below. */
    private val health: HealthBridge? by lazy {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) HealthBridge(this) else null
    }

    override fun onResume() {
        super.onResume()
        inForeground = true
        RestAlert.hide(this)
        // Put the Start ride button back if it was swiped away, and point
        // Start ride (bar, widget) at the app until location is allowed.
        RideControls.refresh(this)
    }

    override fun onPause() {
        inForeground = false
        RestAlert.showCountdown(this)
        super.onPause()
    }

    override fun onDestroy() {
        // The music plays on in its own service (MusicService.kt); only the
        // line to Dart goes.
        MusicEngine.onChange = null
        HeartRate.onChange = null
        HeartRate.onFound = null
        music = null
        conectr?.close()
        conectr = null
        WaterBar.onLogged = null
        water = null
        super.onDestroy()
    }

    /** Opened again from a notification while already running. */
    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val page = takeOpen(intent) ?: return
        water?.invokeMethod("open", page)
    }

    /** The page a notification asked FITNS to open, read once. */
    private fun takeOpen(intent: Intent?): String? {
        if (intent == null) return null
        if (conectr?.openedForSuggestion(intent) == true) return "today"
        val page = intent.getStringExtra(WaterBar.EXTRA_OPEN) ?: return null
        intent.removeExtra(WaterBar.EXTRA_OPEN)
        return page
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        val sensors = getSystemService(SENSOR_SERVICE) as SensorManager

        MethodChannel(messenger, STEP_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "status" -> result.success(status(sensors))
                "requestPermission" -> requestPermission(sensors, result)
                // Once the user has said "don't ask again", only the app's
                // system settings page can grant it.
                "openSettings" -> {
                    startActivity(
                        Intent(
                            Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                            Uri.fromParts("package", packageName, null),
                        ),
                    )
                    result.success(null)
                }
                "setBackgroundCounting" -> {
                    val on = call.arguments as? Boolean ?: false
                    StepLog.setAllDay(this, on)
                    if (on) StepCounterService.start(this) else StepCounterService.stop(this)
                    result.success(null)
                }
                "drainLog" -> result.success(StepLog.drain(this))
                // Walks and runs that logged themselves (AutoDetect.kt).
                "drainDetected" -> result.success(AutoDetect.drain(this))
                "autoDetect" -> result.success(
                    AutoDetect.settings(this) + mapOf(
                        "service" to (StepLog.isAllDay(this) && StepCounterService.canCount(this)),
                        "accelerometer" to (sensors.getDefaultSensor(Sensor.TYPE_ACCELEROMETER) != null),
                    ),
                )
                "setAutoDetect" -> {
                    val kind = call.argument<String>("kind") ?: ""
                    val on = call.argument<Boolean>("on") ?: true
                    AutoDetect.set(this, kind, on)
                    result.success(null)
                }
                // Screen-off breaks, for automatic sleep (ScreenLog.kt).
                "drainScreen" -> result.success(ScreenLog.drain(this) + ScreenLog.fromUsage(this))
                "sleepStatus" -> result.success(
                    mapOf(
                        "usageAccess" to ScreenLog.usageAccess(this),
                        "service" to (StepLog.isAllDay(this) && StepCounterService.canCount(this)),
                    ),
                )
                "openUsageAccess" -> {
                    ScreenLog.openUsageAccess(this)
                    result.success(null)
                }
                // Battery savers (ColorOS, MIUI, One UI...) kill background
                // services of optimized apps: then steps stop counting.
                "batteryRestricted" -> result.success(batteryRestricted())
                "allowBackground" -> {
                    allowBackground()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        EventChannel(messenger, STEP_EVENTS).setStreamHandler(StepCounterStream(this, sensors))

        MethodChannel(messenger, RIDE_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "available" -> result.success(RideService.available(this))
                "locationAllowed" -> result.success(RideService.locationAllowed(this))
                "requestLocation" -> requestLocation(result)
                // Asked for before and refused for good: only Settings can allow it.
                "locationBlocked" -> result.success(
                    !RideService.locationAllowed(this) &&
                        getSharedPreferences("fitns_ride", MODE_PRIVATE).getBoolean("askedLocation", false) &&
                        !shouldShowRequestPermissionRationale(Manifest.permission.ACCESS_FINE_LOCATION),
                )
                "locationOn" -> result.success(locationOn())
                "hasGps" -> result.success(RideService.hasGps(this))
                "locationAllowed" -> result.success(RideService.locationAllowed(this))
                "openLocationSettings" -> {
                    try {
                        startActivity(Intent(android.provider.Settings.ACTION_LOCATION_SOURCE_SETTINGS))
                    } catch (e: Exception) {
                        // No such screen on this phone.
                    }
                    result.success(null)
                }
                "start" -> result.success(RideService.start(this))
                // The Quick Settings tile, offered in one tap (Android 13+).
                "canAddTile" -> result.success(Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU)
                "addTile" -> addRideTile(result)
                // The Start ride button in the notification bar.
                "barOn" -> result.success(RideBar.isOn(this))
                "setBar" -> {
                    RideBar.setOn(this, call.argument<Boolean>("on") == true)
                    result.success(null)
                }
                "stop" -> {
                    RideService.stop(this)
                    result.success(null)
                }
                "status" -> result.success(RideService.status(this))
                "finished" -> result.success(RideService.finished(this))
                "forgetFinished" -> {
                    (call.arguments as? Number)?.let { RideService.forgetFinished(this, it.toLong()) }
                    result.success(null)
                }
                "clear" -> {
                    RideService.clear(this)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, MOTION_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "available" -> result.success(
                    mapOf(
                        "accelerometer" to (sensors.getDefaultSensor(Sensor.TYPE_ACCELEROMETER) != null),
                        "proximity" to (sensors.getDefaultSensor(Sensor.TYPE_PROXIMITY) != null),
                    ),
                )
                // While counting reps the phone sits in a pocket or on the
                // floor; a screen timeout would stop the sensors with it.
                "keepScreenOn" -> {
                    if (call.arguments as? Boolean == true) {
                        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    } else {
                        window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        // Backups go through Android's own save / open pickers: the user
        // chooses where (Downloads, Drive, a USB stick) and no storage
        // permission is needed at all.
        MethodChannel(messenger, FILE_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "saveText" -> {
                    pendingSave?.first?.success(false)
                    pendingSave = result to (call.argument<String>("content") ?: "")
                    startActivityForResult(
                        Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            type = call.argument<String>("mime") ?: "application/json"
                            putExtra(Intent.EXTRA_TITLE, call.argument<String>("name"))
                        },
                        SAVE_REQUEST,
                    )
                }
                "openText" -> {
                    pendingOpen?.success(null)
                    pendingOpen = result
                    startActivityForResult(
                        Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            // Some file managers label .json as plain text or
                            // as unknown binary; accept all three.
                            type = "*/*"
                            putExtra(
                                Intent.EXTRA_MIME_TYPES,
                                arrayOf("application/json", "text/plain", "application/octet-stream"),
                            )
                        },
                        OPEN_REQUEST,
                    )
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, REST_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "schedule" -> {
                    RestAlert.schedule(this, (call.arguments as Number).toLong())
                    result.success(null)
                }
                "cancel" -> {
                    RestAlert.cancel(this)
                    result.success(null)
                }
                "ring" -> {
                    RestAlert.ring(this)
                    result.success(null)
                }
                "setRing" -> {
                    RestAlert.setRing(this, call.arguments as Boolean)
                    result.success(null)
                }
                "status" -> result.success(
                    mapOf(
                        "notifications" to notificationsAllowed(),
                        "onTime" to RestAlert.canAlertOnTime(this),
                    ),
                )
                "requestNotifications" -> {
                    if (notificationsAllowed()) {
                        result.success(true)
                    } else {
                        pendingNotifications?.success(false)
                        pendingNotifications = result
                        requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), NOTIFY_REQUEST)
                    }
                }
                "openAlarmSettings" -> {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        startActivity(
                            Intent(
                                Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM,
                                Uri.fromParts("package", packageName, null),
                            ),
                        )
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        // Progress photos go through the phone's own camera app and photo
        // picker, so FITNS needs neither the camera nor storage permission.
        val photos = MethodChannel(messenger, PHOTO_METHODS)
        photos.setMethodCallHandler { call, result ->
            when (call.method) {
                "canTake" -> result.success(canTakePhoto())
                "take" -> takePhoto(result)
                "pick" -> pickPhoto(result)
                "hasCamera" -> result.success(packageManager.hasSystemFeature(PackageManager.FEATURE_CAMERA_ANY))
                "poseCamera" -> {
                    pendingPhoto?.success(null)
                    pendingPhoto = result
                    startActivityForResult(
                        Intent(this, PoseCameraActivity::class.java)
                            .putExtra(PoseCameraActivity.POSE, call.argument<String>("pose"))
                            .putExtra(PoseCameraActivity.GHOST, call.argument<String>("ghost"))
                            .putExtra(PoseCameraActivity.STEP, call.argument<String>("step")),
                        POSE_CAMERA_REQUEST,
                    )
                }
                "makeVideo" -> {
                    val spec = TransformationVideo.parse(call.arguments as? Map<*, *> ?: emptyMap<String, Any>())
                    Thread {
                        try {
                            val link = TransformationVideo.make(this, spec) { done ->
                                runOnUiThread { photos.invokeMethod("videoProgress", done) }
                            }
                            runOnUiThread { result.success(link) }
                        } catch (e: Exception) {
                            runOnUiThread { result.error("video_failed", e.message, null) }
                        }
                    }.start()
                }
                "saveImage" -> {
                    val bytes = call.argument<ByteArray>("bytes")
                    if (bytes == null) {
                        result.success(null)
                    } else {
                        Thread {
                            val link = try { saveImage(bytes) } catch (e: Exception) { null }
                            runOnUiThread { result.success(link) }
                        }.start()
                    }
                }
                "share" -> result.success(
                    shareFile(call.argument<String>("uri") ?: "", call.argument<String>("mime") ?: "*/*"),
                )
                "open" -> result.success(
                    openFile(call.argument<String>("uri") ?: "", call.argument<String>("mime") ?: "*/*"),
                )
                else -> result.notImplemented()
            }
        }

        // Food barcodes, with ZXing's scanner screen — it asks for the
        // camera itself, the first time.
        MethodChannel(messenger, BARCODE_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "scan" -> {
                    pendingScan?.success(null)
                    pendingScan = result
                    IntentIntegrator(this).apply {
                        setDesiredBarcodeFormats(
                            listOf("EAN_13", "EAN_8", "UPC_A", "UPC_E", "CODE_128"),
                        )
                        setPrompt("Point at the barcode on the packet")
                        setBeepEnabled(false)
                        setOrientationLocked(false)
                    }.initiateScan()
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, HEALTH_METHODS).setMethodCallHandler { call, result ->
            val bridge = health
            when {
                bridge != null -> bridge.handle(call, result)
                call.method == "status" -> result.success("unavailable")
                else -> result.success(null)
            }
        }

        // Text handed to another app: the AI food prompt to ChatGPT, Gemini
        // or whatever the person picks.
        MethodChannel(messenger, SHARE_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "send" -> result.success(
                    sendText(call.argument<String>("text") ?: "", call.argument<String>("package")),
                )
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, WIDGET_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "update" -> {
                    FitnsWidget.save(this, call.arguments as? Map<*, *> ?: emptyMap<String, Any>())
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        // A Bluetooth heart-rate strap: find it, keep it connected, and say
        // the average and peak for a workout or ride afterwards.
        val heartChannel = MethodChannel(messenger, HEART_METHODS)
        HeartRate.onChange = { state -> heartChannel.invokeMethod("state", state) }
        HeartRate.onFound = { found -> heartChannel.invokeMethod("found", found) }
        heartChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "available" -> result.success(HeartRate.available(this))
                "allowed" -> result.success(HeartRate.allowed(this))
                "enabled" -> result.success(HeartRate.enabled(this))
                "request" -> {
                    if (HeartRate.allowed(this)) return@setMethodCallHandler result.success(true)
                    pendingHeart?.success(false)
                    pendingHeart = result
                    requestPermissions(HeartRate.permissions(), HEART_REQUEST)
                }
                "scan" -> result.success(HeartRate.scan(this))
                "stopScan" -> { HeartRate.stopScan(this); result.success(null) }
                "connect" -> {
                    HeartRate.connect(this, call.argument<String>("address") ?: "", call.argument<String>("name"))
                    result.success(null)
                }
                "connectSaved" -> { HeartRate.connectSaved(this); result.success(null) }
                "forget" -> { HeartRate.forget(this); result.success(null) }
                "state" -> result.success(HeartRate.state())
                "summary" -> result.success(
                    HeartRate.summary(
                        call.argument<Number>("from")?.toLong() ?: 0L,
                        call.argument<Number>("to")?.toLong() ?: Long.MAX_VALUE,
                    ),
                )
                else -> result.notImplemented()
            }
        }

        // Workout music: songs the user imported, played here, and shortcuts
        // into their streaming apps.
        val musicChannel = MethodChannel(messenger, MUSIC_METHODS)
        val player = MusicPlayer(this, musicChannel)
        music = player
        MusicEngine.onChange = { state -> musicChannel.invokeMethod("state", state) }
        musicChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "pick" -> {
                    pendingMusic?.success(emptyList<Any>())
                    pendingMusic = result
                    startActivityForResult(
                        Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                            addCategory(Intent.CATEGORY_OPENABLE)
                            type = "audio/*"
                            putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
                        },
                        PICK_MUSIC_REQUEST,
                    )
                }
                // The player (MusicEngine.kt) holds the whole queue, in a
                // media session: notification, lock screen and headset work
                // with FITNS closed.
                "setQueue" -> {
                    MusicEngine.setQueue(
                        this,
                        call.argument<List<Any?>>("songs") ?: emptyList<Any?>(),
                        call.argument<Number>("index")?.toInt() ?: 0,
                        call.argument<Number>("positionMs")?.toLong() ?: 0L,
                        call.argument<Boolean>("play") == true,
                    )
                    result.success(MusicEngine.state())
                }
                "play", "resume" -> { MusicEngine.play(this); result.success(null) }
                "pause" -> { MusicEngine.pause(); result.success(null) }
                "next" -> { MusicEngine.next(); result.success(null) }
                "previous" -> { MusicEngine.previous(); result.success(null) }
                "seekTo" -> {
                    MusicEngine.seekTo(
                        call.argument<Number>("index")?.toInt() ?: 0,
                        call.argument<Number>("ms")?.toLong() ?: 0L,
                    )
                    MusicEngine.play(this)
                    result.success(null)
                }
                "stop" -> { MusicEngine.stop(); result.success(null) }
                "volume" -> {
                    MusicEngine.setVolume(call.argument<Double>("value") ?: 1.0)
                    result.success(null)
                }
                "shuffle" -> { MusicEngine.setShuffle(call.argument<Boolean>("on") == true); result.success(null) }
                "repeat" -> { MusicEngine.setRepeat(call.argument<String>("mode") ?: "all"); result.success(null) }
                "speed" -> { MusicEngine.setSpeed(call.argument<Double>("value") ?: 1.0); result.success(null) }
                "skipSilence" -> { MusicEngine.setSkipSilence(call.argument<Boolean>("on") == true); result.success(null) }
                "pauseAtEnd" -> { MusicEngine.pauseAtEnd = call.argument<Boolean>("on") == true; result.success(null) }
                "insert" -> {
                    MusicEngine.insert(
                        this,
                        call.argument<Number>("at")?.toInt() ?: 0,
                        call.argument<List<Any?>>("songs") ?: emptyList<Any?>(),
                    )
                    result.success(null)
                }
                "removeAt" -> { MusicEngine.removeAt(call.argument<Number>("index")?.toInt() ?: -1); result.success(null) }
                "move" -> {
                    MusicEngine.move(
                        call.argument<Number>("from")?.toInt() ?: -1,
                        call.argument<Number>("to")?.toInt() ?: -1,
                    )
                    result.success(null)
                }
                "state" -> result.success(MusicEngine.state())
                "position" -> result.success(MusicEngine.position())
                "seek" -> {
                    MusicEngine.seek(call.argument<Number>("ms")?.toLong() ?: 0L)
                    result.success(null)
                }
                "soundOptions" -> result.success(MusicEngine.soundOptions())
                "sound" -> { MusicEngine.applySound(call.arguments as? Map<*, *>); result.success(null) }
                // The songs on this phone (MusicLibrary.kt).
                "libraryAllowed" -> result.success(MusicLibrary.allowed(this))
                "requestLibrary" -> {
                    if (MusicLibrary.allowed(this)) {
                        result.success(true)
                    } else {
                        pendingLibrary?.success(false)
                        pendingLibrary = result
                        requestPermissions(arrayOf(MusicLibrary.permission), LIBRARY_REQUEST)
                    }
                }
                "library" -> Thread {
                    val songs = MusicLibrary.songs(this)
                    runOnUiThread { result.success(songs) }
                }.start()
                "albumArt" -> {
                    val album = call.argument<Number>("albumId")?.toLong() ?: 0L
                    val size = call.argument<Number>("size")?.toInt() ?: 200
                    Thread {
                        val art = MusicLibrary.albumArt(this, album, size)
                        runOnUiThread { result.success(art) }
                    }.start()
                }
                "installed" -> result.success(
                    player.installed(call.argument<List<String>>("packages") ?: emptyList()),
                )
                "open" -> result.success(player.open(call.argument<String>("package")))
                "position" -> result.success(player.position())
                "seek" -> {
                    player.seek(call.argument<Number>("ms")?.toInt() ?: 0)
                    result.success(null)
                }
                "details" -> player.details(call.argument<String>("uri") ?: "") { result.success(it) }
                "mediaKey" -> result.success(player.mediaKey(call.argument<String>("key") ?: ""))
                else -> result.notImplemented()
            }
        }

        // CONECTR: backups, AI apps and ExoMaps' trips (ConectrBridge.kt).
        val conectrChannel = MethodChannel(messenger, CONECTR_METHODS)
        val bridge = ConectrBridge(applicationContext, conectrChannel)
        conectr = bridge
        conectrChannel.setMethodCallHandler(bridge)

        // Water in the notification bar (WaterBar.kt).
        pendingPage = takeOpen(intent)
        val waterChannel = MethodChannel(messenger, WATER_METHODS)
        water = waterChannel
        WaterBar.onLogged = { waterChannel.invokeMethod("logged", null) }
        waterChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "update" -> {
                    WaterBar.update(this, call.arguments as? Map<*, *> ?: emptyMap<String, Any>())
                    result.success(null)
                }
                "drain" -> result.success(WaterBar.drain(this))
                "takeOpen" -> {
                    result.success(pendingPage)
                    pendingPage = null
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, VOICE_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "say" -> {
                    Voice.say(this, call.arguments as? String ?: "")
                    result.success(null)
                }
                "stop" -> {
                    Voice.stop()
                    result.success(null)
                }
                "setEnabled" -> {
                    Voice.setEnabled(this, call.arguments == true)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(messenger, REMINDER_METHODS).setMethodCallHandler { call, result ->
            when (call.method) {
                "sync" -> {
                    Reminders.sync(this, call.arguments as? String ?: "[]")
                    result.success(null)
                }
                // What's done today: those reminders stay quiet.
                "done" -> {
                    Reminders.done(
                        this,
                        call.argument<String>("day") ?: "",
                        call.argument<List<String>>("meals") ?: emptyList(),
                        call.argument<Boolean>("trained") == true,
                    )
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        // 100 Hz: a landing impact lasts only a few tens of milliseconds.
        EventChannel(messenger, ACCELEROMETER_EVENTS)
            .setStreamHandler(MotionStream(sensors, Sensor.TYPE_ACCELEROMETER, 10_000))
        EventChannel(messenger, PROXIMITY_EVENTS)
            .setStreamHandler(MotionStream(sensors, Sensor.TYPE_PROXIMITY, SensorManager.SENSOR_DELAY_GAME))
    }

    /**
     * The camera hands its photo over through a gallery entry FITNS creates
     * and deletes again — possible without a permission from Android 10.
     */
    private fun canTakePhoto(): Boolean =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q &&
            Intent(MediaStore.ACTION_IMAGE_CAPTURE).resolveActivity(packageManager) != null

    private fun takePhoto(result: MethodChannel.Result) {
        if (!canTakePhoto()) return result.success(null)
        pendingPhoto?.success(null)
        val values = ContentValues().apply {
            put(MediaStore.MediaColumns.DISPLAY_NAME, "fitns_${System.currentTimeMillis()}.jpg")
            put(MediaStore.MediaColumns.MIME_TYPE, "image/jpeg")
            put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/FITNS")
        }
        val uri = contentResolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values)
            ?: return result.success(null)
        pendingPhoto = result
        cameraUri = uri
        startActivityForResult(
            Intent(MediaStore.ACTION_IMAGE_CAPTURE).putExtra(MediaStore.EXTRA_OUTPUT, uri),
            CAMERA_REQUEST,
        )
    }

    /** PNG [bytes] into Pictures/FITNS; returns their link. */
    private fun saveImage(bytes: ByteArray): String? {
        val name = "FITNS ${System.currentTimeMillis()}.png"
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val values = ContentValues().apply {
                put(MediaStore.MediaColumns.DISPLAY_NAME, name)
                put(MediaStore.MediaColumns.MIME_TYPE, "image/png")
                put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/FITNS")
            }
            val uri = contentResolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values) ?: return null
            contentResolver.openOutputStream(uri)?.use { it.write(bytes) }
            return uri.toString()
        }
        val dir = getExternalFilesDir(Environment.DIRECTORY_PICTURES) ?: filesDir
        val file = java.io.File(dir, name)
        file.writeBytes(bytes)
        return Uri.fromFile(file).toString()
    }

    /** The share sheet for a saved picture or video. */
    private fun shareFile(link: String, mime: String): Boolean = try {
        val send = Intent(Intent.ACTION_SEND)
            .setType(mime)
            .putExtra(Intent.EXTRA_STREAM, Uri.parse(link))
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        startActivity(Intent.createChooser(send, null))
        true
    } catch (e: Exception) {
        false
    }

    /** A saved picture or video, in the phone's player or gallery. */
    private fun openFile(link: String, mime: String): Boolean = try {
        startActivity(
            Intent(Intent.ACTION_VIEW)
                .setDataAndType(Uri.parse(link), mime)
                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION),
        )
        true
    } catch (e: Exception) {
        false
    }

    private fun pickPhoto(result: MethodChannel.Result) {
        pendingPhoto?.success(null)
        pendingPhoto = result
        val intent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            Intent(MediaStore.ACTION_PICK_IMAGES)
        } else {
            Intent(Intent.ACTION_GET_CONTENT).apply {
                addCategory(Intent.CATEGORY_OPENABLE)
                type = "image/*"
            }
        }
        startActivityForResult(intent, PICK_PHOTO_REQUEST)
    }

    /** Saves [uri] into private storage off the main thread, answers Dart. */
    private fun savePhoto(
        uri: Uri,
        result: MethodChannel.Result,
        picked: Boolean = false,
        then: () -> Unit = {},
    ) {
        Thread {
            try {
                // A picked photo keeps the day it was taken, not the day it
                // was added; a fresh one is now.
                val takenAt = if (picked) PhotoFiles.takenAt(this, uri) else null
                val path = PhotoFiles.save(this, uri)
                runOnUiThread { result.success(mapOf("path" to path, "takenAt" to takenAt)) }
            } catch (e: Exception) {
                runOnUiThread { result.error("photo_failed", e.message, null) }
            } finally {
                then()
            }
        }.start()
    }

    /** Asks the system to add the Bike ride tile; answers whether it's there. */
    private fun addRideTile(result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) return result.success(false)
        val bar = getSystemService(android.app.StatusBarManager::class.java)
            ?: return result.success(false)
        try {
            bar.requestAddTileService(
                android.content.ComponentName(this, RideTile::class.java),
                getString(R.string.ride_tile_label),
                android.graphics.drawable.Icon.createWithResource(this, R.drawable.ic_w_bike),
                mainExecutor,
            ) { answer ->
                result.success(
                    answer == android.app.StatusBarManager.TILE_ADD_REQUEST_RESULT_TILE_ADDED ||
                        answer == android.app.StatusBarManager.TILE_ADD_REQUEST_RESULT_TILE_ALREADY_ADDED,
                )
            }
        } catch (e: Exception) {
            result.success(false)
        }
    }

    private fun batteryRestricted(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return false
        val power = getSystemService(POWER_SERVICE) as PowerManager
        return !power.isIgnoringBatteryOptimizations(packageName)
    }

    /** Asks to leave FITNS out of battery optimization; else opens the list. */
    private fun allowBackground() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.M) return
        val ask = Intent(
            Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS,
            Uri.parse("package:$packageName"),
        )
        try {
            startActivity(ask)
        } catch (e: Exception) {
            try {
                startActivity(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS))
            } catch (e: Exception) {
                startActivity(
                    Intent(
                        Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                        Uri.fromParts("package", packageName, null),
                    ),
                )
            }
        }
    }

    /** Notifications only became a runtime permission in Android 13. */
    private fun notificationsAllowed(): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU ||
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
            PackageManager.PERMISSION_GRANTED

    /** `unavailable` (no sensor), `denied` or `granted`. */
    private fun status(sensors: SensorManager): String = when {
        sensors.getDefaultSensor(Sensor.TYPE_STEP_COUNTER) == null -> "unavailable"
        StepCounterService.canCount(this) -> "granted"
        else -> "denied"
    }

    private fun requestPermission(sensors: SensorManager, result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q || StepCounterService.canCount(this)) {
            result.success(status(sensors))
            return
        }
        // A second request while the dialog is up would orphan the first.
        pendingPermission?.success(status(sensors))
        pendingPermission = result
        requestPermissions(arrayOf(Manifest.permission.ACTIVITY_RECOGNITION), PERMISSION_REQUEST)
    }

    private var pendingLocation: MethodChannel.Result? = null

    /** Asks for GPS for bike rides; resolves to whether it's allowed. */
    /**
     * Sends [text] to [pkg] (ChatGPT, Gemini), or to the app the person
     * picks when [pkg] is null. False if that app isn't installed.
     */
    private fun sendText(text: String, pkg: String?): Boolean {
        val send = Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, text)
        return try {
            if (pkg == null) {
                startActivity(Intent.createChooser(send, "Send to an AI app"))
            } else {
                startActivity(send.setPackage(pkg))
            }
            true
        } catch (e: android.content.ActivityNotFoundException) {
            false
        }
    }

    /** The phone's location (GPS) switch is on. */
    private fun locationOn(): Boolean {
        val manager = getSystemService(LOCATION_SERVICE) as android.location.LocationManager
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            manager.isLocationEnabled
        } else {
            manager.isProviderEnabled(android.location.LocationManager.GPS_PROVIDER)
        }
    }

    private fun requestLocation(result: MethodChannel.Result) {
        if (RideService.locationAllowed(this) || !RideService.hasGps(this)) {
            result.success(RideService.locationAllowed(this))
            return
        }
        pendingLocation?.success(false)
        pendingLocation = result
        getSharedPreferences("fitns_ride", MODE_PRIVATE).edit().putBoolean("askedLocation", true).apply()
        requestPermissions(
            arrayOf(
                Manifest.permission.ACCESS_FINE_LOCATION,
                Manifest.permission.ACCESS_COARSE_LOCATION,
            ),
            LOCATION_REQUEST,
        )
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == LOCATION_REQUEST) {
            pendingLocation?.success(RideService.locationAllowed(this))
            pendingLocation = null
            return
        }
        if (requestCode == HEART_REQUEST) {
            pendingHeart?.success(HeartRate.allowed(this))
            pendingHeart = null
            return
        }
        if (requestCode == LIBRARY_REQUEST) {
            pendingLibrary?.success(MusicLibrary.allowed(this))
            pendingLibrary = null
            return
        }
        if (requestCode == NOTIFY_REQUEST) {
            pendingNotifications?.success(notificationsAllowed())
            pendingNotifications = null
            return
        }
        if (requestCode != PERMISSION_REQUEST) return
        val sensors = getSystemService(SENSOR_SERVICE) as SensorManager
        pendingPermission?.success(status(sensors))
        pendingPermission = null
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (health?.onActivityResult(requestCode, resultCode, data) == true) return
        if (requestCode == IntentIntegrator.REQUEST_CODE) {
            val result = pendingScan ?: return
            pendingScan = null
            result.success(IntentIntegrator.parseActivityResult(resultCode, data)?.contents)
            return
        }
        if (requestCode == PICK_MUSIC_REQUEST) {
            val result = pendingMusic ?: return
            pendingMusic = null
            result.success(if (resultCode == RESULT_OK) importSongs(data) else emptyList<Any>())
            return
        }
        if (requestCode == POSE_CAMERA_REQUEST) {
            val result = pendingPhoto ?: return
            pendingPhoto = null
            val path = if (resultCode == RESULT_OK) data?.getStringExtra(PoseCameraActivity.RESULT_PATH) else null
            if (path == null) {
                val skipped = data?.getBooleanExtra(PoseCameraActivity.SKIPPED, false) == true
                return result.success(if (skipped) "skip" else null)
            }
            val file = java.io.File(path)
            savePhoto(Uri.fromFile(file), result, then = { file.delete(); Unit })
            return
        }
        val uri = if (resultCode == RESULT_OK) data?.data else null
        when (requestCode) {
            CAMERA_REQUEST -> {
                val result = pendingPhoto ?: return
                val target = cameraUri
                pendingPhoto = null
                cameraUri = null
                if (target == null) return result.success(null)
                // The gallery entry was only a hand-off: gone either way.
                val discard = { contentResolver.delete(target, null, null); Unit }
                if (resultCode != RESULT_OK) {
                    discard()
                    return result.success(null)
                }
                savePhoto(target, result, then = discard)
            }
            PICK_PHOTO_REQUEST -> {
                val result = pendingPhoto ?: return
                pendingPhoto = null
                if (uri == null) return result.success(null)
                savePhoto(uri, result, picked = true)
            }
            SAVE_REQUEST -> {
                val (result, content) = pendingSave ?: return
                pendingSave = null
                if (uri == null) return result.success(false)
                // Off the main thread: a backup can be a few megabytes.
                Thread {
                    try {
                        // "wt" truncates an existing file; some providers
                        // (cloud drives) only understand plain "w".
                        val stream = try {
                            contentResolver.openOutputStream(uri, "wt")
                        } catch (e: IllegalArgumentException) {
                            contentResolver.openOutputStream(uri, "w")
                        }
                        stream!!.use { it.write(content.toByteArray(Charsets.UTF_8)) }
                        runOnUiThread { result.success(true) }
                    } catch (e: Exception) {
                        runOnUiThread { result.error("write_failed", e.message, null) }
                    }
                }.start()
            }
            OPEN_REQUEST -> {
                val result = pendingOpen ?: return
                pendingOpen = null
                if (uri == null) return result.success(null)
                Thread {
                    try {
                        val text = contentResolver.openInputStream(uri)!!
                            .use { it.readBytes().toString(Charsets.UTF_8) }
                        runOnUiThread { result.success(text) }
                    } catch (e: Exception) {
                        runOnUiThread { result.error("read_failed", e.message, null) }
                    }
                }.start()
            }
        }
    }

    /**
     * The songs picked, as `{uri, title}`. FITNS keeps the right to read
     * them, so they still play after a restart.
     */
    private fun importSongs(data: Intent?): List<Map<String, String>> {
        val uris = mutableListOf<Uri>()
        val clip = data?.clipData
        if (clip != null) {
            for (i in 0 until clip.itemCount) uris.add(clip.getItemAt(i).uri)
        } else {
            data?.data?.let { uris.add(it) }
        }
        return uris.map { uri ->
            try {
                contentResolver.takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
            } catch (e: SecurityException) {
                // Some providers don't offer lasting access: it plays this time.
            }
            mapOf("uri" to uri.toString(), "title" to songTitle(uri))
        }
    }

    /** The file's name without its extension, or "Song". */
    private fun songTitle(uri: Uri): String {
        val name = try {
            contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use {
                if (it.moveToFirst()) it.getString(0) else null
            }
        } catch (e: Exception) {
            null
        }
        return name?.substringBeforeLast('.')?.ifBlank { null } ?: "Song"
    }

    companion object {
        /** Whether FITNS is on screen — the rest alert stays quiet if so. */
        @Volatile
        var inForeground = false

        private const val STEP_METHODS = "fitns/steps"
        private const val STEP_EVENTS = "fitns/steps/events"
        private const val MOTION_METHODS = "fitns/motion"
        private const val ACCELEROMETER_EVENTS = "fitns/motion/accelerometer"
        private const val PROXIMITY_EVENTS = "fitns/motion/proximity"
        private const val FILE_METHODS = "fitns/files"
        private const val REST_METHODS = "fitns/rest"
        private const val REMINDER_METHODS = "fitns/reminders"
        private const val VOICE_METHODS = "fitns/voice"
        private const val PHOTO_METHODS = "fitns/photos"
        private const val WIDGET_METHODS = "fitns/widget"
        private const val SHARE_METHODS = "fitns/share"
        private const val BARCODE_METHODS = "fitns/barcode"
        private const val HEALTH_METHODS = "fitns/health"
        private const val MUSIC_METHODS = "fitns/music"
        private const val HEART_METHODS = "fitns/heart"
        private const val CONECTR_METHODS = "fitns/conectr"
        private const val WATER_METHODS = "fitns/water"
        private const val RIDE_METHODS = "fitns/ride"
        // Request codes must differ from each other and from HealthBridge.REQUEST (4110).
        private const val PICK_MUSIC_REQUEST = 4111
        private const val POSE_CAMERA_REQUEST = 4113
        private const val LIBRARY_REQUEST = 4114
        private const val HEART_REQUEST = 4115
        private const val CAMERA_REQUEST = 4108
        private const val PICK_PHOTO_REQUEST = 4109
        private const val PERMISSION_REQUEST = 4101
        private const val SAVE_REQUEST = 4105
        private const val OPEN_REQUEST = 4106
        private const val NOTIFY_REQUEST = 4107
        private const val LOCATION_REQUEST = 4112
    }
}
