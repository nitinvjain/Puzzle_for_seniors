import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';

import 'antakshari_data.dart';
import 'choice_game_screen.dart';

final antakshariMetadata = GameMetadata(
  id: 'antakshari',
  category: 'BOARD',
  icon: Icons.queue_music_rounded,
  color: DesignSystem.gameRose,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'antakshari',
      title: s.antakshariTitle,
      subtitle: s.antakshariSubtitle,
      // The song titles are long and the prompt is a whole line of one, so
      // it is set at fontSizeMD like the dohe rather than at XL.
      compactPrompt: true,
      generate: buildAntakshari,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) =>
    SeniorStrings.of(context).antakshariTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).antakshariSubtitle;
