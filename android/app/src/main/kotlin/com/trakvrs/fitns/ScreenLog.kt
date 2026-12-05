package com.trakvrs.fitns

import android.app.KeyguardManager
import android.content.Context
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

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
}
