package com.trakvrs.fitns

import kotlin.math.sqrt

/**
 * Keeps vehicle vibration out of the step count. Pure logic, no Android:
 * [StepFilter] feeds it.
 *
 * Android's step counter counts any rhythmic jolt as a step, so riding a
 * motorbike, a bus or a bumpy road can add "steps". Walking has a fairly
 * steady rhythm; a vehicle's jolts don't. Every step-detector event is
 * judged by its rhythm — but the benefit of the doubt goes to walking,
 * because a missed real step is worse than a stray jolt:
 *
 *  * A run of steps counts once [CONFIRM_STEPS] of them come at a human
 *    pace with an even enough rhythm — then all of them count.
 *  * While it holds, steps keep counting as long as each stays roughly at
 *    the run's pace (half to double). Out of rhythm, a new run starts.
 *  * A short run (around the house: a few steps to the kitchen) counts too,
 *    unless its rhythm was erratic — that's what jolts look like.
 *  * Only a long run that never settles into a rhythm is taken back off.
 *
 * The step *counter* stays the source of truth: [report] passes on its
 * increases, minus the jolts judged not to be steps, and holds back steps
 * still being judged. When the counter climbs by clearly more than the
 * detector saw (a phone that drops detector events while asleep), the
 * detector can't be trusted for that stretch, so nothing is taken off and
 * the counter's increase counts whole: the filter can never make the count
 * lower than real walking.
 */
