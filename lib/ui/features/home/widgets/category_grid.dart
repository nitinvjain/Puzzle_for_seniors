import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/senior_strings.dart';
import '../../../../utils/design_system.dart';
import '../../../../widgets/tangible.dart';
import 'category_games_screen.dart';
import 'game_grid.dart';
import 'game_logos.dart';

/// One tile per category, two to a row, each a door rather than a game.
///
/// The home screen used to end in a flat list of three hundred games with a
/// search box and a row of filter chips over it. For a catalogue that is the
/// right shape and for him it is the wrong one: a list that long is not a
/// choice, and a filter chip is a control you have to understand before it
/// does anything. Five doors is a choice. Behind each is the same two-column
/// grid of marks and names he already knows from the board.
///
/// Maths has no door because its games are listed in full on the home screen
/// itself, and board games have none because they are the board.
///
/// The marks are deliberately a set -- one near-black field, five different
/// coloured drawings -- so that a door does not look like a game.
class CategoryGrid extends ConsumerWidget {
  const CategoryGrid({super.key});

  /// Registry order, minus the two that are shown in full on the home screen.
  static const List<String> categories = <String>[
    'MEMORY',
    'ATTENTION',
    'WORD',
    'LOGIC',
    'SPATIAL',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hidden = hiddenGameIdsFor(ref);
    final live = categories
        .where((c) => gamesInCategory(c, hidden).isNotEmpty)
        .toList();
    if (live.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DesignSystem.spaceLG,
        DesignSystem.spaceMD,
        DesignSystem.spaceLG,
        DesignSystem.spaceLG,
      ),
      child: LayoutBuilder(
        builder: (context, box) {
          final tileWidth = (box.maxWidth - DesignSystem.spaceMD) / 2;
          final rows = <Widget>[];
          for (var i = 0; i < live.length; i += 2) {
            rows.add(Padding(
              padding: const EdgeInsets.only(bottom: DesignSystem.spaceMD),
              // Same reason as the game grid: a Row that stretches needs
              // something to bound its height, or it asks its children to be
              // infinitely tall and the screen goes white in release.
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child:
                          _CategoryTile(category: live[i], width: tileWidth),
                    ),
                    const SizedBox(width: DesignSystem.spaceMD),
                    Expanded(
                      child: i + 1 < live.length
                          ? _CategoryTile(
                              category: live[i + 1], width: tileWidth)
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ));
          }
          return Column(children: rows);
        },
      ),
    );
  }
}

class _CategoryTile extends ConsumerWidget {
  const _CategoryTile({required this.category, required this.width});

  final String category;
  final double width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = SeniorStrings.of(context);
    final name = s.categoryName(category);
    final games = gamesInCategory(category, hiddenGameIdsFor(ref));
    final markSide = (width * 0.44).clamp(60.0, 140.0);

    return TangibleContainer(
      borderWidth: 2.0,
      borderColor: theme.colorScheme.outline,
      padding: const EdgeInsets.fromLTRB(
        DesignSystem.spaceSM,
        DesignSystem.spaceMD,
        DesignSystem.spaceSM,
        DesignSystem.spaceMD,
      ),
      semanticsLabel: name,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (context) => CategoryGamesScreen(category: category),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          hasGameLogo(category)
              ? GameLogo(gameId: category, size: markSide)
              : SizedBox(width: markSide, height: markSide),
          const SizedBox(height: DesignSystem.spaceSM),
          Text(
            name,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Geist',
              fontFamilyFallback: DesignSystem.devanagariFallback,
              fontSize: DesignSystem.fontSizeMD,
              fontWeight: FontWeight.w800,
              height: 1.15,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          // How many games are behind the door. Not a score and not progress
          // -- just so that opening one is not a surprise.
          Text(
            s.gamesCount(games.length),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Geist',
              fontFamilyFallback: DesignSystem.devanagariFallback,
              fontSize: DesignSystem.fontSizeSM,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
            ),
          ),
        ],
      ),
    );
  }
}
