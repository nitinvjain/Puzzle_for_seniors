import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'hindi_shabd_data.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final hindiShabdMetadata = GameMetadata(
  id: 'hindi_shabd',
  category: 'BOARD',
  icon: Icons.translate_rounded,
  color: DesignSystem.gameBlue,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'hindi_shabd',
      title: s.shabdTitle,
      subtitle: s.shabdSubtitle,
      pool: hindiShabdQuestions,
      // The idiom answers are whole phrases rather than single words, so the
      // prompt takes the smaller size for the same reason the dohe do.
      compactPrompt: true,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).shabdTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).shabdSubtitle;
