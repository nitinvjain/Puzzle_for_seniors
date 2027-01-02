import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'chitthi_patri_data.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final chitthiPatriMetadata = GameMetadata(
  id: 'chitthi_patri',
  category: 'BOARD',
  icon: Icons.mail_rounded,
  color: DesignSystem.gameBlue,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'chitthi_patri',
      title: s.chitthiPatriTitle,
      subtitle: s.chitthiPatriSubtitle,
      pool: chitthiPatriQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).chitthiPatriTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).chitthiPatriSubtitle;
