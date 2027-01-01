package com.trakvrs.fitns

import android.content.Intent
import androidx.media3.common.Player
import androidx.media3.session.MediaSession
import androidx.media3.session.MediaSessionService

/**
 * Keeps FITNS's music playing with the app closed, with Media3's own media
 * notification (cover, play/pause, skip, seek) on the lock screen too.
 * The player and session are [MusicEngine]'s.
 */
class MusicService : MediaSessionService() {
    override fun onCreate() {
        super.onCreate()
        addSession(MusicEngine.session(this))
    }

    override fun onGetSession(controllerInfo: MediaSession.ControllerInfo): MediaSession =
        MusicEngine.session(this)

    /** Swiped away from recents while paused: nothing to keep running for. */
    override fun onTaskRemoved(rootIntent: Intent?) {
        val player = MusicEngine.session(this).player
        if (!player.playWhenReady || player.mediaItemCount == 0 || player.playbackState == Player.STATE_ENDED) {
            stopSelf()
        }
    }

    override fun onDestroy() {
        // The engine stays for the app; only the service goes.
        removeSession(MusicEngine.session(this))
        super.onDestroy()
    }
}
