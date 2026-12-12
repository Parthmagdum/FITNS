package com.trakvrs.fitns

import java.io.File

/**
 * The way a ride goes: the GPS points [RideGps] measured it through, kept
 * in a small text file in FITNS's private storage (one `lat,lon` line per
 * point) so a ride survives FITNS or the service being restarted. Points
 * closer than [MIN_GAP_M] to the last one kept are dropped: a 20 km ride is
 * then around a thousand points, a few tens of KB.
 *
 * Nothing leaves the phone: FITNS has no internet permission, and the route
 * is drawn without a map.
 */
class RideRoute(private val file: File) {
    private var lastLat = Double.NaN
    private var lastLon = Double.NaN

    init {
        // Carry on from a ride already under way (the service restarted).
        read(file).let { points ->
            if (points.size >= 2) {
                lastLat = points[points.size - 2]
                lastLon = points[points.size - 1]
            }
        }
    }

    fun add(latitude: Double, longitude: Double) {
        if (!lastLat.isNaN() &&
            RideGps.distanceM(lastLat, lastLon, latitude, longitude) < MIN_GAP_M
        ) return
        lastLat = latitude
        lastLon = longitude
        try {
            file.appendText("%.6f,%.6f\n".format(java.util.Locale.ROOT, latitude, longitude))
        } catch (e: Exception) {
            // Storage full or gone: the ride still counts, just without its way.
        }
    }

    companion object {
        const val MIN_GAP_M = 10.0

        /** The points as latitude, longitude, latitude, …; empty if none. */
        fun read(file: File): DoubleArray {
            if (!file.exists()) return DoubleArray(0)
            val out = ArrayList<Double>()
            try {
                file.forEachLine { line ->
                    val parts = line.split(',')
                    if (parts.size == 2) {
                        val lat = parts[0].toDoubleOrNull()
                        val lon = parts[1].toDoubleOrNull()
                        if (lat != null && lon != null) {
                            out.add(lat)
                            out.add(lon)
                        }
                    }
                }
            } catch (e: Exception) {
                return DoubleArray(0)
            }
            return out.toDoubleArray()
        }
    }
}
