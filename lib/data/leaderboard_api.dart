import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/leaderboard_config.dart';

/// One line of the ladder.
class LeaderboardEntry {
  final String name;
  final int xp;

  /// 1 for the top of the list.
  final int place;

  const LeaderboardEntry({
    required this.name,
    required this.xp,
    required this.place,
  });
}

/// The whole of the app's networking.
///
/// Plain HTTP against the table's REST endpoint, through `package:http`,
/// which was already in the dependency tree and is pure Dart. The Firebase
/// and Supabase SDKs would each have meant platform channels, a Gradle
/// plugin, a generated config file and several megabytes of APK; this needs
/// none of those, works the same on the web build, and there is nothing in
/// it that can fail at build time.
///
/// Every method here answers with a value rather than throwing, and every
/// one gives up after a few seconds. A leaderboard that is slow, broken or
/// unreachable must cost the player nothing at all: he is eighty-four and he
/// is playing a game, and the ladder is the least important thing on the
/// screen.
class LeaderboardApi {
  static const Duration _timeout = Duration(seconds: 6);

  static Map<String, String> get _headers => <String, String>{
        'apikey': LeaderboardConfig.anonKey,
        'Authorization': 'Bearer ${LeaderboardConfig.anonKey}',
        // charset spelled out rather than left to the default: the names
        // on this ladder are Devanagari, and a body encoded as latin-1 would
        // be rejected or mangled.
        'Content-Type': 'application/json; charset=utf-8',
      };

  static Uri _uri(String path, [Map<String, String>? query]) =>
      Uri.parse('${LeaderboardConfig.url}/rest/v1/$path')
          .replace(queryParameters: query);

  /// Sends a score, replacing whatever this device sent before.
  ///
  /// One row per device rather than one per game finished, so a ladder of ten
  /// cannot fill up with ten entries belonging to the same person.
  ///
  /// Returns true only on a confirmed write. Nothing is retried and nothing
  /// is queued: the next finished game sends the total again, which is the
  /// same number or a larger one, so a lost write costs nothing.
  static Future<bool> submit({
    required String device,
    required String name,
    required int xp,
  }) async {
    if (!LeaderboardConfig.isConfigured) return false;
    if (name.trim().isEmpty) return false;
    if (xp <= 0 || xp > LeaderboardConfig.maxPlausibleXp) return false;

    try {
      final response = await http
          .post(
            // on_conflict names the column explicitly, and it is not
            // optional. PostgREST resolves a merge against the PRIMARY KEY
            // unless told otherwise, so without this the upsert would insert
            // a fresh row on every finished game and the top ten would fill
            // up with one person's afternoon. device is the primary key of
            // this table as well, so the two agree.
            _uri('scores', <String, String>{'on_conflict': 'device'}),
            headers: <String, String>{
              ..._headers,
              'Prefer': 'resolution=merge-duplicates,return=minimal',
            },
            body: jsonEncode(<String, dynamic>{
              'device': device,
              'name': name.trim(),
              'xp': xp,
            }),
          )
          .timeout(_timeout);
      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (_) {
      // Offline, refused, timed out, or the table is gone. None of it is
      // worth telling him about in the middle of a game.
      return false;
    }
  }

  /// The top of the ladder, best first. Empty on any failure at all, which
  /// the screen shows as "could not be fetched" rather than as an empty
  /// leaderboard.
  static Future<List<LeaderboardEntry>?> top({
    int limit = LeaderboardConfig.topN,
  }) async {
    if (!LeaderboardConfig.isConfigured) return null;

    try {
      final response = await http
          .get(
            // The device column is deliberately not selected. It is the only
            // thing identifying a row, and a ladder that published it would
            // let anyone overwrite anyone.
            _uri('scores', <String, String>{
              'select': 'name,xp',
              'order': 'xp.desc',
              'limit': '$limit',
            }),
            headers: _headers,
          )
          .timeout(_timeout);

      if (response.statusCode < 200 || response.statusCode >= 300) return null;

      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! List) return null;

      final entries = <LeaderboardEntry>[];
      for (final row in decoded) {
        if (row is! Map) continue;
        final name = row['name'];
        final xp = row['xp'];
        if (name is! String || xp is! int) continue;
        entries.add(LeaderboardEntry(
          name: name,
          xp: xp,
          place: entries.length + 1,
        ));
      }
      return entries;
    } catch (_) {
      return null;
    }
  }
}
