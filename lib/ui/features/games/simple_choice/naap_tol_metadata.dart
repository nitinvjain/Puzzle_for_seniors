import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'naap_tol_data.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final naapTolMetadata = GameMetadata(
  id: 'naap_tol',
  category: 'BOARD',
  icon: Icons.straighten_rounded,
  color: DesignSystem.gameAmber,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'naap_tol',
      title: s.naapTolTitle,
      subtitle: s.naapTolSubtitle,
      pool: naapTolQuestions,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).naapTolTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).naapTolSubtitle;
