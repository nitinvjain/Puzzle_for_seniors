import 'package:flutter/services.dart';

import '../config/app_settings.dart';

/// Says things out loud, through Android's own text-to-speech.
///
/// The native half is `GameSpeech.kt`, reached over a method channel for the
/// same reason the game sounds are: `android.speech.tts.TextToSpeech` is part
/// of the framework, so nothing is added to pubspec.yaml and the build that
/// took evenings to settle does not move.
///
/// Every call here is best-effort and silent on failure. Speech is help, not
/// function: a tablet with no voice installed should play a quieter game, not
/// a broken one.
class SpeechUtil {
  const SpeechUtil._();

  static const MethodChannel _channel =
      MethodChannel('puzzle_for_seniors/speech');

  static bool get _on => AppSettings.speech;

  /// Reads [text] aloud in [language], cutting off anything still being said.
  ///
  /// Nothing happens when the setting is off, the text is empty, or the
  /// platform has no voice for that language -- the native side decides the
  /// last of those, because only it knows what is installed.
  static Future<void> say(String text, String language) async {
    if (!_on) return;
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    try {
      await _channel.invokeMethod<bool>(
        'speak',
        <String, String>{'text': trimmed, 'language': language},
      );
    } catch (_) {
      // No channel, no engine, no matter.
    }
  }

  /// Same, but ignores the setting -- for the test button in settings, where
  /// the whole point is to hear whether it works.
  static Future<void> sayTest(String text, String language) async {
    try {
      await _channel.invokeMethod<bool>(
        'speak',
        <String, String>{'text': text, 'language': language},
      );
    } catch (_) {}
  }

  static Future<void> stop() async {
    try {
      await _channel.invokeMethod<void>('stop');
    } catch (_) {}
  }

  /// Whether this tablet can speak [language] at all.
  static Future<bool> available(String language) async {
    try {
      final ok = await _channel.invokeMethod<bool>(
        'available',
        <String, String>{'language': language},
      );
      return ok ?? false;
    } catch (_) {
      return false;
    }
  }

  /// One line saying what the engine makes of itself, for the settings
  /// screen. Two failures look identical from across a room -- no engine, and
  /// an engine with no Hindi voice -- and this tells them apart.
  static Future<String> describe() async {
    try {
      final report = await _channel.invokeMethod<String>('describe');
      return report ?? 'no answer from the speech engine';
    } catch (_) {
      return 'the speech engine is not reachable on this device';
    }
  }
}
