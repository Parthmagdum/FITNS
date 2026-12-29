package com.trakvrs.fitns

import android.annotation.TargetApi
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.database.ContentObserver
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.os.Handler
import android.os.Looper
import android.provider.MediaStore
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.security.MessageDigest
import java.util.concurrent.Executors
import org.json.JSONObject

/**
 * FITNS's side of CONECTR, on the phone. FITNS has no INTERNET permission
 * and never will; CONECTR, ExoSynk's online companion, does the network
 * part. FITNS only asks CONECTR's content provider for FITNS
 * (`content://com.yash.xpenc.conectr.fitns`), the way PLANR and ExoMaps ask
 * theirs, and only when that provider really is CONECTR's.
 *
 * Nothing here runs until the user turns it on in Settings.
 *
 * - `aiSnapshot`, `aiRequests`, `aiAnswer`, `aiSync`: the summary for AI
 *   apps and what they suggest back (AiHandoff.kt in CONECTR).
 * - `takeAccepted`: a suggestion accepted on CONECTR's notification.
 * - `pendingBackup`, `openFile(…/pending-backup)`, `confirmImport`: a backup
 *   from another phone.
 * - `openFile(…/trips)`: ExoMaps' walks and rides.
 * - `writeBackup`: the day's backup into Download/BACKUP FITNS.
 *
 * Provider calls are blocking IPC, so they run on a thread of their own.
 */
