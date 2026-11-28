import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';
import 'choice_game_screen.dart';
import 'dohe_data.dart';

/// Not `const ChoiceGameScreen(...)`, unlike the other four games next door.
///
/// The title comes from [SeniorStrings.of], which reads the locale off the
/// context, and a const constructor cannot take a value computed at runtime.
/// This is the exact mistake that broke the build at player_greeting.dart:182
/// -- a const Text handed a getter -- so it is spelled out here rather than
/// left for the compiler to find.
final doheMetadata = GameMetadata(
  id: 'dohe',
  category: 'BOARD',
  icon: Icons.menu_book_rounded,
  color: DesignSystem.gameAmber,
  builder: (context) {
    final s = SeniorStrings.of(context);
    return ChoiceGameScreen(
      gameId: 'dohe',
      title: s.doheTitle,
      subtitle: s.doheSubtitle,
      pool: doheQuestions,
      compactPrompt: true,
    );
  },
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).doheTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).doheSubtitle;
