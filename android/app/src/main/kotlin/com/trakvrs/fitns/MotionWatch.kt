package com.trakvrs.fitns

import android.app.AlarmManager
import android.content.Context
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.hardware.TriggerEvent
import android.hardware.TriggerEventListener
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.os.SystemClock
import java.text.NumberFormat

/**
 * Notices bike rides with FITNS closed, run by the all-day step service.
 *
 * Listening to the motion sensors all day would drain the battery, so most
 * of the time nothing listens. Android's *significant motion* sensor — a
 * low-power, one-shot trigger built for this — says when the phone starts
 * moving; so does a walk-paced run of steps (many phones count pedal
 * strokes as steps). Then a 45-second check listens to the accelerometer
 * and gyroscope ([AutoRideJudge]):
 *
 *  * Pedalling: a ride has started. It goes on listening, like a ride
 *    started by hand (a partial wake lock, as the motion sensors stop when
 *    the phone sleeps), until no pedal turn has come for 5 minutes. Then
 *    the ride is saved, the way a ride stopped from the notification is.
 *  * Anything else (walking, a bus, a car): nothing more. Checks that keep
 *    finding nothing wait longer and longer before the next (4 minutes up
 *    to 30), so a long car trip costs little.
 *
 * A ride started by hand takes over: the found ride is dropped.
 */
