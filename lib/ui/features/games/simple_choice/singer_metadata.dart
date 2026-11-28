import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'singer_data.dart';

/// Not const: the title is read off the locale at build time. See the note in
/// dohe_metadata.dart.
final singerMetadata = GameMetadata(
  id: 'singer',
  category: 'BOARD',
  icon: Icons.mic_rounded,
  color: DesignSystem.gameRose,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'singer',
      title: s.singerTitle,
      subtitle: s.singerSubtitle,
      pool: singerQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).singerTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).singerSubtitle;
