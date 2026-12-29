package com.trakvrs.fitns

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFocusRequest
import android.media.AudioManager
import android.os.Build
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import java.util.Locale

/**
 * Spoken cues — the rest and the next set in a workout, each kilometre on a
 * ride — through the phone's own text-to-speech engine: offline, no
 * account. Music playing in any app ducks while it speaks.
 *
 * One engine for the whole app, started on first use; lines said before it
 * is ready wait for it. Whether cues are on is kept in preferences
 * ([setEnabled]) so the ride tracker can ask with FITNS closed.
 */
object Voice {
    private const val PREFS = "fitns_voice"
    private const val KEY_ON = "on"

    private var tts: TextToSpeech? = null
    private var ready = false
    private val waiting = mutableListOf<String>()
    private var focus: AudioFocusRequest? = null
    private var counter = 0

    private val attributes: AudioAttributes = AudioAttributes.Builder()
        .setUsage(AudioAttributes.USAGE_ASSISTANCE_NAVIGATION_GUIDANCE)
        .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
        .build()

    fun setEnabled(context: Context, on: Boolean) {
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            .edit().putBoolean(KEY_ON, on).apply()
        if (!on) stop()
    }

    fun enabled(context: Context): Boolean =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getBoolean(KEY_ON, false)

    @Synchronized
    fun say(context: Context, text: String) {
        if (text.isBlank()) return
        val engine = tts
        if (engine == null) {
            waiting.add(text)
            val app = context.applicationContext
            tts = TextToSpeech(app) { status -> onReady(app, status) }
            return
        }
        if (!ready) {
            waiting.add(text)
            return
        }
        speak(context.applicationContext, engine, text)
    }

    @Synchronized
    fun stop() {
        waiting.clear()
        tts?.stop()
    }

    @Synchronized
    private fun onReady(context: Context, status: Int) {
        val engine = tts ?: return
        if (status != TextToSpeech.SUCCESS) {
            // No engine on this phone: drop the lines rather than retry forever.
            waiting.clear()
            tts = null
            return
        }
        val locale = Locale.getDefault()
        val fits = engine.isLanguageAvailable(locale) >= TextToSpeech.LANG_AVAILABLE
        engine.language = if (fits) locale else Locale.US
        engine.setAudioAttributes(attributes)
        engine.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
            override fun onStart(utteranceId: String?) = Unit
            override fun onDone(utteranceId: String?) {
                if (!engine.isSpeaking) release(context)
            }
            @Deprecated("Deprecated in Java")
            override fun onError(utteranceId: String?) = release(context)
        })
        ready = true
        for (line in waiting) speak(context, engine, line)
        waiting.clear()
    }

    private fun speak(context: Context, engine: TextToSpeech, text: String) {
        duck(context)
        engine.speak(text, TextToSpeech.QUEUE_ADD, null, "fitns-${counter++}")
    }

    /** Asks music in other apps to go quiet while a line is said. */
    private fun duck(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O || focus != null) return
        val request = AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK)
            .setAudioAttributes(attributes)
            .build()
        focus = request
        (context.getSystemService(Context.AUDIO_SERVICE) as AudioManager).requestAudioFocus(request)
    }

    @Synchronized
    private fun release(context: Context) {
        val request = focus ?: return
        focus = null
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            (context.getSystemService(Context.AUDIO_SERVICE) as AudioManager)
                .abandonAudioFocusRequest(request)
        }
    }
}
