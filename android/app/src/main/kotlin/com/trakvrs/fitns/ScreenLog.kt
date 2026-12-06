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
    private const val KEEP = 60

    /** The screen went off, or the phone is shutting down. */
    fun off(context: Context, at: Long = System.currentTimeMillis()) {
        val p = prefs(context)
        // Already dark (a shutdown after the screen went off): keep the first.
        if (p.getLong("offAt", 0) > 0) return
        p.edit().putLong("offAt", at).apply()
    }

    /** The phone was unlocked: a break long enough is kept. */
    fun unlocked(context: Context, at: Long = System.currentTimeMillis()) {
        val p = prefs(context)
        val off = p.getLong("offAt", 0)
        if (off <= 0) return
        p.edit().remove("offAt").apply()
        if (at - off < MIN_MS || at <= off) return
        synchronized(this) {
            val file = File(context.filesDir, LOG)
            val lines = (if (file.exists()) file.readLines() else emptyList()) + "$off,$at"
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
        val since = maxOf(p.getLong("usageSince", 0), now - 2 * 24 * 3600 * 1000L)
        val keyguard = context.getSystemService(Context.KEYGUARD_SERVICE) as? KeyguardManager
        // No lock screen: the screen coming on is the phone being picked up.
        val locks = keyguard?.isKeyguardSecure ?: true
        val shutdown = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            UsageEvents.Event.DEVICE_SHUTDOWN
        } else {
            -1
        }
        val found = mutableListOf<List<Long>>()
        var off = 0L
        try {
            val events = usage.queryEvents(since, now)
            val e = UsageEvents.Event()
            while (events.hasNextEvent()) {
                events.getNextEvent(e)
                when (e.eventType) {
                    UsageEvents.Event.SCREEN_NON_INTERACTIVE, shutdown ->
                        if (off == 0L) off = e.timeStamp
                    UsageEvents.Event.KEYGUARD_HIDDEN, UsageEvents.Event.SCREEN_INTERACTIVE -> {
                        val unlock = e.eventType == UsageEvents.Event.KEYGUARD_HIDDEN || !locks
                        if (unlock && off > 0) {
                            if (e.timeStamp - off >= MIN_MS) found.add(listOf(off, e.timeStamp))
                            off = 0L
                        }
                    }
                }
            }
        } catch (e: SecurityException) {
            return emptyList()
        }
        // Still dark at the end: start there next time.
        p.edit().putLong("usageSince", if (off > 0) off - 1 else now).apply()
        return found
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
