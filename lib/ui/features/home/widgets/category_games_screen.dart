import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/senior_strings.dart';
import '../../../../utils/design_system.dart';
import 'game_grid.dart';
import 'game_logos.dart';

/// What a category tile opens: that category's games, two to a row.
///
/// One screen, one way back, and nothing on it but the games. No search, no
/// filters, no sort — this screen exists because the flat catalogue of three
/// hundred was the wrong shape, and putting the catalogue's furniture back on
/// it one piece at a time would undo that.
class CategoryGamesScreen extends ConsumerWidget {
  const CategoryGamesScreen({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = SeniorStrings.of(context);
    final games = gamesInCategory(category, hiddenGameIdsFor(ref));

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        toolbarHeight: 80,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            size: 32,
            color: theme.colorScheme.onSurface,
          ),
          tooltip: s.back,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          s.categoryName(category),
          style: theme.textTheme.displaySmall?.copyWith(letterSpacing: 1.5),
        ),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: DesignSystem.spaceMD),
              child: Center(
                child: hasGameLogo(category)
                    ? GameLogo(gameId: category, size: 84)
                    : const SizedBox.shrink(),
              ),
            ),
          ),
          SliverToBoxAdapter(child: GameGrid(games: games)),
        ],
      ),
    );
  }
}
