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

/// Games two to a row, each with a mark of its own.
///
/// Three places use this: the board of his own games at the top of the home
/// screen, the thirty-five surviving maths games under it, and the screen a
/// category tile opens. One grid for all three, so a game looks the same
/// wherever he meets it.
///
/// Two columns rather than the one-per-row list the old catalogue used,
/// because a row of nineteen full-width cards is a scroll and a grid of
/// nineteen marks is a board. Two is also as many as a long Devanagari name
/// will take: at the largest text size "कहावत पूरी कीजिए" needs three lines
/// in a tile this wide, and three columns would need four.
///
/// The tile is a drawing above a name, both centred, and the whole card is
/// the tap target. The one thing on it that is not the game is the question
/// mark in the corner, which opens how to play; it is small on purpose and a
/// wrong tap costs one Back.

/// Games the senior build hides: the ones [SeniorMode] names, plus whatever
/// he has hidden himself.
///
/// The twenty-eight maths games in SeniorMode.hiddenGameIds are his own list,
/// gone through by hand.
Set<String> hiddenGameIdsFor(WidgetRef ref) => <String>{
      ...SeniorMode.hiddenGameIds,
      ...ref.watch(
          userDataNotifierProvider.select((d) => d.hiddenGameIds ?? const [])),
    };

/// Every visible game in [category], in registry order.
List<GameMetadata> gamesInCategory(String category, Set<String> hidden) =>
    allGamesMetadata
        .where((g) => g.category == category && !hidden.contains(g.id))
        .toList();

class GameGrid extends StatelessWidget {
  const GameGrid({super.key, required this.games});

  final List<GameMetadata> games;

  @override
  Widget build(BuildContext context) {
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
                        child: _GameTile(game: games[i], width: tileWidth)),
                    const SizedBox(width: DesignSystem.spaceMD),
                    Expanded(
                      child: i + 1 < games.length
                          ? _GameTile(game: games[i + 1], width: tileWidth)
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

class _GameTile extends ConsumerWidget {
  const _GameTile({required this.game, required this.width});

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

    final titleSize = _fittedTitleSize(context, title);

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
              category: game.category,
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
                  fontFamilyFallback: DesignSystem.devanagariFallback,
                  fontSize: titleSize,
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

  /// A type size at which the longest word in [title] still fits the tile.
  ///
  /// Flutter wraps between words and never inside one, so a title like
  /// "Common Denominator" or "Pythagoras" is a single unbreakable run: at the
  /// largest text size it is wider than a half-width tile and the end of it
  /// is simply cut off. Ellipsis would be worse -- "Percentage Shop..." is
  /// not the name of anything -- and he cannot be asked to choose a game
  /// whose name he cannot read.
  ///
  /// So the few tiles that need it set their own type smaller. The first
  /// version of this estimated the width as characters x 0.58 x size, and the
  /// estimate was wrong: "Common Denominator" still overflowed, because a
  /// made-up ratio for a font I cannot measure in the sandbox is a guess
  /// dressed as arithmetic. This measures the real thing instead -- one
  /// TextPainter over the longest word, in the actual font, at the viewer's
  /// actual text scale -- and shrinks by exactly the ratio needed.
  ///
  /// The floor keeps a very long name legible rather than letting it vanish;
  /// anything that already fits is untouched, so the board and all the
  /// Devanagari names are exactly as they were.
  double _fittedTitleSize(BuildContext context, String title) {
    const base = DesignSystem.fontSizeMD;

    var longest = '';
    for (final word in title.split(RegExp(r'\s+'))) {
      if (word.length > longest.length) longest = word;
    }
    if (longest.isEmpty) return base;

    final available = width - DesignSystem.spaceSM * 2 - 4;
    if (available <= 0) return base;

    final painter = TextPainter(
      text: TextSpan(
        text: longest,
        style: const TextStyle(
          fontFamily: 'Geist',
          fontFamilyFallback: DesignSystem.devanagariFallback,
          fontSize: base,
          fontWeight: FontWeight.w800,
          height: 1.15,
        ),
      ),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final needed = painter.width;
    painter.dispose();

    if (needed <= available) return base;
    return (base * available / needed).clamp(base * 0.62, base);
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