class ConectrBridge(
    private val context: Context,
    private val channel: MethodChannel,
) : MethodChannel.MethodCallHandler {
    private val worker = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())

    /** CONECTR says new suggestions came in (`content://…/ai`). */
    private val observer = object : ContentObserver(main) {
        override fun onChange(selfChange: Boolean) = channel.invokeMethod("changed", null)
    }
    @Volatile private var watching = false

    /** Accept tapped on CONECTR's notification: which suggestion, and the token that proves it. */
    @Volatile private var accepted: Pair<String, String>? = null

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (call.method == "open") {
            open()
            result.success(null)
            return
        }
        val work: () -> Any? = when (call.method) {
            "status" -> ({ status() })
            "aiSnapshot" -> ({ ok("aiSnapshot", call.arguments as String?) })
            "aiRequests" -> ({
                watch()
                call("aiRequests")?.getString("json")
            })
            "aiSync" -> ({ ok("aiSync") })
            "aiAnswer" -> ({
                ok(
                    "aiAnswer",
                    call.argument<String>("id"),
                    Bundle().apply {
                        putString("status", call.argument<String>("status"))
                        call.argument<String>("result")?.let { putString("result", it) }
                    },
                )
            })
            "takeAccepted" -> ({ takeAccepted() })
            "trips" -> ({ read("trips", MAX_TRIPS)?.toString(Charsets.UTF_8) })
            "pendingBackup" -> ({ pendingBackup() })
            "confirmImport" -> ({
                ok(
                    "confirmImport",
                    call.arguments as String?,
                    Bundle().apply { putLong("at", System.currentTimeMillis()) },
                )
            })
            "writeBackup" -> ({
                Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q &&
                    writeBackup(call.argument<String>("name")!!, call.argument<String>("json")!!)
            })
            else -> {
                result.notImplemented()
                return
            }
        }
        worker.execute {
            // CONECTR updating, gone, or refusing this build: the Dart side
            // takes null as "not there".
            val value = runCatching(work).getOrNull()
            main.post { result.success(value) }
        }
    }

    fun close() {
        if (watching) context.contentResolver.unregisterContentObserver(observer)
        watching = false
        worker.shutdown()
    }

    /**
     * Whether a tap on an AI suggestion's notification opened FITNS. An
     * Accept is kept until Dart asks for it ([takeAccepted]).
     */
    fun openedForSuggestion(intent: Intent): Boolean {
        val id = intent.getStringExtra(EXTRA_ACCEPT)
        val token = intent.getStringExtra(EXTRA_TOKEN)
        if (id != null && token != null) accepted = id to token
        val asked = id != null || intent.hasExtra(EXTRA_OPEN)
        intent.removeExtra(EXTRA_ACCEPT)
        intent.removeExtra(EXTRA_TOKEN)
        intent.removeExtra(EXTRA_OPEN)
        return asked
    }

    /**
     * The suggestion just accepted, read once, and only if CONECTR says its
     * own notification was tapped: another app opening FITNS with a made-up
     * token adds nothing.
     */
    private fun takeAccepted(): String? {
        val (id, token) = accepted ?: return null
        accepted = null
        val proof = Bundle().apply { putString("token", token) }
        return id.takeIf { ok("aiConfirmAccept", id, proof) }
    }

    /** From the worker thread, once CONECTR is known to be there. */
    private fun watch() {
        if (watching || !providerIsConectr()) return
        context.contentResolver.registerContentObserver(Uri.withAppendedPath(URI, "ai"), true, observer)
        watching = true
    }

    private fun status(): String {
        try {
            context.packageManager.getPackageInfo(PACKAGE, 0)
        } catch (e: PackageManager.NameNotFoundException) {
            return "notInstalled"
        }
        return if (providerIsConectr()) "ok" else "outdated"
    }

    /** Never hand anything to another app that claimed the same address. */
    private fun providerIsConectr(): Boolean =
        context.packageManager.resolveContentProvider(AUTHORITY, 0)?.packageName == PACKAGE

    private fun call(method: String, arg: String? = null, extras: Bundle? = null): Bundle? {
        if (!providerIsConectr()) return null
        return context.contentResolver.call(URI, method, arg, extras)
    }

    private fun ok(method: String, arg: String? = null, extras: Bundle? = null): Boolean =
        call(method, arg, extras)?.getBoolean("ok") ?: false

    /** A file CONECTR shares; null when there's none, or it's past [max]. */
    private fun read(name: String, max: Int): ByteArray? {
        if (!providerIsConectr()) return null
        return context.contentResolver.openInputStream(Uri.withAppendedPath(URI, name))?.use { input ->
            val out = java.io.ByteArrayOutputStream()
            val buffer = ByteArray(64 * 1024)
            while (true) {
                val n = input.read(buffer)
                if (n < 0) break
                out.write(buffer, 0, n)
                if (out.size() > max) return null
            }
            out.toByteArray()
        }
    }

    private fun pendingBackup(): Map<String, Any?>? {
        val inbox = call("pendingBackup")?.getString("json") ?: return null
        val pending = JSONObject(inbox).optJSONObject("pending") ?: return null
        val sha = pending.optString("sha")
        val bytes = read("pending-backup", MAX_BACKUP) ?: return null
        // Exactly the file CONECTR described, or nothing.
        if (gitBlobSha(bytes) != sha) return null
        return mapOf(
            "sha" to sha,
            "device" to if (pending.isNull("deviceName")) null else pending.optString("deviceName"),
            "json" to bytes.toString(Charsets.UTF_8),
        )
    }

    /**
     * Into Download/BACKUP FITNS, through MediaStore: FITNS may write its own
     * files there without a storage permission from Android 10 on. The day's
     * file is written over; only the newest [KEEP] stay.
     */
    @TargetApi(Build.VERSION_CODES.Q)
    private fun writeBackup(name: String, json: String): Boolean {
        require(NAME.matches(name))
        val resolver = context.contentResolver
        val collection = MediaStore.Downloads.EXTERNAL_CONTENT_URI
        val mine = mutableListOf<Triple<Uri, String, Long>>()
        resolver.query(
            collection,
            arrayOf(
                MediaStore.Downloads._ID,
                MediaStore.Downloads.DISPLAY_NAME,
                MediaStore.Downloads.DATE_MODIFIED,
            ),
            "${MediaStore.Downloads.RELATIVE_PATH} = ?",
            arrayOf("$FOLDER/"),
            null,
        )?.use { c ->
            while (c.moveToNext()) {
                val file = c.getString(1) ?: continue
                if (NAME.matches(file)) {
                    mine += Triple(Uri.withAppendedPath(collection, c.getLong(0).toString()), file, c.getLong(2))
                }
            }
        }
        val today = mine.firstOrNull { it.second == name }?.first
        val target = today ?: resolver.insert(
            collection,
            ContentValues().apply {
                put(MediaStore.Downloads.DISPLAY_NAME, name)
                put(MediaStore.Downloads.MIME_TYPE, "application/json")
                put(MediaStore.Downloads.RELATIVE_PATH, FOLDER)
            },
        ) ?: return false
        resolver.openOutputStream(target, "wt")?.use { it.write(json.toByteArray()) } ?: return false
        mine.filter { it.first != target }
            .sortedByDescending { it.third }
            .drop(KEEP - 1)
            .forEach { old -> runCatching { resolver.delete(old.first, null, null) } }
        return true
    }

    private fun open() {
        val intent = context.packageManager.getLaunchIntentForPackage(PACKAGE)
            ?: Intent(Intent.ACTION_VIEW, Uri.parse(RELEASES))
        runCatching { context.startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)) }
    }

    companion object {
        const val PACKAGE = "com.yash.xpenc.conectr"

        /** Keep in step with `FitnsProvider` in CONECTR's manifest. */
        private const val AUTHORITY = "com.yash.xpenc.conectr.fitns"
        private val URI: Uri = Uri.parse("content://$AUTHORITY")
        private const val RELEASES = "https://github.com/PATILYASHH/CONECTR/releases/latest"

        /** CONECTR puts these on the launch when a suggestion is tapped. */
        private const val EXTRA_ACCEPT = "com.yash.xpenc.conectr.extra.AI_ACCEPT"
        private const val EXTRA_TOKEN = "com.yash.xpenc.conectr.extra.AI_TOKEN"
        private const val EXTRA_OPEN = "com.yash.xpenc.conectr.extra.AI_OPEN"

        private val FOLDER = "${Environment.DIRECTORY_DOWNLOADS}/BACKUP FITNS"
        private val NAME = Regex("^\\d{6}FITNSBACKUP(\\s?\\(\\d+\\))?\\.json$")
        private const val KEEP = 7
        private const val MAX_BACKUP = 64 * 1024 * 1024
        private const val MAX_TRIPS = 24 * 1024 * 1024

        /** How CONECTR names a file: git's blob sha. */
        fun gitBlobSha(bytes: ByteArray): String {
            val sha1 = MessageDigest.getInstance("SHA-1")
            sha1.update("blob ${bytes.size}\u0000".toByteArray())
            sha1.update(bytes)
            return sha1.digest().joinToString("") { "%02x".format(it) }
        }
    }
}
