package com.trakvrs.fitns

import android.app.AppOpsManager
import android.app.KeyguardManager
import android.app.usage.UsageEvents
import android.app.usage.UsageStatsManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Process
import android.provider.Settings
import java.io.File

/**
 * For automatic sleep: when the phone went dark, and when it was next
 * unlocked. [StepCounterService] — running anyway, for all-day steps —
 * reports both; a phone switched off counts as dark from shutdown until
 * the first unlock after it starts again. Breaks of a quarter of an hour
 * or more wait in a small file (`offMillis,onMillis` per line) until Dart
 * drains it and works out the night (lib/core/sleep/auto_sleep.dart).
 */
object ScreenLog {
    private const val PREFS = "fitns_screen"
    private const val LOG = "screen_log.csv"
    private const val MIN_MS = 15 * 60 * 1000L
    private const val KEEP = 500

    /**
     * The screen on for less than this, with the phone not unlocked and no
     * app opened, is a glance — a notification lighting it up, the time
     * checked — and the phone stays "dark". Without this a night full of
     * notifications came apart into pieces too short to keep.
     */
    const val GLANCE_MS = 2 * 60 * 1000L

    /** The screen went off, or the phone is shutting down. */
    fun off(context: Context, at: Long = System.currentTimeMillis()) {
        val p = prefs(context)
        val dark = p.getLong("offAt", 0)
        val on = p.getLong("onAt", 0)
        if (dark > 0 && on > 0) {
            if (at - on < GLANCE_MS) {
                // Only a glance: still the same dark stretch.
                p.edit().remove("onAt").apply()
                return
            }
            // On for a while without an unlock (no lock screen): awake then.
            keep(context, dark, on)
            p.edit().remove("onAt").putLong("offAt", at).apply()
            return
        }
        // Already dark (a shutdown after the screen went off): keep the first.
        if (dark > 0) return
        p.edit().putLong("offAt", at).apply()
    }

    /** The screen came on — maybe only a glance; [off] decides. */
    fun on(context: Context, at: Long = System.currentTimeMillis()) {
        val p = prefs(context)
        if (p.getLong("offAt", 0) > 0 && p.getLong("onAt", 0) == 0L) {
            p.edit().putLong("onAt", at).apply()
        }
    }

    /** The phone was unlocked: awake from when the screen came on. */
    fun unlocked(context: Context, at: Long = System.currentTimeMillis()) {
        val p = prefs(context)
        val off = p.getLong("offAt", 0)
        if (off <= 0) return
        val on = p.getLong("onAt", 0)
        p.edit().remove("offAt").remove("onAt").apply()
        keep(context, off, if (on in (off + 1)..at) on else at)
    }

    /** Keeps the break [off]..[on] if it's long enough to matter. */
    private fun keep(context: Context, off: Long, on: Long) {
        if (on - off < MIN_MS) return
        synchronized(this) {
            val file = File(context.filesDir, LOG)
            val lines = (if (file.exists()) file.readLines() else emptyList()) + "$off,$on"
            file.writeText(lines.takeLast(KEEP).joinToString("\n", postfix = "\n"))
        }
    }

    /** The service (re)started — after a reboot, say — on an unlocked phone. */
    fun started(context: Context) {
        val keyguard = context.getSystemService(Context.KEYGUARD_SERVICE) as? KeyguardManager
        if (keyguard != null && !keyguard.isKeyguardLocked) unlocked(context)
    }

    /** The breaks kept since the last drain, as [off, on] millis. */
    fun drain(context: Context): List<List<Long>> = synchronized(this) {
        // FITNS is open, so the phone is in use: a screen-on still pending
        // (a phone with no lock screen) was the waking up.
        val p = prefs(context)
        if (p.getLong("offAt", 0) > 0 && p.getLong("onAt", 0) > 0) {
            unlocked(context)
        }
        val file = File(context.filesDir, LOG)
        if (!file.exists()) return emptyList()
        val lines = file.readLines()
        file.delete()
        lines.mapNotNull { line ->
            val parts = line.split(',').mapNotNull { it.trim().toLongOrNull() }
            if (parts.size == 2) parts else null
        }
    }

