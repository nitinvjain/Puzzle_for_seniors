import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'formula_data.dart';

final formulaMetadata = GameMetadata(
  id: 'formula',
  category: 'BOARD',
  icon: Icons.functions_rounded,
  color: DesignSystem.gameIndigo,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'formula',
      title: s.formulaTitle,
      subtitle: s.formulaSubtitle,
      pool: formulaQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).formulaTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).formulaSubtitle;
