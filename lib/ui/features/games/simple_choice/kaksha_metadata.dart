import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';

import 'choice_game_screen.dart';
import 'kaksha_data.dart';

final kakshaMetadata = GameMetadata(
  id: 'kaksha',
  category: 'BOARD',
  icon: Icons.school_rounded,
  color: DesignSystem.gameIndigo,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'kaksha',
      title: s.kakshaTitle,
      subtitle: s.kakshaSubtitle,
      pool: kakshaQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).kakshaTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).kakshaSubtitle;
