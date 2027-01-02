import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'kitne_ka_tha_data.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final kitneKaThaMetadata = GameMetadata(
  id: 'kitne_ka_tha',
  category: 'BOARD',
  icon: Icons.sell_rounded,
  color: DesignSystem.gameGreen,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'kitne_ka_tha',
      title: s.kitneKaThaTitle,
      subtitle: s.kitneKaThaSubtitle,
      pool: kitneKaThaQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).kitneKaThaTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).kitneKaThaSubtitle;
