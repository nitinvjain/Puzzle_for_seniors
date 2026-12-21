import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/senior_mode.dart';
import '../../../../config/senior_strings.dart';
import '../../../../data/game_metadata.dart';
import '../../../../data/game_registry.dart';
import '../../../../providers/user_providers.dart';
import '../../../../utils/design_system.dart';
import 'game_tile.dart';

/// Four games chosen for the day.
///
/// There are 323 games in this build. That is a good library and a bad menu:
/// a list that long is not a choice, it is a scroll, and deciding what to
/// play from it is planning -- the faculty vascular dementia takes early.
///
/// This used to carry the date and to lead with a board game. It carries
/// neither now. The date moved up to sit with the greeting, and all nineteen
/// board games are on the board above this, so a board game picked here would
/// be the same tile twice on one screen. What is left is the job this still
/// does well: four doors into the three hundred upstream puzzles he would
/// never go looking for, chosen for him so that choosing is not work.
///
/// The four are fixed for the whole day and change at midnight. Fixed
/// matters: if they shuffled on every visit, coming back to the one he was
/// enjoying would mean hunting for it.
class TodaysGames extends ConsumerStatefulWidget {
  const TodaysGames({super.key});

  @override
  ConsumerState<TodaysGames> createState() => _TodaysGamesState();
}

class _TodaysGamesState extends ConsumerState<TodaysGames> {
  Timer? _rollover;
  late DateTime _today = _dateOnly(DateTime.now());

  @override
  void initState() {
    super.initState();
    _scheduleRollover();
  }

  @override
  void dispose() {
    _rollover?.cancel();
    super.dispose();
  }

  /// Turn the page at midnight.
  ///
  /// The tablet sits on charge and is rarely closed, so without this the
  /// date would read Tuesday until something else happened to rebuild it --
  /// which is worse than showing no date at all.
  void _scheduleRollover() {
    _rollover?.cancel();
    final now = DateTime.now();
    final midnight = DateTime(now.year, now.month, now.day + 1);
    _rollover = Timer(midnight.difference(now) + const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() => _today = _dateOnly(DateTime.now()));
      _scheduleRollover();
    });
  }

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final s = SeniorStrings.of(context);
    final hidden = <String>{
      ...SeniorMode.hiddenGameIds,
      ...ref.watch(
          userDataNotifierProvider.select((d) => d.hiddenGameIds ?? const [])),
    };
    final games = pickForDay(_today, hidden);

    return Padding(
      padding: const EdgeInsets.fromLTRB(DesignSystem.spaceLG,
          DesignSystem.spaceSM, DesignSystem.spaceLG, DesignSystem.spaceMD),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (games.isNotEmpty) ...[
            Text(
              s.todaysGames,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: DesignSystem.fontSizeSM,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.6,
                color: scheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: DesignSystem.spaceMD),
            LayoutBuilder(builder: (context, box) {
              // Two across on a tablet, one on a phone -- the same shapes the
              // catalogue below uses, so these read as the same kind of thing
              // and not as a different sort of button.
              final columns = box.maxWidth > 600 ? 2 : 1;
              final rows = <Widget>[];
              for (var i = 0; i < games.length; i += columns) {
                final slice = games.skip(i).take(columns).toList();
                rows.add(Padding(
                  padding:
                      const EdgeInsets.only(bottom: DesignSystem.spaceMD),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var j = 0; j < columns; j++) ...[
                        if (j > 0) const SizedBox(width: DesignSystem.spaceMD),
                        Expanded(
                          child: j < slice.length
                              ? GameTileWrapper(
                                  key: ValueKey('today-${slice[j].id}'),
                                  game: slice[j],
                                  selectedCategory: 'All',
                                  searchQuery: '',
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ],
                  ),
                ));
              }
              return Column(children: rows);
            }),
          ],
        ],
      ),
    );
  }

  // --- the date, in words -------------------------------------------------

  // The day and month names moved to SeniorStrings, which carries both
  // languages. They were written out by hand rather than taken from intl's
  // DateFormat for the same reason as before: DateFormat throws if its
  // locale data has not been initialised, which would be a crash on the home
  // screen -- and now that the home screen is in Hindi, exactly the locale
  // whose data is least likely to be loaded.

  // --- choosing the four --------------------------------------------------

  /// Four games, each from a different category, and never a board game.
  ///
  /// It used to lead with a board game because those are the ones he plays.
  /// They are all on the board above this now, so leading with one would
  /// print the same tile twice on one screen. These four rotate through the
  /// other categories instead, which is the whole point of keeping the row:
  /// it brings him something he would not have gone looking for.
  static const List<String> _otherCategories = [
    'MATH', 'MEMORY', 'ATTENTION', 'WORD', 'LOGIC', 'SPATIAL',
  ];

  static List<GameMetadata> pickForDay(DateTime day, Set<String> hidden) {
    final n = _dayNumber(day);
    final picked = <GameMetadata>[];
    final taken = <String>{};

    void take(String category, int salt) {
      final game = _fromCategory(category, n, salt, hidden, taken);
      if (game == null) return;
      picked.add(game);
      taken.add(game.id);
    }

    for (var i = 0; i < 4; i++) {
      take(_otherCategories[(n + i) % _otherCategories.length], i + 1);
    }
    return picked;
  }

  static int _dayNumber(DateTime d) =>
      DateTime(d.year, d.month, d.day).difference(DateTime(2000, 1, 1)).inDays;

  /// Rotate through a category rather than picking at random.
  ///
  /// Random would repeat a game within the week often enough to notice. This
  /// works all the way through a category before anything comes round again,
  /// and reshuffles for the next pass so the passes are not identical.
  static GameMetadata? _fromCategory(
      String category, int day, int salt, Set<String> hidden, Set<String> taken) {
    final games = allGamesMetadata
        .where((g) =>
            g.category == category &&
            !hidden.contains(g.id) &&
            !taken.contains(g.id))
        .toList()
      ..sort((a, b) => a.id.compareTo(b.id));
    if (games.isEmpty) return null;
    final count = games.length;
    final pass = day ~/ count;
    final order = [...games]
      ..shuffle(Random(_stableHash(category) ^ (pass * 7919) ^ salt));
    return order[day % count];
  }

  /// A hash that will not change under me.
  ///
  /// String.hashCode is deterministic within a run but carries no promise
  /// across Dart versions, and a changed hash would silently reshuffle every
  /// category on some future upgrade.
  static int _stableHash(String s) {
    var h = 2166136261;
    for (final unit in s.codeUnits) {
      h = (h ^ unit) * 16777619;
      h &= 0x3FFFFFFF;
    }
    return h;
  }
}
