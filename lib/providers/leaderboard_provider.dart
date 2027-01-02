import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../config/leaderboard_config.dart';
import '../data/leaderboard_api.dart';

/// Whether this phone is on the ladder, and under what name.
///
/// Hand-rolled [NotifierProvider] over a plain Hive box, like the player's
/// name and the life-story facts: the annotation generates a .g.dart and the
/// generator cannot be run from here.
class LeaderboardSettings {
  /// Off until somebody turns it on. His install never shows a rank unless
  /// a person deliberately asks for one.
  final bool enabled;

  /// The name shown to strangers. Separate from the player's name on
  /// purpose -- see [LeaderboardNotifier.setName].
  final String publicName;

  const LeaderboardSettings({required this.enabled, required this.publicName});

  /// A name is required before anything is sent, so turning the switch on
  /// without one leaves the phone off the ladder rather than posting a blank.
  bool get readyToSend =>
      enabled && publicName.trim().isNotEmpty && LeaderboardConfig.isConfigured;

  LeaderboardSettings copyWith({bool? enabled, String? publicName}) =>
      LeaderboardSettings(
        enabled: enabled ?? this.enabled,
        publicName: publicName ?? this.publicName,
      );
}

final leaderboardProvider =
    NotifierProvider<LeaderboardNotifier, LeaderboardSettings>(
        LeaderboardNotifier.new);

class LeaderboardNotifier extends Notifier<LeaderboardSettings> {
  static const String _boxName = 'leaderboard';
  static const String _enabledKey = 'enabled';
  static const String _nameKey = 'public_name';
  static const String _deviceKey = 'device_id';

  /// Short enough to fit a narrow row at the largest text size.
  static const int maxNameLength = 16;

  static Box? _cachedBox;
  static Future<void>? _loading;

  static Future<void> get ready => _loading ?? Future<void>.value();

  static Future<Box> _getBox() async {
    if (_cachedBox != null && _cachedBox!.isOpen) return _cachedBox!;
    _cachedBox = await Hive.openBox(_boxName);
    return _cachedBox!;
  }

  @override
  LeaderboardSettings build() {
    _loading ??= _load();
    return const LeaderboardSettings(enabled: false, publicName: '');
  }

  Future<void> _load() async {
    try {
      final box = await _getBox();
      state = LeaderboardSettings(
        enabled: box.get(_enabledKey) == true,
        publicName: box.get(_nameKey) is String ? box.get(_nameKey) as String : '',
      );
    } catch (_) {
      // Stays off, which is the safe way to fail.
    }
  }

  Future<void> setEnabled(bool value) async {
    state = state.copyWith(enabled: value);
    try {
      final box = await _getBox();
      await box.put(_enabledKey, value);
    } catch (_) {}
  }

  /// The name strangers see.
  ///
  /// Kept apart from [playerNameProvider] rather than reusing it, and the
  /// reason is not tidiness. That name is whatever the family typed for
  /// whoever is playing -- on this tablet, an eighty-four-year-old man's
  /// actual name. Publishing it to a public list, because he once typed it
  /// into a greeting, would be sending a vulnerable person's name to
  /// strangers on the strength of something he never agreed to. So this is
  /// a second field, typed once, with the screen saying plainly that it goes
  /// online.
  Future<void> setName(String raw) async {
    final cleaned = _clean(raw);
    state = state.copyWith(publicName: cleaned);
    try {
      final box = await _getBox();
      await box.put(_nameKey, cleaned);
    } catch (_) {}
  }

  /// This phone's id on the table: random, made once, never shown.
  ///
  /// It exists so that a phone replaces its own row instead of adding one
  /// every time a game finishes. It is not an identifier of a person and is
  /// never displayed or sent anywhere but the one upsert.
  Future<String> deviceId() async {
    try {
      final box = await _getBox();
      final saved = box.get(_deviceKey);
      if (saved is String && saved.length >= 8) return saved;
      final made = _randomId();
      await box.put(_deviceKey, made);
      return made;
    } catch (_) {
      return '';
    }
  }

  /// Sends the current total, if this phone is on the ladder at all.
  ///
  /// Awaited by nobody: called from the completion path and allowed to fail
  /// in silence.
  Future<void> submit(int xp) async {
    if (!state.readyToSend) return;
    final device = await deviceId();
    if (device.isEmpty) return;
    await LeaderboardApi.submit(
      device: device,
      name: state.publicName,
      xp: xp,
    );
  }

  static String _clean(String raw) {
    final collapsed = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (collapsed.length <= maxNameLength) return collapsed;
    var cut = collapsed.substring(0, maxNameLength);
    // Cutting by code unit can leave half of a surrogate pair behind -- an
    // emoji sliced down the middle -- and a lone surrogate is not valid text
    // to encode or to store. Drop it.
    if (cut.isNotEmpty) {
      final last = cut.codeUnitAt(cut.length - 1);
      if (last >= 0xD800 && last <= 0xDBFF) {
        cut = cut.substring(0, cut.length - 1);
      }
    }
    return cut.trim();
  }

  static String _randomId() {
    const alphabet = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final random = Random.secure();
    return List<String>.generate(
        24, (_) => alphabet[random.nextInt(alphabet.length)]).join();
  }

  /// Exposed for testing the cleaning rules without a Hive box.
  static String cleanForTest(String raw) => _clean(raw);
}
