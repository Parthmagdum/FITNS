package com.trakvrs.fitns

import android.app.Activity
import android.content.Intent
import android.os.Bundle

/**
 * Start ride, from the notification bar, widget or tile. An invisible
 * screen that decides at the moment of the tap — not when the button was
 * drawn — so a location permission given "only this time" and gone since,
 * or location switched off, is noticed: FITNS opens and asks first. When
 * everything's ready the ride starts straight away and nothing shows.
 * Being a screen, it also counts as FITNS in use, which Android wants
 * before a ride may follow the GPS.
 */
class RideStartActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        when {
            RideService.isRunning(this) -> Unit
            RideControls.needsLocation(this) || RideControls.locationOff(this) ->
                open("rideStart")
            !RideService.start(this) -> open("cycling")
        }
        finish()
        @Suppress("DEPRECATION")
        overridePendingTransition(0, 0)
    }

    private fun open(page: String) {
        startActivity(
            Intent(this, MainActivity::class.java)
                .putExtra(WaterBar.EXTRA_OPEN, page)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP),
        )
    }
}
