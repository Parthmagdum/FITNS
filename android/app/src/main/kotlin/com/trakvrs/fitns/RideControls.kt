package com.trakvrs.fitns

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.drawable.Icon
import android.location.LocationManager
import android.os.Build
import android.os.Bundle
import android.os.SystemClock
import android.service.quicksettings.Tile
import android.service.quicksettings.TileService
import android.util.SizeF
import android.view.View
import android.widget.RemoteViews

/**
 * Starting and stopping a bike ride from outside the app: the Start ride
 * notification ([RideBar]), the Bike ride widget and a Quick Settings
 * tile. All of them send [RideService] its start or stop action straight
 * away — a tap on a notification, widget or tile lets an app start a
 * foreground service from the background — and [refresh] keeps the widget
 * and tile showing whether a ride is on.
 */
object RideControls {
    private const val START_REQUEST = 4201
    private const val STOP_REQUEST = 4202
    private const val OPEN_REQUEST = 4203

    private fun service(context: Context, action: String, request: Int): PendingIntent {
        val intent = Intent(context, RideService::class.java).setAction(action)
        val flags = PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            PendingIntent.getForegroundService(context, request, intent, flags)
        } else {
            PendingIntent.getService(context, request, intent, flags)
        }
    }

    /**
     * Start ride, through [RideStartActivity]: it checks location at the
     * tap, opening FITNS to ask first if it's not allowed or switched off,
     * else starts the ride without showing anything.
     */
    fun startIntent(context: Context): PendingIntent =
        PendingIntent.getActivity(
            context,
            START_REQUEST,
            Intent(context, RideStartActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_NO_ANIMATION),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )

    /** The phone has GPS and FITNS may not use it yet. */
    fun needsLocation(context: Context): Boolean =
        RideService.hasGps(context) && !RideService.locationAllowed(context)

    /** The phone has GPS and location is switched off. */
    fun locationOff(context: Context): Boolean {
        if (!RideService.hasGps(context)) return false
        val manager = context.getSystemService(Context.LOCATION_SERVICE) as? LocationManager
            ?: return false
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            !manager.isLocationEnabled
        } else {
            !manager.isProviderEnabled(LocationManager.GPS_PROVIDER)
        }
    }

    fun stopIntent(context: Context): PendingIntent =
        service(context, RideService.ACTION_STOP, STOP_REQUEST)

    /** FITNS on the Cycling page. */
    fun openIntent(context: Context): PendingIntent =
        FitnsWidget.open(context, "cycling", OPEN_REQUEST)

    /** A ride started or stopped: the widget and tile follow. */
    fun refresh(context: Context) {
        RideWidget.drawAll(context)
        RideBar.refresh(context)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            try {
                TileService.requestListeningState(
                    context,
                    ComponentName(context, RideTile::class.java),
                )
            } catch (e: Exception) {
                // No tile added, or the system said no: nothing to update.
            }
        }
    }
}

/** Home-screen widget: Start ride, or the ride's clock and Stop. A pill at
 * 3x1; at 2x2 and up a card with a big clock and a full-width button. */
class RideWidget : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) =
        draw(context, manager, ids)

    override fun onAppWidgetOptionsChanged(context: Context, manager: AppWidgetManager, id: Int, options: Bundle) =
        draw(context, manager, intArrayOf(id))

    companion object {
        fun drawAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context) ?: return
            val ids = manager.getAppWidgetIds(ComponentName(context, RideWidget::class.java))
            if (ids.isNotEmpty()) draw(context, manager, ids)
        }

        fun draw(context: Context, manager: AppWidgetManager, ids: IntArray) {
            val variants = listOf(
                SizeF(150f, 40f) to views(context, R.layout.widget_ride, tall = false),
                SizeF(110f, 110f) to views(context, R.layout.widget_ride_tall, tall = true),
            )
            for (id in ids) {
                val views = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    RemoteViews(variants.toMap())
                } else {
                    FitnsWidget.pick(manager.getAppWidgetOptions(id), variants)
                }
                manager.updateAppWidget(id, views)
            }
        }

        private fun views(context: Context, layout: Int, tall: Boolean): RemoteViews {
            val riding = RideService.isRunning(context)
            val views = RemoteViews(context.packageName, layout)
            views.setOnClickPendingIntent(R.id.ri_root, RideControls.openIntent(context))
            if (riding) {
                val started = RideService.startedAt(context)
                // The clock runs by itself: no updates needed while riding.
                val base = SystemClock.elapsedRealtime() - (System.currentTimeMillis() - started)
                views.setChronometer(R.id.ri_clock, base, null, true)
                views.setViewVisibility(R.id.ri_clock, View.VISIBLE)
                views.setViewVisibility(R.id.ri_idle, View.GONE)
                views.setTextViewText(R.id.ri_title, "Riding")
                views.setTextViewText(R.id.ri_button_text, if (tall) "Stop ride" else "Stop")
                views.setImageViewResource(R.id.ri_button_icon, R.drawable.ic_w_stop)
                views.setInt(R.id.ri_button, "setBackgroundResource", R.drawable.widget_stop_button)
                views.setOnClickPendingIntent(R.id.ri_button, RideControls.stopIntent(context))
            } else {
                views.setChronometer(R.id.ri_clock, SystemClock.elapsedRealtime(), null, false)
                views.setViewVisibility(R.id.ri_clock, View.GONE)
                views.setViewVisibility(R.id.ri_idle, View.VISIBLE)
                views.setTextViewText(R.id.ri_title, "Bike ride")
                views.setTextViewText(R.id.ri_button_text, if (tall) "Start ride" else "Start")
                views.setImageViewResource(R.id.ri_button_icon, R.drawable.ic_w_play)
                views.setInt(R.id.ri_button, "setBackgroundResource", R.drawable.widget_start_button)
                views.setOnClickPendingIntent(R.id.ri_button, RideControls.startIntent(context))
            }
            return views
        }
    }
}

