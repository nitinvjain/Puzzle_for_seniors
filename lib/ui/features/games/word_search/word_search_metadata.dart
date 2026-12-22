import 'package:flutter/material.dart';
import 'package:puzzle/l10n/app_localizations.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'word_search_screen.dart';

// On the board rather than behind the WORD door, at NJ's request.
//
// It moves rather than appearing in both places: the same game under two
// tiles on one screen is the thing the board was built to stop. WORD keeps
// fifty others.
//
// Its name needs nothing from senior_strings -- upstream localised this one
// properly, so the tile already reads शब्द खोज.
final wordSearchMetadata = GameMetadata(
  id: 'word_search',
  category: 'BOARD',
  icon: Icons.search_rounded,
  color: DesignSystem.gameOrange,
  builder: (context) => WordSearchScreen(),
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => AppLocalizations.of(context)!.wordSearchTitle;
String _subtitle(BuildContext context) => AppLocalizations.of(context)!.wordSearchSubtitle;
