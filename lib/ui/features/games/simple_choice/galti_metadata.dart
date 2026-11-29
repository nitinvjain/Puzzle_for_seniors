import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'galti_generator.dart';

/// Not const: the title is read off the locale, and the questions are built
/// rather than listed. See dohe_metadata.dart for the const note.
final galtiMetadata = GameMetadata(
  id: 'galti',
  category: 'BOARD',
  icon: Icons.rule_rounded,
  color: DesignSystem.gameRose,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'galti',
      title: s.galtiTitle,
      subtitle: s.galtiSubtitle,
      generate: buildGalti,
      // Three lines of sum in the prompt, so it takes the smaller size for
      // the same reason the dohe do.
      compactPrompt: true,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).galtiTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).galtiSubtitle;
