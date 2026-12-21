import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'generated_questions.dart';

final whichCameFirstMetadata = GameMetadata(
  id: 'which_came_first',
  category: 'BOARD',
  icon: Icons.history_rounded,
  color: DesignSystem.gameTeal,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'which_came_first',
      title: s.whichCameFirstTitle,
      subtitle: s.whichCameFirstSubtitle,
      generate: buildWhichCameFirst,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) =>
    SeniorStrings.of(context).whichCameFirstTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).whichCameFirstSubtitle;
