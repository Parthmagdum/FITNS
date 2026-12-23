package com.trakvrs.fitns

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import org.json.JSONArray
import java.text.NumberFormat

/**
 * Walks, runs and bike rides that log themselves.
 *
 * Runs inside the all-day step service ([StepCounterService]), so it works
 * only while "Count all day" is on. Walks and runs come from the step
 * counter ([ActivityBouts]); bike rides from a short motion check when the
 * phone starts moving ([MotionWatch]). Found walks and runs wait here, in a
 * small queue, until FITNS opens and Dart saves them as activities; found
 * rides go where rides stopped from the notification go
 * ([RideService.keepDetected]). Each one also gets a quiet notification,
 * so it's clear what was logged.
 *
 * The on/off switches live here rather than in the database, because the
 * service reads them with FITNS closed.
 */
object AutoDetect {
    private const val PREFS = "fitns_auto_detect"
    private const val QUEUE = "found"
    private const val MAX_QUEUED = 50
    private const val CHANNEL = "detected"
    private var nextId = 0

    const val WALK = "walk"
    const val RUN = "run"
    const val CYCLE = "cycle"

    val bouts = ActivityBouts()

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    /** Whether detecting [kind] is on. All are on until switched off. */
    fun isOn(context: Context, kind: String): Boolean = prefs(context).getBoolean(kind, true)

    fun settings(context: Context): Map<String, Boolean> =
        listOf(WALK, RUN, CYCLE).associateWith { isOn(context, it) }

    fun set(context: Context, kind: String, on: Boolean) {
        if (kind !in listOf(WALK, RUN, CYCLE)) return
        prefs(context).edit().putBoolean(kind, on).apply()
    }

    /** The step counter read [raw] at [ms] (wall clock). */
    fun onCounter(context: Context, raw: Long, ms: Long) = keep(context, bouts.onCounter(raw, ms))

    /** Judges the minutes up to now, so a finished walk is logged. */
    fun advance(context: Context, ms: Long = System.currentTimeMillis()) =
        keep(context, bouts.advance(ms))

    /** The service is stopping: whatever is open ends now. */
    fun finish(context: Context, ms: Long = System.currentTimeMillis()) =
        keep(context, bouts.finish(ms))

    private fun keep(context: Context, found: List<ActivityBouts.Bout>) {
        for (bout in found) {
            val kind = if (bout.kind == ActivityBouts.Kind.RUNNING) RUN else WALK
            if (!isOn(context, kind)) continue
            val p = prefs(context)
            val queue = try {
                JSONArray(p.getString(QUEUE, "[]"))
            } catch (e: Exception) {
                JSONArray()
            }
            if (queue.length() >= MAX_QUEUED) continue
            queue.put(JSONArray().put(kind).put(bout.startMs).put(bout.endMs).put(bout.steps))
            p.edit().putString(QUEUE, queue.toString()).apply()
            val steps = NumberFormat.getIntegerInstance().format(bout.steps)
            notify(
                context,
                if (kind == RUN) "Run logged" else "Walk logged",
                "${bout.minutes} min · $steps steps · saved in FITNS",
            )
        }
    }

    /**
     * Found walks and runs not saved yet, oldest first, as
     * `[kind, startMs, endMs, steps]` — and forgets them: Dart saves them.
     */
    fun drain(context: Context): List<List<Any>> {
        advance(context)
        val p = prefs(context)
        val queue = try {
            JSONArray(p.getString(QUEUE, "[]"))
        } catch (e: Exception) {
            JSONArray()
        }
        p.edit().remove(QUEUE).apply()
        return (0 until queue.length()).mapNotNull { i ->
            val row = queue.optJSONArray(i) ?: return@mapNotNull null
            listOf(row.optString(0), row.optLong(1), row.optLong(2), row.optLong(3))
        }
    }

    /** A quiet note that something was logged. */
    fun notify(context: Context, title: String, text: String) {
        val manager = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            manager.createNotificationChannel(
                NotificationChannel(CHANNEL, "Detected activities", NotificationManager.IMPORTANCE_LOW).apply {
                    description = "A walk, run or bike ride FITNS noticed and logged by itself"
                    setShowBadge(false)
                },
            )
        }
        val open = PendingIntent.getActivity(
            context,
            0,
            Intent(context, MainActivity::class.java),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(context, CHANNEL)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context)
        }
        val notification = builder
            .setSmallIcon(R.drawable.ic_stat_steps)
            .setContentTitle(title)
            .setContentText(text)
            .setContentIntent(open)
            .setAutoCancel(true)
            .build()
        try {
            manager.notify(5200 + nextId++ % 100, notification)
        } catch (e: SecurityException) {
            // Notifications not allowed: it's still logged.
        }
    }
}
