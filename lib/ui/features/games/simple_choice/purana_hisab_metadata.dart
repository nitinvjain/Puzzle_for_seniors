import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'purana_hisab.dart';

/// Not const: the title is read off the locale. See dohe_metadata.dart.
final puranaHisabMetadata = GameMetadata(
  id: 'purana_hisab',
  category: 'BOARD',
  icon: Icons.payments_rounded,
  color: DesignSystem.gameGreen,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'purana_hisab',
      title: s.hisabTitle,
      subtitle: s.hisabSubtitle,
      generate: buildPuranaHisab,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).hisabTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).hisabSubtitle;
