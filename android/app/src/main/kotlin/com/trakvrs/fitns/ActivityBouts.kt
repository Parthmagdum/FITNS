package com.trakvrs.fitns

/**
 * Finds walks and runs in the step counter's readings, so they log
 * themselves. Pure logic, no Android: [AutoDetect] feeds it from the
 * all-day step service.
 *
 * The steps are put into one-minute buckets (a reading that covers several
 * minutes, as batched readings do, is spread evenly over them). A minute
 * with at least [ACTIVE_SPM] steps is an active minute. Active minutes in a
 * row are a bout; a pause of up to [MAX_PAUSE_MIN] minutes (a crossing, a
 * shop door) doesn't break it, more does.
 *
 * A bout is a **run** when at least [MIN_RUN_MIN] of its minutes, and at
 * least half of them, were at [RUN_SPM] steps a minute or faster — running
 * cadence; even a fast walk stays well under it. Otherwise it's a **walk**
 * once it has [MIN_WALK_MIN] active minutes. Anything shorter is just
 * moving about and isn't logged (its steps still count as steps).
 *
 * Time is wall-clock milliseconds throughout.
 */
class ActivityBouts {
    /** A walk or run found in the steps. */
    data class Bout(
        val kind: Kind,
        val startMs: Long,
        val endMs: Long,
        val steps: Long,
    ) {
        val minutes: Int get() = ((endMs - startMs) / MINUTE_MS).toInt()
    }

    enum class Kind { WALKING, RUNNING }

    /** The bout still going: when it started, its minutes so far and its pace. */
    data class Open(val startMs: Long, val activeMinutes: Int, val stepsPerMinute: Int)

    /** Steps per minute bucket (minute = wall millis / 60 000). */
    private val buckets = HashMap<Long, Double>()
    private var lastRaw = -1L
    private var lastMs = 0L

    /** Minutes before this have been judged. */
    private var judgedUntil = -1L

    /** Stretches (millis) whose steps belong to something else: a bike ride. */
    private val excluded = ArrayList<LongRange>()

    private var start = -1L
    private var last = -1L
    private var active = 0
    private var fast = 0
    private var steps = 0.0
    private var quiet = 0

    /**
     * The step counter read [raw] at [ms]. Returns the bouts that ended
     * with what's known by then.
     */
    fun onCounter(raw: Long, ms: Long): List<Bout> {
        if (lastRaw < 0 || raw < lastRaw || ms < lastMs) {
            // First reading, or the counter restarted (a reboot): a new baseline.
            lastRaw = raw
            lastMs = ms
            return judge(minuteOf(ms))
        }
        val added = raw - lastRaw
        if (added > 0) spread(added.toDouble(), maxOf(lastMs, ms - MAX_SPREAD_MS), ms)
        lastRaw = raw
        lastMs = ms
        // The minute this reading falls in may still get more steps.
        return judge(minuteOf(ms))
    }

    /**
     * Judges every minute up to [ms] − [SETTLE_MS]: no reading came for
     * them, so they had no steps. The margin is for readings still batched
     * in the sensor. Call now and then — when the screen comes on, when
     * FITNS opens — so a walk that ended is logged without waiting for the
     * next step.
     */
    fun advance(ms: Long): List<Bout> = judge(minuteOf(ms - SETTLE_MS))

    /** Ends whatever is open, now: the service is stopping. */
    fun finish(ms: Long): List<Bout> {
        val out = ArrayList(judge(minuteOf(ms) + 1))
        close()?.let { out += it }
        return out
    }

    /**
     * Steps from [fromMs] to [toMs] belong to something else (a bike ride).
     * Called again with the same [fromMs], it moves that stretch's end.
     */
    fun exclude(fromMs: Long, toMs: Long) {
        excluded.removeAll { it.first == fromMs }
        excluded += fromMs..toMs
        // Only the last few matter: older minutes are judged already.
        while (excluded.size > 8) excluded.removeAt(0)
    }