class StepRhythm(
    /**
     * The filtered total last reported, and the raw counter it came from.
     * Negative = none yet: the first reading passes straight through.
     */
    var reported: Long,
    var lastRaw: Long,
) {
    private var lastStepNs = 0L
    private val gaps = ArrayDeque<Long>()
    private var confirmed = false

    /** Steps in the current run, not yet judged. */
    private var pending = 0

    /** Counter increases held back for [pending] steps. */
    private var held = 0L

    /**
     * Steps held back while their run is judged. [StepFilter] saves this, so
     * if Android stops FITNS mid-judgement they're counted, not lost.
     */
    val heldSteps: Long
        get() = held

    /** Jolts judged not to be steps that the counter may still add. */
    private var toTakeOff = 0L
    private var takenOffAtNs = 0L

    /**
     * The counter's steps and the detector's events since the window began,
     * and the steps the filter kept from the total in it. A detector that
     * saw clearly fewer steps than the counter was missing events, so what
     * was kept back goes back on.
     */
    private var windowCounted = 0L
    private var windowDetected = 0L
    private var windowRemoved = 0L

    /** Every jolt taken off so far, for tests and logs. */
    var rejected = 0L
        private set

    /** A step-detector event at [ns] (nanoseconds since boot). */
    fun onStep(ns: Long) {
        windowDetected++
        val gap = if (lastStepNs == 0L) -1L else ns - lastStepNs
        lastStepNs = ns
        if (gap < MIN_GAP_NS || gap > MAX_GAP_NS) {
            // Too fast to be a step, or after a pause: a new run starts here.
            endRun(ns)
            pending = 1
            return
        }
        if (confirmed) {
            val typical = median(gaps)
            if (gap >= typical / 2 && gap <= typical * 2) {
                push(gap)
                return
            }
            // Out of step with the walk: a new run starts with this step.
            endRun(ns)
            pending = 1
            return
        }
        pending++
        push(gap)
        if (pending < CONFIRM_STEPS) return
        if (steady(gaps, MAX_UNEVENNESS)) {
            // A walk: every step of it counts, the first ones too.
            confirmed = true
            release()
        } else {
            // Not steady yet: the oldest jolt can't be part of a walk.
            pending--
            gaps.removeFirst()
            takeOff(1, ns)
        }
    }

    /**
     * The step counter read [raw] at [nowNs]: returns the filtered total,
     * which never goes down except when the counter itself restarted.
     */
    fun report(raw: Long, nowNs: Long): Long {
        if (lastRaw < 0 || reported < 0) {
            lastRaw = raw
            reported = raw
            resetWindow()
            return reported
        }
        // The last run ended a while ago (the walk to the kitchen is over):
        // judge it now, not only when the next step comes, which may be
        // hours away.
        if (pending > 0 && lastStepNs != 0L && nowNs - lastStepNs > MAX_GAP_NS) endRun(nowNs)
        var increase = raw - lastRaw
        if (increase < 0) {
            // The counter restarted (a reboot): so does the filtered total.
            reported = 0
            held = 0
            toTakeOff = 0
            resetWindow()
            increase = raw
        }
        lastRaw = raw
        windowCounted += increase
        val off = minOf(toTakeOff, increase)
        toTakeOff -= off
        windowRemoved += off
        increase -= off
        val hold = minOf((pending - held).coerceAtLeast(0), increase)
        held += hold
        increase -= hold
        reported += increase
        // Jolts the counter never counted itself (its own filter caught
        // them) mustn't come off later, real steps.
        if (nowNs - takenOffAtNs > STALE_NS) toTakeOff = 0
        if (windowCounted >= WINDOW_STEPS) {
            if (windowDetected * 5 < windowCounted * 4) {
                // The detector saw under 80% of the counter's steps: it was
                // asleep or dropping events, so its rhythm can't be judged.
                // Trust the counter for this stretch.
                reported += windowRemoved + held
                held = 0
                toTakeOff = 0
                pending = 0
                confirmed = false
                gaps.clear()
            }
            resetWindow()
        }
        return reported
    }

    private fun resetWindow() {
        windowCounted = 0
        windowDetected = 0
        windowRemoved = 0
    }

    /**
     * A run ended. Unconfirmed, it still counts if it was short and not
     * erratic — a few steps around the house.
     */
    private fun endRun(ns: Long) {
        if (!confirmed && pending > 0) {
            if (pending < CONFIRM_STEPS && !erratic(gaps)) release() else takeOff(pending.toLong(), ns)
        }
        confirmed = false
        pending = 0
        gaps.clear()
    }

    /** The run's steps count: whatever the counter held for them goes on. */
    private fun release() {
        reported += held
        held = 0
        pending = 0
    }

    private fun takeOff(steps: Long, ns: Long) {
        rejected += steps
        val dropped = minOf(held, steps)
        held -= dropped
        windowRemoved += dropped
        toTakeOff += steps - dropped
        takenOffAtNs = ns
    }

    private fun push(gap: Long) {
        gaps.addLast(gap)
        while (gaps.size > CONFIRM_STEPS) gaps.removeFirst()
    }

    companion object {
        /** Steps at a steady pace before a run is confirmed as walking. */
        const val CONFIRM_STEPS = 8

        /** Faster than 4 a second isn't stepping; slower than one per 2.5 s is a pause. */
        const val MIN_GAP_NS = 250_000_000L
        const val MAX_GAP_NS = 2_500_000_000L

        /** How uneven a walk's rhythm may be (coefficient of variation). */
        const val MAX_UNEVENNESS = 0.3

        /** Above this, a short run is jolts, not steps. */
        const val ERRATIC = 0.45

        /** Counter steps per window comparing the detector with the counter. */
        const val WINDOW_STEPS = 40L

        const val STALE_NS = 30_000_000_000L

        fun steady(gaps: Collection<Long>, limit: Double): Boolean {
            if (gaps.size < CONFIRM_STEPS - 1) return false
            return unevenness(gaps) < limit
        }

        /** A short run's rhythm is too uneven for walking. Two steps or fewer can't tell. */
        fun erratic(gaps: Collection<Long>): Boolean = gaps.size >= 2 && unevenness(gaps) >= ERRATIC

        fun unevenness(gaps: Collection<Long>): Double {
            if (gaps.isEmpty()) return 0.0
            val mean = gaps.average()
            if (mean <= 0) return 0.0
            val spread = sqrt(gaps.sumOf { (it - mean) * (it - mean) } / gaps.size)
            return spread / mean
        }

        fun median(gaps: Collection<Long>): Long {
            val sorted = gaps.sorted()
            return if (sorted.isEmpty()) 500_000_000L else sorted[sorted.size / 2]
        }
    }
}
