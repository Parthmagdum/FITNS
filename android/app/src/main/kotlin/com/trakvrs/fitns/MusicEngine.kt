package com.trakvrs.fitns

import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.media.audiofx.BassBoost
import android.media.audiofx.Equalizer
import android.media.audiofx.LoudnessEnhancer
import android.net.Uri
import android.os.Build
import androidx.media3.common.AudioAttributes
import androidx.media3.common.C
import androidx.media3.common.MediaItem
import androidx.media3.common.MediaMetadata
import androidx.media3.common.PlaybackException
import androidx.media3.common.PlaybackParameters
import androidx.media3.common.Player
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.session.MediaSession

/**
 * FITNS's music player: Media3's ExoPlayer holding the whole queue, in a
 * media session — so the notification, the lock screen, a headset or the
 * car can play, pause and skip with FITNS closed, and it ducks for
 * navigation and stops when the headphones come out. One per app, made on
 * first use; [MusicService] keeps it alive in the background.
 *
 * Also the sound: Android's own equalizer, bass boost and loudness on the
 * player's audio session.
 */
object MusicEngine {
    private var player: ExoPlayer? = null
    private var session: MediaSession? = null

    /** Told whenever what's playing changes (MainActivity, for Dart). */
    var onChange: ((Map<String, Any?>) -> Unit)? = null

    /** Pause when the song playing ends (the sleep timer's "end of song"). */
    var pauseAtEnd = false

    private var equalizer: Equalizer? = null
    private var bass: BassBoost? = null
    private var loudness: LoudnessEnhancer? = null
    private var sound: Map<*, *>? = null

