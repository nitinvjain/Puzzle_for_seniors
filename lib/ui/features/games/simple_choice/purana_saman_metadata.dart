import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'purana_saman_data.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final puranaSamanMetadata = GameMetadata(
  id: 'purana_saman',
  category: 'BOARD',
  icon: Icons.inventory_2_rounded,
  color: DesignSystem.gameAmber,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'purana_saman',
      title: s.puranaSamanTitle,
      subtitle: s.puranaSamanSubtitle,
      pool: puranaSamanQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).puranaSamanTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).puranaSamanSubtitle;
