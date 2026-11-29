import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'pehchan_data.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final pehchanMetadata = GameMetadata(
  id: 'pehchan',
  category: 'BOARD',
  icon: Icons.visibility_rounded,
  color: DesignSystem.gameTeal,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'pehchan',
      title: s.pehchanTitle,
      subtitle: s.pehchanSubtitle,
      pool: pehchanQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).pehchanTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).pehchanSubtitle;
