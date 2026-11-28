package com.sidhant.puzzle

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private var sound: GameSound? = null
    private var speech: GameSpeech? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Configured once per engine normally, but a cached engine can arrive
        // here twice; letting the old player go first means no orphaned audio
        // threads if it ever does.
        sound?.release()
        speech?.release()

        val player = GameSound(applicationContext)
        sound = player

        val voice = GameSpeech(applicationContext)
        speech = voice

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, GameSound.CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "tap" -> {
                        player.play(GameSound.TAP)
                        result.success(null)
                    }
                    "complete" -> {
                        player.play(GameSound.COMPLETE)
                        result.success(null)
                    }
                    "describe" -> result.success(player.describe())
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, GameSpeech.CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "speak" -> {
                        val text = call.argument<String>("text") ?: ""
                        val language = call.argument<String>("language") ?: "en"
                        result.success(voice.speak(text, language))
                    }
                    "stop" -> {
                        voice.stop()
                        result.success(null)
                    }
                    "available" -> {
                        val language = call.argument<String>("language") ?: "en"
                        result.success(voice.available(language))
                    }
                    "describe" -> result.success(voice.describe())
                    else -> result.notImplemented()
                }
            }
    }

    override fun onDestroy() {
        sound?.release()
        sound = null
        speech?.release()
        speech = null
        super.onDestroy()
    }
}
