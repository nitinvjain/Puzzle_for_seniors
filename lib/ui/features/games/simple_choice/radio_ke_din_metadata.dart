import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'radio_ke_din_data.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final radioKeDinMetadata = GameMetadata(
  id: 'radio_ke_din',
  category: 'BOARD',
  icon: Icons.graphic_eq_rounded,
  color: DesignSystem.gameOrange,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'radio_ke_din',
      title: s.radioKeDinTitle,
      subtitle: s.radioKeDinSubtitle,
      pool: radioKeDinQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).radioKeDinTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).radioKeDinSubtitle;
