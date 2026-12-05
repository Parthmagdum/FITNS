package com.trakvrs.fitns

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.drawable.Icon
import android.os.Build
import android.os.Bundle
import android.os.SystemClock
import android.service.quicksettings.Tile
import android.service.quicksettings.TileService
import android.view.View
import android.widget.RemoteViews

/**
 * Starting and stopping a bike ride from outside the app: a button on the
 * step-counting notification, the Bike ride widget and a Quick Settings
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

    fun startIntent(context: Context): PendingIntent =
        service(context, RideService.ACTION_START, START_REQUEST)

    fun stopIntent(context: Context): PendingIntent =
        service(context, RideService.ACTION_STOP, STOP_REQUEST)

    /** FITNS on the Cycling page. */
    fun openIntent(context: Context): PendingIntent =
        FitnsWidget.open(context, "cycling", OPEN_REQUEST)

    /** A ride started or stopped: the widget and tile follow. */
    fun refresh(context: Context) {
        RideWidget.drawAll(context)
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

/** Home-screen widget: Start ride, or the ride's clock and Stop. */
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
            val riding = RideService.isRunning(context)
            val views = RemoteViews(context.packageName, R.layout.widget_ride)
            views.setOnClickPendingIntent(R.id.ri_root, RideControls.openIntent(context))
            if (riding) {
                val started = RideService.startedAt(context)
                // The clock runs by itself: no updates needed while riding.
                val base = SystemClock.elapsedRealtime() - (System.currentTimeMillis() - started)
                views.setChronometer(R.id.ri_clock, base, null, true)
                views.setViewVisibility(R.id.ri_clock, View.VISIBLE)
                views.setViewVisibility(R.id.ri_idle, View.GONE)
                views.setTextViewText(R.id.ri_title, "Riding")
                views.setTextViewText(R.id.ri_button_text, "Stop")
                views.setImageViewResource(R.id.ri_button_icon, R.drawable.ic_w_stop)
                views.setInt(R.id.ri_button, "setBackgroundResource", R.drawable.widget_stop_button)
                views.setOnClickPendingIntent(R.id.ri_button, RideControls.stopIntent(context))
            } else {
                views.setChronometer(R.id.ri_clock, SystemClock.elapsedRealtime(), null, false)
                views.setViewVisibility(R.id.ri_clock, View.GONE)
                views.setViewVisibility(R.id.ri_idle, View.VISIBLE)
                views.setTextViewText(R.id.ri_title, "Bike ride")
                views.setTextViewText(R.id.ri_button_text, "Start")
                views.setImageViewResource(R.id.ri_button_icon, R.drawable.ic_w_play)
                views.setInt(R.id.ri_button, "setBackgroundResource", R.drawable.widget_start_button)
                views.setOnClickPendingIntent(R.id.ri_button, RideControls.startIntent(context))
            }
            manager.updateAppWidget(ids, views)
        }
    }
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
        } else if (!RideService.start(this)) {
            // Android wouldn't start it from here: open the Cycling page.
            open()
        }
        show()
    }

    private fun open() {
        val pending = RideControls.openIntent(this)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startActivityAndCollapse(pending)
        } else {
            @Suppress("DEPRECATION")
            startActivityAndCollapse(
                Intent(this, MainActivity::class.java)
                    .putExtra(WaterBar.EXTRA_OPEN, "cycling")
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
