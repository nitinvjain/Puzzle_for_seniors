import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'song_title_data.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final songTitleMetadata = GameMetadata(
  id: 'song_title',
  category: 'BOARD',
  icon: Icons.music_note_rounded,
  color: DesignSystem.gameRose,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'song_title',
      title: s.songTitle,
      subtitle: s.songSubtitle,
      pool: songTitleQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).songTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).songSubtitle;
