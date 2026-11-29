import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'kahavat_data.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final kahavatMetadata = GameMetadata(
  id: 'kahavat',
  category: 'BOARD',
  icon: Icons.format_quote_rounded,
  color: DesignSystem.gameAmber,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'kahavat',
      title: s.kahavatTitle,
      subtitle: s.kahavatSubtitle,
      pool: kahavatQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).kahavatTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).kahavatSubtitle;