    /** The bout still going, if any. */
    fun open(): Open? {
        if (start < 0) return null
        return Open(start * MINUTE_MS, active, if (active == 0) 0 else (steps / active).toInt())
    }

    /**
     * Drops the bout still going and returns it: it turned out to be
     * something else (pedalling, on a phone that counts pedal strokes as
     * steps).
     */
    fun takeOpen(): Open? = open().also { reset() }

    private fun spread(added: Double, fromMs: Long, toMs: Long) {
        if (toMs <= fromMs) {
            buckets.merge(minuteOf(toMs), added, Double::plus)
            return
        }
        val span = (toMs - fromMs).toDouble()
        var m = minuteOf(fromMs)
        while (m <= minuteOf(toMs)) {
            val a = maxOf(fromMs, m * MINUTE_MS)
            val b = minOf(toMs, (m + 1) * MINUTE_MS)
            if (b > a) buckets.merge(m, added * (b - a) / span, Double::plus)
            m++
        }
    }

    /** Judges each minute before [until]. */
    private fun judge(until: Long): List<Bout> {
        if (judgedUntil < 0) {
            judgedUntil = until
            buckets.keys.removeAll { it < until }
            return emptyList()
        }
        val out = ArrayList<Bout>()
        // After a long gap only the last stretch can matter: a bout that was
        // open has ended within its first few quiet minutes.
        if (until - judgedUntil > MAX_GAP_MIN) {
            while (judgedUntil < until && start >= 0) step(judgedUntil++, out)
            judgedUntil = maxOf(judgedUntil, until - MAX_GAP_MIN)
        }
        while (judgedUntil < until) step(judgedUntil++, out)
        buckets.keys.removeAll { it < judgedUntil }
        return out
    }

    private fun step(minute: Long, out: MutableList<Bout>) {
        val s = if (isExcluded(minute)) 0.0 else buckets[minute] ?: 0.0
        if (s >= ACTIVE_SPM) {
            if (start < 0) start = minute
            last = minute
            active++
            if (s >= RUN_SPM) fast++
            steps += s
            quiet = 0
            if (last - start + 1 >= MAX_BOUT_MIN) close()?.let { out += it }
            return
        }
        if (start < 0) return
        // Steps in a short pause still belong to the walk.
        steps += s
        if (++quiet > MAX_PAUSE_MIN) close()?.let { out += it }
    }

    private fun isExcluded(minute: Long): Boolean {
        val a = minute * MINUTE_MS
        val b = a + MINUTE_MS - 1
        return excluded.any { it.first <= b && it.last >= a }
    }

    private fun close(): Bout? {
        if (start < 0) return null
        val kind = when {
            fast >= MIN_RUN_MIN && fast * 2 >= active -> Kind.RUNNING
            active >= MIN_WALK_MIN -> Kind.WALKING
            else -> null
        }
        val bout = kind?.let {
            Bout(it, start * MINUTE_MS, (last + 1) * MINUTE_MS, steps.toLong())
        }
        reset()
        return bout
    }

    private fun reset() {
        start = -1
        last = -1
        active = 0
        fast = 0
        steps = 0.0
        quiet = 0
    }

    private fun minuteOf(ms: Long) = Math.floorDiv(ms, MINUTE_MS)

    companion object {
        const val MINUTE_MS = 60_000L

        /** Steps in a minute to count as walking: a slow walk is ~80–100. */
        const val ACTIVE_SPM = 60.0

        /** Steps in a minute that only running reaches. */
        const val RUN_SPM = 140.0

        const val MIN_WALK_MIN = 10
        const val MIN_RUN_MIN = 5

        /** Quiet minutes a bout carries on through. */
        const val MAX_PAUSE_MIN = 2

        /** A single bout is cut here (a day out walking becomes several). */
        const val MAX_BOUT_MIN = 6 * 60

        /** A reading covering longer than this is spread over its last part only. */
        const val MAX_SPREAD_MS = 15 * MINUTE_MS

        /** Batched readings arrive up to ~5 min late. */
        const val SETTLE_MS = 6 * MINUTE_MS

        const val MAX_GAP_MIN = 20L
    }
}
