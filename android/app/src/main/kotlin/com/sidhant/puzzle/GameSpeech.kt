package com.sidhant.puzzle

import android.content.Context
import android.speech.tts.TextToSpeech
import java.util.Locale

/**
 * Reads a question aloud, through Android's own text-to-speech.
 *
 * Why native code rather than a Flutter TTS package, for the same reason as
 * [GameSound]: every one of them carries its own Android module, and this
 * build sits on a Gradle and AGP combination that took several evenings to
 * settle. `android.speech.tts.TextToSpeech` is part of the framework, so
 * nothing is added to pubspec.yaml and a Gradle sync has nothing new to find.
 *
 * Why it is worth having at all: the man this fork is for is eighty-four, his
 * mother tongue is Hindi, and reading is slower for him than listening. A
 * question he can hear is a question he can answer.
 *
 * Two things can go wrong and they look identical from a distance: the engine
 * may not have started, or it may have started without any Hindi voice
 * installed. [describe] tells them apart in one line, the same way the sound
 * test does, because the person debugging it will be holding someone else's
 * tablet.
 */
class GameSpeech(context: Context) {

    companion object {
        const val CHANNEL = "puzzle_for_seniors/speech"

        /** Any id will do; TextToSpeech only requires that there be one. */
        private const val UTTERANCE = "puzzle_for_seniors"

        /**
         * Slower than the default.
         *
         * The default rate is pitched at someone scanning a notification.
         * This is a question being thought about by a man who takes his time,
         * and the single most useful thing that can be done to speech for an
         * older listener is to slow it down.
         */
        private const val RATE = 0.82f

        private val HINDI = Locale("hi", "IN")
    }

    @Volatile
    private var ready = false

    @Volatile
    private var hindiOk = false

    @Volatile
    private var lastError: String? = null

    /**
     * What was asked for before the engine was ready.
     *
     * TextToSpeech takes a few hundred milliseconds to start, and the first
     * question is spoken as soon as the first frame is drawn -- which is
     * sooner than that. Without this the opening question of a session was
     * silently dropped, every time, which looked exactly like speech being
     * broken altogether.
     */
    @Volatile
    private var pending: Pair<String, String>? = null

    private var engine: TextToSpeech? = null

    init {
        try {
            engine = TextToSpeech(context.applicationContext) { status ->
                if (status == TextToSpeech.SUCCESS) {
                    ready = true
                    hindiOk = probe(HINDI)
                    pending?.let { (text, language) ->
                        pending = null
                        speak(text, language)
                    }
                } else {
                    lastError = "the speech engine did not start (status $status)"
                }
            }
        } catch (t: Throwable) {
            lastError = t.message ?: t.javaClass.simpleName
        }
    }

    /** Whether a language can actually be spoken, without selecting it. */
    private fun probe(locale: Locale): Boolean {
        val tts = engine ?: return false
        return try {
            when (tts.isLanguageAvailable(locale)) {
                TextToSpeech.LANG_MISSING_DATA -> {
                    lastError = "no ${locale.displayLanguage} voice is installed"
                    false
                }
                TextToSpeech.LANG_NOT_SUPPORTED -> {
                    lastError = "${locale.displayLanguage} is not supported here"
                    false
                }
                else -> true
            }
        } catch (t: Throwable) {
            lastError = t.message ?: t.javaClass.simpleName
            false
        }
    }

    /** True when [language] ("hi" or anything else) can be spoken now. */
    fun available(language: String): Boolean =
        ready && (if (language == "hi") hindiOk else true)

    /**
     * Speaks [text], cutting off whatever was being said.
     *
     * Returns false rather than making a noise when the language asked for
     * is not installed. Reading Hindi words with an English voice produces
     * something that is not Hindi and not English, and for a listener who is
     * relying on the sound rather than the screen that is worse than silence.
     */
    fun speak(text: String, language: String): Boolean {
        val tts = engine ?: return false
        if (text.isBlank()) return false
        if (!ready) {
            // Hold it until onInit fires; only the most recent is worth
            // keeping, since a newer question has replaced any older one.
            pending = text to language
            return false
        }
        val wanted = if (language == "hi") HINDI else Locale.ENGLISH
        if (language == "hi" && !hindiOk) return false
        return try {
            tts.setLanguage(wanted)
            tts.setSpeechRate(RATE)
            tts.setPitch(1.0f)
            tts.speak(text, TextToSpeech.QUEUE_FLUSH, null, UTTERANCE) ==
                TextToSpeech.SUCCESS
        } catch (t: Throwable) {
            lastError = t.message ?: t.javaClass.simpleName
            false
        }
    }

    fun stop() {
        pending = null
        try {
            engine?.stop()
        } catch (_: Throwable) {
        }
    }

    /** One line for the settings screen, in plain words. */
    fun describe(): String {
        val parts = ArrayList<String>(3)
        parts.add(if (ready) "engine ready" else "engine still starting")
        parts.add(if (hindiOk) "Hindi voice installed" else "no Hindi voice")
        lastError?.let { parts.add("last problem: $it") }
        return parts.joinToString(", ")
    }

    fun release() {
        try {
            engine?.stop()
            engine?.shutdown()
        } catch (_: Throwable) {
        }
        engine = null
        ready = false
        hindiOk = false
        pending = null
    }
}
