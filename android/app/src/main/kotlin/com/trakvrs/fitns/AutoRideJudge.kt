package com.trakvrs.fitns

/**
 * Says whether the phone's motion is a bike ride, and when the ride ended.
 * Pure logic, no Android: [MotionWatch] feeds it.
 *
 * It counts pedal turns with the Cycling page's own [PedalCadence], which
 * only counts a steady rhythm of smooth thigh swings and stops at the jolt
 * of a footstep. The step detector isn't fed in: many phones fire it with
 * every pedal stroke, and without GPS that would stop the count.
 *
 *  * A short check ([PROBE_MS]) that counts [PROBE_TURNS] turns or more is
 *    pedalling: a ride has started.
 *  * The ride has ended once no turn has come for [STOP_NS]: stops at
 *    lights and short coasts are shorter.
 */
class AutoRideJudge(private val startNs: Long) {
    val pedal = PedalCadence()

    private var lastRevolutions = 0L

    /** When the last pedal turn was counted (sensor nanoseconds). */
    var lastTurnNs = startNs
        private set

    fun onAccel(ns: Long, x: Float, y: Float, z: Float) {
        pedal.onSample(ns, x, y, z)
        track(ns)
    }

    fun onGyro(ns: Long, x: Float, y: Float, z: Float) {
        pedal.onRotation(ns, x, y, z)
        track(ns)
    }

    private fun track(ns: Long) {
        if (pedal.revolutions != lastRevolutions) {
            lastRevolutions = pedal.revolutions
            lastTurnNs = ns
        }
    }

    /** Enough steady turns in the check to call it pedalling. */
    val pedalling: Boolean
        get() = pedal.revolutions >= PROBE_TURNS

    /** No turn for [STOP_NS]: the ride is over. */
    fun stopped(ns: Long): Boolean = ns - lastTurnNs > STOP_NS

    /** Worth keeping: [MIN_MOVING_NS] or more spent pedalling. */
    val worthKeeping: Boolean
        get() = pedal.movingNs >= MIN_MOVING_NS

    /** Average turns a minute over the moving time. */
    val averageCadence: Int
        get() = if (pedal.movingNs <= 0) 0 else (pedal.revolutions * 60_000_000_000L / pedal.movingNs).toInt()

    companion object {
        /** How long the check listens. */
        const val PROBE_MS = 45_000L

        /** Turns in the check that mean pedalling (riding is 50–90 a minute). */
        const val PROBE_TURNS = 20L

        const val STOP_NS = 5 * 60 * 1_000_000_000L

        const val MIN_MOVING_NS = 5 * 60 * 1_000_000_000L
    }
}
