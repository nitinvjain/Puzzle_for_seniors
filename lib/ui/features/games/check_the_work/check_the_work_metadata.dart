import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'check_the_work_screen.dart';

/// Titles come from SeniorStrings rather than AppLocalizations.
///
/// Every other game reads its name out of the generated localisations, which
/// would mean new keys in the .arb files and a gen-l10n run to pick them up.
/// That runs at build time and cannot be run from here, so a missing getter
/// would be a build that does not compile rather than a missing translation.
/// titleGetter is only a function, so a hand-written bilingual string serves
/// the same purpose with none of that risk.
final checkTheWorkMetadata = GameMetadata(
  id: 'check_the_work',
  // BOARD, like every other game this fork added -- including KBC India,
  // which is no more a board game than this one. In this build the category
  // means "the games he plays" rather than anything about boards, and it is
  // what puts a game on the board at the top of the home screen instead of
  // at position 250 of 323. It used to put it into the daily rotation too --
  // TodaysGames picked one BOARD game a day -- but every board game is now
  // on the board above that row, so the rotation draws from the rest of the
  // catalogue and this is always one tap from the home screen instead.
  category: 'BOARD',
  icon: Icons.edit_note_rounded,
  color: DesignSystem.gameRed,
  builder: (context) => const CheckTheWorkScreen(),
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).checkWorkTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).checkWorkSubtitle;