class MotionWatch(private val context: Context, private val onRiding: (Boolean) -> Unit) :
    SensorEventListener {
    private val sensors = context.getSystemService(Context.SENSOR_SERVICE) as SensorManager
    private val handler = Handler(Looper.getMainLooper())
    private val motion: Sensor? = sensors.getDefaultSensor(Sensor.TYPE_SIGNIFICANT_MOTION)
    private val accel: Sensor? = sensors.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)
    private val gyro: Sensor? = sensors.getDefaultSensor(Sensor.TYPE_GYROSCOPE)

    private var running = false
    private var armed = false
    private var judge: AutoRideJudge? = null
    private var riding = false
    private var rideStartMs = 0L
    private var wakeLock: PowerManager.WakeLock? = null

    /** When the last check started (elapsed realtime), and how many found nothing in a row. */
    private var lastProbeAt = 0L
    private var misses = 0
    private var alarmSet = false

    private val trigger = object : TriggerEventListener() {
        override fun onTrigger(event: TriggerEvent?) {
            armed = false
            onMoving()
        }
    }

    private val alarm = AlarmManager.OnAlarmListener {
        alarmSet = false
        onMoving()
    }

    private val probeDone = Runnable { judgeProbe() }
    private val checkRide = Runnable { watchRide() }

    fun start() {
        if (running || accel == null) return
        running = true
        arm()
    }

    fun stop() {
        if (!running) return
        running = false
        if (armed) motion?.let { sensors.cancelTriggerSensor(trigger, it) }
        armed = false
        if (alarmSet && Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            (context.getSystemService(Context.ALARM_SERVICE) as AlarmManager).cancel(alarm)
        }
        alarmSet = false
        handler.removeCallbacks(probeDone)
        handler.removeCallbacks(checkRide)
        if (riding) endRide(save = true) else stopListening()
    }

    /** The bout of steps going on now, from the step counter. */
    fun onSteps(open: ActivityBouts.Open?) {
        if (open == null || open.activeMinutes < BOUT_MINUTES) return
        // Pedal strokes counted as steps come at a walk's pace; a run's
        // cadence is no ride.
        if (open.stepsPerMinute >= BOUT_MAX_SPM) return
        onMoving()
    }

    private fun arm() {
        if (!running || armed || motion == null) return
        armed = try {
            sensors.requestTriggerSensor(trigger, motion)
        } catch (e: Exception) {
            false
        }
    }

    /** The phone started moving: check for pedalling, unless it's too soon. */
    private fun onMoving() {
        if (!running || judge != null) return
        if (!AutoDetect.isOn(context, AutoDetect.CYCLE) || RideService.isRunning(context)) {
            arm()
            return
        }
        val now = SystemClock.elapsedRealtime()
        // Quiet for a good while: start again from the shortest wait.
        if (now - lastProbeAt > RESET_MS) misses = 0
        val wait = lastProbeAt + cooldown() - now
        if (lastProbeAt != 0L && wait > 0) {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.N) {
                // No alarm listener before Android 7: the next movement asks again.
                arm()
                return
            }
            if (!alarmSet) {
                (context.getSystemService(Context.ALARM_SERVICE) as AlarmManager).set(
                    AlarmManager.ELAPSED_REALTIME_WAKEUP,
                    now + wait,
                    "fitns:ride-check",
                    alarm,
                    handler,
                )
                alarmSet = true
            }
            return
        }
        probe()
    }

    private fun cooldown(): Long = minOf(MIN_WAIT_MS shl minOf(misses, 4), MAX_WAIT_MS)

    private fun probe() {
        lastProbeAt = SystemClock.elapsedRealtime()
        judge = AutoRideJudge(SystemClock.elapsedRealtimeNanos())
        hold(AutoRideJudge.PROBE_MS + 15_000L)
        listen()
        handler.postDelayed(probeDone, AutoRideJudge.PROBE_MS)
    }

    private fun judgeProbe() {
        val j = judge ?: return
        if (j.pedalling && running && !RideService.isRunning(context)) {
            startRide()
            return
        }
        misses++
        judge = null
        stopListening()
        arm()
    }

    private fun startRide() {
        riding = true
        misses = 0
        rideStartMs = System.currentTimeMillis() - AutoRideJudge.PROBE_MS
        // Pedal strokes the phone counted as steps before the check: they
        // were the start of the ride, not a walk.
        AutoDetect.advance(context)
        val open = AutoDetect.bouts.takeOpen()
        if (open != null && open.stepsPerMinute < BOUT_MAX_SPM &&
            rideStartMs - open.startMs < EARLIER_START_MS
        ) {
            rideStartMs = minOf(rideStartMs, open.startMs)
        }
        AutoDetect.bouts.exclude(rideStartMs, Long.MAX_VALUE)
        hold(MAX_RIDE_MS)
        onRiding(true)
        handler.postDelayed(checkRide, CHECK_EVERY_MS)
    }

    private fun watchRide() {
        val j = judge ?: return
        if (RideService.isRunning(context) || !AutoDetect.isOn(context, AutoDetect.CYCLE)) {
            // Started by hand, or switched off: that one counts instead.
            endRide(save = false)
            return
        }
        if (j.stopped(SystemClock.elapsedRealtimeNanos())) {
            endRide(save = true)
            return
        }
        handler.postDelayed(checkRide, CHECK_EVERY_MS)
    }

    private fun endRide(save: Boolean) {
        handler.removeCallbacks(checkRide)
        val j = judge
        val endMs = j?.let { wallOf(it.lastTurnNs) } ?: System.currentTimeMillis()
        AutoDetect.bouts.exclude(rideStartMs, maxOf(endMs, rideStartMs))
        if (save && j != null && j.worthKeeping) {
            val kept = RideService.keepDetected(
                context,
                startedAt = rideStartMs,
                stoppedAt = endMs,
                revolutions = j.pedal.revolutions,
                movingMs = j.pedal.movingNs / 1_000_000,
                cadence = j.averageCadence,
                gyro = j.pedal.usingGyroscope,
            )
            if (kept) {
                val minutes = (j.pedal.movingNs / 60_000_000_000L).toInt()
                val turns = NumberFormat.getIntegerInstance().format(j.pedal.revolutions)
                AutoDetect.notify(context, "Bike ride logged", "$minutes min pedalling · $turns pedal turns · saved in FITNS")
            }
        }
        riding = false
        judge = null
        stopListening()
        onRiding(false)
        arm()
    }

    private fun listen() {
        accel?.let { sensors.registerListener(this, it, SAMPLE_US) }
        gyro?.let { sensors.registerListener(this, it, SAMPLE_US) }
    }

    private fun stopListening() {
        sensors.unregisterListener(this)
        wakeLock?.let { if (it.isHeld) it.release() }
        wakeLock = null
    }

    /** Keeps the CPU (and so the motion sensors) awake for up to [ms]. */
    private fun hold(ms: Long) {
        wakeLock?.let { if (it.isHeld) it.release() }
        wakeLock = (context.getSystemService(Context.POWER_SERVICE) as PowerManager)
            .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "fitns:auto-ride")
            .apply {
                setReferenceCounted(false)
                acquire(ms)
            }
    }

    override fun onSensorChanged(event: SensorEvent) {
        val j = judge ?: return
        val v = event.values
        when (event.sensor.type) {
            Sensor.TYPE_ACCELEROMETER -> j.onAccel(event.timestamp, v[0], v[1], v[2])
            Sensor.TYPE_GYROSCOPE -> j.onGyro(event.timestamp, v[0], v[1], v[2])
        }
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) = Unit

    private fun wallOf(ns: Long): Long =
        System.currentTimeMillis() - SystemClock.elapsedRealtime() + ns / 1_000_000

    companion object {
        /** 50 readings a second, like a ride started by hand. */
        private const val SAMPLE_US = 20_000

        private const val MIN_WAIT_MS = 4 * 60 * 1000L
        private const val MAX_WAIT_MS = 30 * 60 * 1000L
        private const val RESET_MS = 60 * 60 * 1000L

        /** A walk-paced run of steps this long gets a check. */
        private const val BOUT_MINUTES = 3
        private const val BOUT_MAX_SPM = 115

        /** Steps that began this shortly before the check were the ride. */
        private const val EARLIER_START_MS = 15 * 60 * 1000L

        private const val CHECK_EVERY_MS = 30_000L

        /** The wake lock lets go by itself after this. */
        private const val MAX_RIDE_MS = 6 * 60 * 60 * 1000L
    }
}
