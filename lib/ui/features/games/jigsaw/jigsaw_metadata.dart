import 'package:flutter/material.dart';
import 'package:puzzle/config/senior_strings.dart';
import 'package:puzzle/data/game_metadata.dart';
import 'package:puzzle/utils/design_system.dart';

import 'jigsaw_screen.dart';

final jigsawMetadata = GameMetadata(
  id: 'jigsaw',
  category: 'BOARD',
  icon: Icons.extension_rounded,
  color: DesignSystem.gameTeal,
  builder: (context) => const JigsawScreen(),
  titleGetter: _title,
  subtitleGetter: _subtitle,
  popularity: Popularity.high,
);

String _title(BuildContext context) => SeniorStrings.of(context).jigsawTitle;

String _subtitle(BuildContext context) =>
    SeniorStrings.of(context).jigsawSubtitle;