    fun player(context: Context): ExoPlayer {
        player?.let { return it }
        val app = context.applicationContext
        val p = ExoPlayer.Builder(app)
            .setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(C.USAGE_MEDIA)
                    .setContentType(C.AUDIO_CONTENT_TYPE_MUSIC)
                    .build(),
                // Calls and other apps pause it; navigation ducks it.
                true,
            )
            .setHandleAudioBecomingNoisy(true)
            .setWakeMode(C.WAKE_MODE_LOCAL)
            .build()
        p.addListener(object : Player.Listener {
            override fun onEvents(player: Player, events: Player.Events) {
                onChange?.invoke(state())
            }

            override fun onMediaItemTransition(item: MediaItem?, reason: Int) {
                if (pauseAtEnd && reason == Player.MEDIA_ITEM_TRANSITION_REASON_AUTO) {
                    pauseAtEnd = false
                    p.pause()
                }
            }

            override fun onPlayerError(error: PlaybackException) {
                // A file that won't play: on to the next, unless it's the last.
                if (p.hasNextMediaItem()) {
                    p.seekToNextMediaItem()
                    p.prepare()
                    p.play()
                }
                onChange?.invoke(state() + ("error" to (error.message ?: "error")))
            }

            override fun onAudioSessionIdChanged(audioSessionId: Int) {
                attachSound(audioSessionId)
            }
        })
        player = p
        attachSound(p.audioSessionId)
        return p
    }

    fun session(context: Context): MediaSession {
        session?.let { return it }
        val app = context.applicationContext
        val open = PendingIntent.getActivity(
            app,
            7,
            Intent(app, MainActivity::class.java)
                .setAction(Intent.ACTION_MAIN)
                .putExtra(WaterBar.EXTRA_OPEN, "music")
                .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val s = MediaSession.Builder(app, player(app))
            .setId("fitns_music")
            .setSessionActivity(open)
            .build()
        session = s
        return s
    }

    /** Makes sure the background service (and the notification) runs. */
    private fun keepAlive(context: Context) {
        val intent = Intent(context, MusicService::class.java)
        try {
            context.startService(intent)
        } catch (e: Exception) {
            // In the background without leave to start: it plays while open.
        }
    }

    private fun item(song: Map<*, *>): MediaItem {
        val uri = song["uri"] as? String ?: ""
        val meta = MediaMetadata.Builder()
            .setTitle(song["title"] as? String)
            .setArtist(song["artist"] as? String)
            .setAlbumTitle(song["album"] as? String)
        (song["albumId"] as? Number)?.toLong()?.takeIf { it > 0 }?.let { album ->
            meta.setArtworkUri(Uri.parse("content://media/external/audio/albumart/$album"))
        }
        return MediaItem.Builder()
            .setMediaId(uri)
            .setUri(Uri.parse(uri))
            .setMediaMetadata(meta.build())
            .build()
    }

    /** Puts [songs] in the queue, at [index] and [positionMs]; plays if asked. */
    fun setQueue(context: Context, songs: List<*>, index: Int, positionMs: Long, play: Boolean) {
        val p = player(context)
        session(context)
        val items = songs.mapNotNull { (it as? Map<*, *>)?.let(::item) }
        if (items.isEmpty()) {
            p.clearMediaItems()
            return
        }
        p.setMediaItems(items, index.coerceIn(0, items.size - 1), positionMs.coerceAtLeast(0))
        p.prepare()
        if (play) {
            keepAlive(context)
            p.play()
        }
    }

    fun play(context: Context) {
        val p = player(context)
        session(context)
        if (p.mediaItemCount == 0) return
        if (p.playbackState == Player.STATE_IDLE) p.prepare()
        if (p.playbackState == Player.STATE_ENDED) p.seekTo(0, 0)
        keepAlive(context)
        p.play()
    }

    fun pause() {
        player?.pause()
    }

    fun next() {
        val p = player ?: return
        if (p.hasNextMediaItem()) p.seekToNextMediaItem() else if (p.repeatMode != Player.REPEAT_MODE_OFF) p.seekTo(0, 0)
    }

    /** Back to the start of the song if it's past 3 s, else the one before. */
    fun previous() {
        player?.seekToPrevious()
    }

    fun seekTo(index: Int, positionMs: Long) {
        val p = player ?: return
        if (index in 0 until p.mediaItemCount) p.seekTo(index, positionMs.coerceAtLeast(0))
    }

    fun seek(positionMs: Long) {
        player?.seekTo(positionMs.coerceAtLeast(0))
    }

    fun setShuffle(on: Boolean) {
        player?.shuffleModeEnabled = on
    }

    /** "off", "all" or "one". */
    fun setRepeat(mode: String) {
        player?.repeatMode = when (mode) {
            "one" -> Player.REPEAT_MODE_ONE
            "off" -> Player.REPEAT_MODE_OFF
            else -> Player.REPEAT_MODE_ALL
        }
    }

    fun setVolume(v: Double) {
        player?.volume = v.toFloat().coerceIn(0f, 1f)
    }

    fun setSpeed(speed: Double) {
        player?.playbackParameters = PlaybackParameters(speed.toFloat().coerceIn(0.5f, 2f))
    }

    fun setSkipSilence(on: Boolean) {
        player?.skipSilenceEnabled = on
    }

    fun insert(context: Context, at: Int, songs: List<*>) {
        val p = player(context)
        val items = songs.mapNotNull { (it as? Map<*, *>)?.let(::item) }
        p.addMediaItems(at.coerceIn(0, p.mediaItemCount), items)
        if (p.playbackState == Player.STATE_IDLE) p.prepare()
    }

    fun removeAt(index: Int) {
        val p = player ?: return
        if (index in 0 until p.mediaItemCount) p.removeMediaItem(index)
    }

    fun move(from: Int, to: Int) {
        val p = player ?: return
        if (from in 0 until p.mediaItemCount && to in 0 until p.mediaItemCount) p.moveMediaItem(from, to)
    }

    fun stop() {
        player?.let {
            it.stop()
            it.clearMediaItems()
        }
    }

    /** What's playing, for Dart. */
    fun state(): Map<String, Any?> {
        val p = player ?: return mapOf("index" to null, "playing" to false, "count" to 0)
        return mapOf(
            "index" to if (p.mediaItemCount == 0) null else p.currentMediaItemIndex,
            "uri" to p.currentMediaItem?.mediaId,
            "playing" to p.isPlaying,
            "wantsToPlay" to p.playWhenReady,
            "buffering" to (p.playbackState == Player.STATE_BUFFERING),
            "ended" to (p.playbackState == Player.STATE_ENDED),
            "count" to p.mediaItemCount,
            "shuffle" to p.shuffleModeEnabled,
            "repeat" to when (p.repeatMode) {
                Player.REPEAT_MODE_ONE -> "one"
                Player.REPEAT_MODE_OFF -> "off"
                else -> "all"
            },
            "speed" to p.playbackParameters.speed.toDouble(),
        )
    }

    fun position(): Map<String, Any> {
        val p = player ?: return mapOf("position" to 0, "duration" to 0, "playing" to false)
        val duration = p.duration.takeIf { it != C.TIME_UNSET } ?: 0L
        return mapOf(
            "position" to p.currentPosition,
            "duration" to duration,
            "playing" to p.isPlaying,
            "index" to p.currentMediaItemIndex,
        )
    }

    // ── Sound ────────────────────────────────────────────────────────────

    /** The equalizer's presets and bands, to offer in Dart. */
    fun soundOptions(): Map<String, Any?> {
        val eq = equalizer ?: return mapOf("available" to false)
        return try {
            val bands = (0 until eq.numberOfBands).map { b ->
                mapOf("hz" to eq.getCenterFreq(b.toShort()) / 1000, "level" to eq.getBandLevel(b.toShort()).toInt())
            }
            val range = eq.bandLevelRange
            mapOf(
                "available" to true,
                "presets" to (0 until eq.numberOfPresets).map { eq.getPresetName(it.toShort()) },
                "bands" to bands,
                "min" to range[0].toInt(),
                "max" to range[1].toInt(),
                "bass" to (bass != null),
                "loudness" to (loudness != null),
            )
        } catch (e: Exception) {
            mapOf("available" to false)
        }
    }

    /**
     * Applies {on, preset (-1: own bands), bands: [millibels], bass:
     * 0–1000, loudness: millibels}. Kept, and applied again when the audio
     * session changes.
     */
    fun applySound(settings: Map<*, *>?) {
        sound = settings
        val on = settings?.get("on") == true
        try {
            equalizer?.enabled = on
            bass?.enabled = on && ((settings?.get("bass") as? Number)?.toInt() ?: 0) > 0
            loudness?.enabled = on && ((settings?.get("loudness") as? Number)?.toInt() ?: 0) > 0
            if (!on) return
            val eq = equalizer
            val preset = (settings?.get("preset") as? Number)?.toInt() ?: -1
            if (eq != null) {
                if (preset >= 0 && preset < eq.numberOfPresets) {
                    eq.usePreset(preset.toShort())
                } else {
                    (settings?.get("bands") as? List<*>)?.forEachIndexed { b, level ->
                        if (b < eq.numberOfBands && level is Number) eq.setBandLevel(b.toShort(), level.toShort())
                    }
                }
            }
            (settings?.get("bass") as? Number)?.let { bass?.setStrength(it.toInt().coerceIn(0, 1000).toShort()) }
            (settings?.get("loudness") as? Number)?.let { loudness?.setTargetGain(it.toInt().coerceIn(0, 1500)) }
        } catch (e: Exception) {
            // An effect this phone doesn't do: the rest still apply.
        }
    }

    private fun attachSound(sessionId: Int) {
        if (sessionId == C.AUDIO_SESSION_ID_UNSET) return
        listOf(equalizer, bass, loudness).forEach { it?.release() }
        equalizer = try { Equalizer(0, sessionId) } catch (e: Exception) { null }
        bass = try { BassBoost(0, sessionId) } catch (e: Exception) { null }
        loudness = if (Build.VERSION.SDK_INT >= 19) {
            try { LoudnessEnhancer(sessionId) } catch (e: Exception) { null }
        } else {
            null
        }
        applySound(sound)
    }

    /** Lets go of everything — the service is stopping for good. */
    fun release() {
        session?.release()
        session = null
        listOf(equalizer, bass, loudness).forEach { it?.release() }
        equalizer = null
        bass = null
        loudness = null
        player?.release()
        player = null
    }
}
