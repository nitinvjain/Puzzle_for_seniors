import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/senior_strings.dart';
import '../../../../data/game_metadata.dart';
import '../../../../data/life_story_builder.dart';
import '../../../../providers/life_story_provider.dart';
import '../../../../utils/design_system.dart';
import '../../../../widgets/tangible.dart';
import '../../../core/juice/game_scaffold.dart';
import '../../home/widgets/game_logos.dart';
import '../../life_story/life_story_editor_screen.dart';
import 'choice_game_screen.dart';

/// आपकी कहानी -- the one game whose questions are about the player.
///
/// The facts are filled in by the family, once, in [LifeStoryEditorScreen].
/// The player is then asked about his own village, his own wife, the subject
/// he taught for forty years: remote memory, which is the part vascular
/// dementia leaves standing. He gets most of them right, which is the point.
final GameMetadata aapkiKahaniMetadata = GameMetadata(
  id: 'aapki_kahani',
  category: 'BOARD',
  icon: Icons.favorite_rounded,
  logoBuilder: (context, size) => GameLogo(gameId: 'aapki_kahani', size: size),
  color: DesignSystem.gameRose,
  titleGetter: (context) => SeniorStrings.of(context).aapkiKahaniTitle,
  subtitleGetter: (context) => SeniorStrings.of(context).aapkiKahaniSubtitle,
  builder: (context) => const AapkiKahaniScreen(),
);

/// Decides between the game and the invitation to fill it in.
///
/// The gate is not a nicety. [ChoiceGameScreen] indexes its round directly,
/// so handing it an empty one throws on the first frame: with no facts there
/// is no game to show, and this is what stands in its place.
class AapkiKahaniScreen extends ConsumerWidget {
  const AapkiKahaniScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = SeniorStrings.of(context);
    final facts = ref.watch(lifeStoryProvider);

    return FutureBuilder<void>(
      future: LifeStoryNotifier.ready,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return GameScaffold(
            title: s.aapkiKahaniTitle,
            subtitle: s.aapkiKahaniSubtitle,
            body: const SizedBox.shrink(),
          );
        }

        if (LifeStoryBuilder.playableCount(facts) <
            LifeStoryBuilder.minimumFacts) {
          return const _EmptyState();
        }

        return ChoiceGameScreen(
          gameId: 'aapki_kahani',
          title: s.aapkiKahaniTitle,
          subtitle: s.aapkiKahaniSubtitle,
          generate: (random, count) =>
              LifeStoryBuilder.round(facts, random, count),
        );
      },
    );
  }
}

/// What the player sees on a phone where nobody has filled anything in.
///
/// Worded for him rather than for whoever forgot: it says somebody will fill
/// it in, not that somebody has failed to. The button into the editor is
/// here as well, because this is where a family member who opened the game
/// to see what it does will be standing when they find out.
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final s = SeniorStrings.of(context);

    return GameScaffold(
      title: s.aapkiKahaniTitle,
      subtitle: s.aapkiKahaniSubtitle,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(DesignSystem.spaceLG),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.favorite_rounded,
                  size: 72,
                  color: DesignSystem.gameRose.withValues(alpha: 0.45),
                ),
                const SizedBox(height: DesignSystem.spaceLG),
                Text(
                  s.lifeEmptyTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: DesignSystem.fontSizeLG,
                    fontWeight: FontWeight.w900,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: DesignSystem.spaceSM),
                Text(
                  s.lifeEmptyBody,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: DesignSystem.fontSizeSM,
                    fontWeight: FontWeight.w600,
                    color: scheme.onSurface.withValues(alpha: 0.75),
                  ),
                ),
                const SizedBox(height: DesignSystem.spaceLG),
                TangibleButton(
                  color: DesignSystem.gameRose.withValues(alpha: 0.18),
                  radius: DesignSystem.radiusMD,
                  borderWidth: 2.5,
                  borderColor: DesignSystem.gameRose,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const LifeStoryEditorScreen(),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: DesignSystem.spaceLG,
                      vertical: DesignSystem.spaceMD,
                    ),
                    child: Text(
                      s.lifeAddFromList,
                      style: TextStyle(
                        fontSize: DesignSystem.fontSizeMD,
                        fontWeight: FontWeight.w900,
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