/**
 * Bike ride in the notification bar (Settings → Cycling): a silent
 * notification with a Start ride button, there whenever no ride is on.
 * Once a ride starts, the ride's own notification takes over, with Stop;
 * when it ends this one comes back.
 */
object RideBar {
    private const val PREFS = "fitns_ride_bar"
    private const val CHANNEL = "ride_shortcut"
    private const val NOTIFICATION_ID = 4104

    fun isOn(context: Context): Boolean = prefs(context).getBoolean("on", false)

    fun setOn(context: Context, on: Boolean) {
        prefs(context).edit().putBoolean("on", on).apply()
        refresh(context)
    }

    /** Shows the Start ride notification if it's on and no ride is, else removes it. */
    fun refresh(context: Context) {
        val manager = context.getSystemService(NotificationManager::class.java) ?: return
        if (!isOn(context) || !RideService.available(context) || RideService.isRunning(context)) {
            manager.cancel(NOTIFICATION_ID)
            return
        }
        try {
            manager.notify(NOTIFICATION_ID, notification(context))
        } catch (e: SecurityException) {
            // Notifications not allowed: Settings asks for them when this is turned on.
        }
    }

    private fun notification(context: Context): Notification {
        val manager = context.getSystemService(NotificationManager::class.java)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            manager.createNotificationChannel(
                NotificationChannel(CHANNEL, "Bike ride button", NotificationManager.IMPORTANCE_LOW).apply {
                    description = "A Start ride button in the notification bar"
                    setShowBadge(false)
                },
            )
        }
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(context, CHANNEL)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context).setPriority(Notification.PRIORITY_LOW)
        }
        val start = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            Notification.Action.Builder(
                Icon.createWithResource(context, R.drawable.ic_w_play),
                "Start ride",
                RideControls.startIntent(context),
            ).build()
        } else {
            @Suppress("DEPRECATION")
            Notification.Action.Builder(0, "Start ride", RideControls.startIntent(context)).build()
        }
        return builder
            .setSmallIcon(R.drawable.ic_w_bike)
            .setContentTitle("Bike ride")
            .setContentText("Tap Start ride when you set off. Stop it from here too.")
            .setContentIntent(RideControls.openIntent(context))
            .addAction(start)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setShowWhen(false)
            .setCategory(Notification.CATEGORY_STATUS)
            .build()
    }

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
}

/** Quick Settings tile: tap to start a ride, tap again to stop it. */
class RideTile : TileService() {
    override fun onStartListening() {
        super.onStartListening()
        show()
    }

    override fun onClick() {
        super.onClick()
        if (RideService.isRunning(this)) {
            RideService.stop(this)
        } else if (RideControls.needsLocation(this) || RideControls.locationOff(this)) {
            // Location first, and only the app can ask: it asks, then starts.
            open("rideStart")
        } else if (!RideService.start(this)) {
            // Android wouldn't start it from here: open the Cycling page.
            open("cycling")
        }
        show()
    }

    private fun open(page: String) {
        val pending = if (page == "rideStart") {
            RideControls.startIntent(this)
        } else {
            RideControls.openIntent(this)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startActivityAndCollapse(pending)
        } else {
            @Suppress("DEPRECATION")
            startActivityAndCollapse(
                Intent(this, MainActivity::class.java)
                    .putExtra(WaterBar.EXTRA_OPEN, page)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
            )
        }
    }

    private fun show() {
        val tile = qsTile ?: return
        val riding = RideService.isRunning(this)
        tile.state = when {
            !RideService.available(this) -> Tile.STATE_UNAVAILABLE
            riding -> Tile.STATE_ACTIVE
            else -> Tile.STATE_INACTIVE
        }
        tile.label = "Bike ride"
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            tile.subtitle = if (riding) "Riding — tap to stop" else "Tap to start"
        }
        tile.icon = Icon.createWithResource(this, R.drawable.ic_w_bike)
        tile.updateTile()
    }
}
