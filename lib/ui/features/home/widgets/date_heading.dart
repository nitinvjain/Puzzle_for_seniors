import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../config/senior_strings.dart';
import '../../../../utils/design_system.dart';

/// The day and the date, under the greeting.
///
/// This used to be the top of TodaysGames. It moved out when the board of his
/// own games took the place directly under the greeting: the date belongs
/// with the name and the points, above the games, not attached to four of
/// them further down.
///
/// The day comes first and larger than the date, because knowing what day it
/// is matters more than the number and is the thing that goes first. It is
/// also why it sits at the top at all: an app he opens most days can quietly
/// do the work of a calendar on the wall.
class DateHeading extends StatefulWidget {
  const DateHeading({super.key});

  @override
  State<DateHeading> createState() => _DateHeadingState();
}

class _DateHeadingState extends State<DateHeading> {
  Timer? _rollover;
  late DateTime _today = _dateOnly(DateTime.now());

  @override
  void initState() {
    super.initState();
    _scheduleRollover();
  }

  @override
  void dispose() {
    _rollover?.cancel();
    super.dispose();
  }

  /// Turn the page at midnight.
  ///
  /// The tablet sits on charge and is rarely closed, so without this the date
  /// would read Monday until something else happened to rebuild it -- which
  /// is worse than showing no date at all.
  void _scheduleRollover() {
    _rollover?.cancel();
    final now = DateTime.now();
    final midnight = DateTime(now.year, now.month, now.day + 1);
    _rollover = Timer(midnight.difference(now) + const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() => _today = _dateOnly(DateTime.now()));
      _scheduleRollover();
    });
  }

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final s = SeniorStrings.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DesignSystem.spaceLG,
        DesignSystem.spaceSM,
        DesignSystem.spaceLG,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.dayName(_today),
            textAlign: TextAlign.center,
            style: TextStyle(
              // fontSize2XL, not an invented XXL: the scale runs
              // SM, MD, LG, XL, 2XL, 3XL, Hero.
              fontSize: DesignSystem.fontSize2XL,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.0,
              color: scheme.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            s.dateLine(_today),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: DesignSystem.fontSizeLG,
              fontWeight: FontWeight.w700,
              color: scheme.onSurface.withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }
}
