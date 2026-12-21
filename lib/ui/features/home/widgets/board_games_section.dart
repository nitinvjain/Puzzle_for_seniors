import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/senior_mode.dart';
import '../../../../data/game_metadata.dart';
import '../../../../data/game_registry.dart';
import '../../../../providers/game_session_provider.dart';
import '../../../../providers/user_providers.dart';
import '../../../../utils/design_system.dart';
import '../../../../utils/l10n_game_helpers.dart';
import '../../../../utils/navigation_utils.dart';
import '../../../../widgets/tangible.dart';
import 'game_guide_screen.dart';
import 'game_logos.dart';

/// The board: his nineteen games, two to a row, each with a mark of its own.
///
/// This sits directly under the greeting and the date, and it is the menu.
/// Everything else in the build -- three hundred upstream puzzles, the search
/// box, the category filters -- is below it and he never has to reach any of
/// it.
///
/// Two columns rather than the one-per-row list the catalogue uses, because a
/// row of nineteen full-width cards is a scroll and a grid of nineteen marks
/// is a board. Two is also as many as a long Devanagari name will take: at
/// the largest text size "कहावत पूरी कीजिए" needs three lines in a tile this
/// wide, and three columns would need four.
///
/// The tile is a drawing above a name, both centred, and the whole card is
/// the tap target. The one thing on it that is not the game is the question
/// mark in the corner, which opens how to play; it is small on purpose and a
/// wrong tap costs one Back.
class BoardGamesSection extends ConsumerWidget {
  const BoardGamesSection({super.key, this.searchQuery = ''});

  /// Typed into the search box above. The board filters with it so that
  /// searching still finds a board game -- they are not in the list below.
  final String searchQuery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hidden = <String>{
      ...SeniorMode.hiddenGameIds,
      ...ref.watch(
          userDataNotifierProvider.select((d) => d.hiddenGameIds ?? const [])),
    };
    final query = searchQuery.toLowerCase();

    final games = allGamesMetadata.where((g) {
      if (g.category != 'BOARD') return false;
      if (hidden.contains(g.id)) return false;
      if (query.isEmpty) return true;
      final title = L10nGameHelpers.getGameTitle(context, g.id).toLowerCase();
      return title.contains(query) || g.id.toLowerCase().contains(query);
    }).toList();

    if (games.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DesignSystem.spaceLG,
        DesignSystem.spaceMD,
        DesignSystem.spaceLG,
        DesignSystem.spaceSM,
      ),
      child: LayoutBuilder(
        builder: (context, box) {
          final tileWidth = (box.maxWidth - DesignSystem.spaceMD) / 2;
          final rows = <Widget>[];
          for (var i = 0; i < games.length; i += 2) {
            rows.add(Padding(
              padding: const EdgeInsets.only(bottom: DesignSystem.spaceMD),
              // IntrinsicHeight is what makes the stretch below legal.
              //
              // A Row with CrossAxisAlignment.stretch lays its children out
              // with a height tight to its own incoming maxHeight. Inside a
              // Column in a sliver that maxHeight is infinity, so every tile
              // was being given an infinitely tall box: in a debug build that
              // is an assertion, and in the release build it is a blank white
              // screen from the date downwards, which is how this shipped.
              //
              // IntrinsicHeight measures the two tiles first and gives the Row
              // a real height to stretch into. It is an expensive widget in
              // general and cheap here: two children, laid out once.
              child: IntrinsicHeight(
                child: Row(
                  // So the two tiles in a row are the same height even when
                  // one name wraps to three lines and the other does not.
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                        child: _BoardTile(game: games[i], width: tileWidth)),
                    const SizedBox(width: DesignSystem.spaceMD),
                    Expanded(
                      child: i + 1 < games.length
                          ? _BoardTile(game: games[i + 1], width: tileWidth)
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

class _BoardTile extends ConsumerWidget {
  const _BoardTile({required this.game, required this.width});

  final GameMetadata game;

  /// How wide this tile will be drawn, so the mark can be sized to it.
  final double width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final title = L10nGameHelpers.getGameTitle(context, game.id);

    // 44% of the tile on a phone, capped so a tablet does not get a logo the
    // size of a coaster, floored so it stays a picture rather than a bullet.
    final markSide = (width * 0.44).clamp(60.0, 140.0);

    return TangibleContainer(
      // A stronger outline than the default. Nineteen cards in a grid have to
      // read as nineteen separate objects; the pale derived grey is fine for
      // a button on its own and disappears here.
      borderWidth: 2.0,
      borderColor: theme.colorScheme.outline,
      padding: const EdgeInsets.fromLTRB(
        DesignSystem.spaceSM,
        DesignSystem.spaceMD,
        DesignSystem.spaceSM,
        DesignSystem.spaceMD,
      ),
      semanticsLabel: title,
      onTap: () {
        ScaffoldMessenger.of(context).clearSnackBars();
        ref.read(gameSessionNotifierProvider.notifier).setSession(
              gameId: game.id,
              category: 'BOARD',
              query: '',
            );
        Navigator.push(
          context,
          CustomPageRoute(page: game.builder(context)),
        );
      },
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _mark(context, markSide),
              const SizedBox(height: DesignSystem.spaceSM),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Geist',
                  fontSize: DesignSystem.fontSizeMD,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
          Positioned(
            top: -DesignSystem.spaceSM,
            right: -DesignSystem.spaceXS,
            child: IconButton(
              icon: Icon(
                Icons.help_outline_rounded,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
              ),
              iconSize: 24,
              visualDensity: VisualDensity.compact,
              tooltip: title,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => GameGuideScreen(
                    gameId: game.id,
                    gameColor: game.color,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// The game's own mark, the drawn one, or the Material glyph as a last
  /// resort -- on a tinted rounded square, so a game without a drawing still
  /// has the same shape on the board as one with.
  Widget _mark(BuildContext context, double side) {
    if (game.logoBuilder != null) return game.logoBuilder!(context, side);
    if (hasGameLogo(game.id)) return GameLogo(gameId: game.id, size: side);
    return Container(
      width: side,
      height: side,
      decoration: BoxDecoration(
        color: game.color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(side * 0.24),
      ),
      child: Icon(game.icon, color: game.color, size: side * 0.52),
    );
  }
}