    /**
     * The same breaks from Android's own record of the screen, which needs
     * Usage access (asked for on the Sleep card) but no running service —
     * so it still works where a battery saver stopped step counting.
     * Since the last time asked, at most two days back.
     */
    fun fromUsage(context: Context): List<List<Long>> {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P || !usageAccess(context)) {
            return emptyList()
        }
        val usage = context.getSystemService(UsageStatsManager::class.java) ?: return emptyList()
        val now = System.currentTimeMillis()
        val p = prefs(context)
        // Android keeps about a week of these: FITNS not opened for a few
        // days still finds every night.
        val since = maxOf(p.getLong("usageSince", 0), now - 7 * 24 * 3600 * 1000L)
        val shutdown = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            UsageEvents.Event.DEVICE_SHUTDOWN
        } else {
            -1
        }
        val seen = mutableListOf<Pair<Long, Int>>()
        try {
            val events = usage.queryEvents(since, now)
            val e = UsageEvents.Event()
            while (events.hasNextEvent()) {
                events.getNextEvent(e)
                val kind = when (e.eventType) {
                    UsageEvents.Event.SCREEN_NON_INTERACTIVE, shutdown -> DARK
                    UsageEvents.Event.SCREEN_INTERACTIVE -> LIT
                    UsageEvents.Event.KEYGUARD_HIDDEN -> USED
                    UsageEvents.Event.ACTIVITY_RESUMED -> OPENED
                    else -> null
                }
                if (kind != null) seen.add(e.timeStamp to kind)
            }
        } catch (e: SecurityException) {
            return emptyList()
        }
        // Some phones never report the lock screen going away: there, an
        // app coming on screen is the sign someone picked the phone up.
        val appsWake = seen.none { it.second == USED }
        val (found, darkSince) = breaksFrom(seen, now, appsWake)
        // Still dark at the end: start there next time.
        p.edit().putLong("usageSince", if (darkSince > 0) darkSince - 1 else now).apply()
        return found.filter { it[1] - it[0] >= MIN_MS }
    }

    const val DARK = 0
    const val LIT = 1
    const val USED = 2
    const val OPENED = 3

    /**
     * The dark stretches in [events] (time, [DARK]/[LIT]/[USED]/[OPENED]),
     * oldest first, as [off, on]; and when the phone went dark if it still
     * is at [now] (else 0). Awake from the moment the screen came on, once
     * it's unlocked (or, with [appsWake], an app opened) or it stays on for
     * [GLANCE_MS].
     */
    fun breaksFrom(
        events: List<Pair<Long, Int>>,
        now: Long,
        appsWake: Boolean,
    ): Pair<List<List<Long>>, Long> {
        val found = mutableListOf<List<Long>>()
        var off = 0L
        var lit = 0L
        fun wake(at: Long) {
            found.add(listOf(off, at))
            off = 0L
            lit = 0L
        }
        for ((at, kind) in events.sortedBy { it.first }) {
            when (kind) {
                DARK -> when {
                    off == 0L -> off = at
                    lit > 0 && at - lit < GLANCE_MS -> lit = 0L
                    lit > 0 -> {
                        wake(lit)
                        off = at
                    }
                }
                LIT -> if (off > 0 && lit == 0L) lit = at
                USED -> if (off > 0) wake(if (lit in (off + 1)..at) lit else at)
                OPENED -> if (appsWake && off > 0 && lit > 0) wake(lit)
            }
        }
        if (off > 0 && lit > 0 && now - lit >= GLANCE_MS) wake(lit)
        return found to off
    }

    /** Usage access is allowed. */
    fun usageAccess(context: Context): Boolean {
        val ops = context.getSystemService(Context.APP_OPS_SERVICE) as? AppOpsManager ?: return false
        val mode = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            ops.unsafeCheckOpNoThrow(AppOpsManager.OPSTR_GET_USAGE_STATS, Process.myUid(), context.packageName)
        } else {
            @Suppress("DEPRECATION")
            ops.checkOpNoThrow(AppOpsManager.OPSTR_GET_USAGE_STATS, Process.myUid(), context.packageName)
        }
        return mode == AppOpsManager.MODE_ALLOWED
    }

    /** Settings' Usage access page, on FITNS where the phone allows it. */
    fun openUsageAccess(context: Context) {
        val direct = Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS)
            .setData(Uri.parse("package:" + context.packageName))
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        try {
            context.startActivity(direct)
        } catch (e: Exception) {
            context.startActivity(
                Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
            )
        }
    }

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
}
