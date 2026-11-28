import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/rewards.dart';
import '../../../../config/senior_mode.dart';
import '../../../../config/senior_strings.dart';
import '../../../../providers/user_providers.dart';
import '../../../../utils/design_system.dart';
import '../../../../utils/haptic_feedback.dart';
import '../../../../utils/sound_feedback.dart';
import '../../../core/juice/game_scaffold.dart';
import '../../../../widgets/game_completion_dialog.dart';
import '../../../../widgets/tangible.dart';
import 'check_the_work_problem.dart';

/// Mark the pupil's copy: find the line where the working goes wrong.
///
/// This one is for him specifically. He taught mathematics to classes nine
/// to twelve for a working lifetime, and every other game in this app asks
/// him to be the pupil. This one puts him back in the chair he actually sat
/// in. He is not being tested on whether he can still do the sum -- he is
/// being asked to do the thing he did ten thousand times with a red pen,
/// which is to look at somebody else's working and see where it turned.
///
/// That matters beyond sentiment. Vascular dementia keeps overlearned
/// procedure long after it takes new learning, and marking is as overlearned
/// as anything he owns. It also asks for recognition rather than recall: the
/// whole sum is on the screen, so nothing has to be held in his head.
///
/// A wrong tap costs the line, not the game, as everywhere else in this
/// fork. Finding it shows what the mistake actually was, because the half of
/// marking that mattered was never the tick.
class CheckTheWorkScreen extends ConsumerStatefulWidget {
  const CheckTheWorkScreen({super.key});

  @override
  ConsumerState<CheckTheWorkScreen> createState() => _CheckTheWorkScreenState();
}

class _CheckTheWorkScreenState extends ConsumerState<CheckTheWorkScreen> {
  final Random _random = Random();

  late CheckTheWorkProblem _problem;

  /// Lines already tried and found right, so out of the running.
  final Set<int> _cleared = {};

  bool _found = false;
  int _marked = 0;
  int _generation = 0;

  int get _target => SeniorMode.overrideRoundLimits ? SeniorMode.roundTarget : 10;

  @override
  void initState() {
    super.initState();
    _problem = CheckTheWorkProblem.next(_random);
  }

  void _restart() {
    setState(() {
      _generation++;
      _marked = 0;
      _found = false;
      _cleared.clear();
      _problem = CheckTheWorkProblem.next(_random);
    });
  }

  void _nextProblem() {
    setState(() {
      _generation++;
      _found = false;
      _cleared.clear();
      _problem = CheckTheWorkProblem.next(_random);
    });
  }

  void _tap(int line) {
    if (_found || _cleared.contains(line)) return;

    if (line != _problem.wrongLine) {
      // That line is in fact correct, so it goes quiet and stays on the page.
      // Nothing is lost and nothing is said about it: he has simply read one
      // line and moved on, which is what marking is.
      HapticFeedbackUtil.error();
      setState(() => _cleared.add(line));
      return;
    }

    HapticFeedbackUtil.success();
    SoundFeedbackUtil.complete();
    ref
        .read(gameStreakNotifierProvider.notifier)
        .awardStage('check_the_work', xpAmount: Rewards.pointsPerStage);
    setState(() {
      _found = true;
      _marked++;
    });

    final generation = _generation;
    if (_marked >= _target) {
      Future.delayed(const Duration(milliseconds: 1400), () {
        if (!mounted || generation != _generation) return;
        _finish();
      });
    }
  }

  void _finish() {
    ref.read(gameStreakNotifierProvider.notifier).completeGame('check_the_work');
    final s = SeniorStrings.of(context);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => GameCompletionDialog(
        title: s.checkWorkTitle,
        message: s.copiesMarked(_marked),
        onHome: () {
          Navigator.of(context).pop();
          Navigator.of(context).pop();
        },
        onPlayAgain: () {
          Navigator.of(context).pop();
          _restart();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final s = SeniorStrings.of(context);

    return GameScaffold(
      title: s.checkWorkTitle,
      subtitle: s.checkWorkSubtitle,
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh_rounded),
          tooltip: s.startAgain,
          onPressed: _restart,
        ),
      ],
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          DesignSystem.spaceLG,
          DesignSystem.spaceMD,
          DesignSystem.spaceLG,
          DesignSystem.spaceLG + SeniorMode.bottomKeepOut,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!SeniorMode.disableScoring)
              Text(
                s.copiesMarked(_marked),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: DesignSystem.fontSizeSM,
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
            const SizedBox(height: DesignSystem.spaceMD),

            Text(
              s.findTheWrongLine,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: DesignSystem.fontSizeLG,
                fontWeight: FontWeight.w700,
                height: 1.35,
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: DesignSystem.spaceLG),

            // The copy itself: the sum as it was set, then the working.
            TangibleContainer(
              color: _paper,
              borderColor: _rule,
              borderWidth: 2.0,
              radius: DesignSystem.radiusMD,
              child: Padding(
                padding: const EdgeInsets.all(DesignSystem.spaceMD),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      _problem.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: DesignSystem.fontSizeXL,
                        fontWeight: FontWeight.w900,
                        color: _ink,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: DesignSystem.spaceSM,
                      ),
                      child: Divider(color: _rule, thickness: 1.5, height: 1.5),
                    ),
                    for (var i = 0; i < _problem.lines.length; i++)
                      _workingLine(i, scheme),
                  ],
                ),
              ),
            ),

            if (_found) ...[
              const SizedBox(height: DesignSystem.spaceLG),
              TangibleContainer(
                color: DesignSystem.success.withValues(alpha: 0.18),
                borderColor: DesignSystem.successDeep,
                borderWidth: 2.0,
                radius: DesignSystem.radiusMD,
                child: Padding(
                  padding: const EdgeInsets.all(DesignSystem.spaceMD),
                  child: Text(
                    _problem.note,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: DesignSystem.fontSizeMD,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: DesignSystem.spaceMD),
              TangibleButton(
                color: DesignSystem.successDeep,
                radius: DesignSystem.radiusMD,
                onTap: _nextProblem,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: DesignSystem.spaceMD,
                  ),
                  child: Center(
                    child: Text(
                      s.nextCopy,
                      style: const TextStyle(
                        fontSize: DesignSystem.fontSizeMD,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// One line of the pupil's working, tappable.
  Widget _workingLine(int index, ColorScheme scheme) {
    final isWrong = index == _problem.wrongLine;
    final cleared = _cleared.contains(index);

    Color colour = _paper;
    if (_found && isWrong) {
      colour = DesignSystem.error.withValues(alpha: 0.26);
    } else if (cleared) {
      colour = _rule.withValues(alpha: 0.16);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSystem.spaceSM),
      child: TangibleButton(
        color: colour,
        radius: DesignSystem.radiusSM,
        borderWidth: 1.5,
        borderColor: _rule.withValues(alpha: 0.5),
        // Left live deliberately: _tap ignores a line that is already out of
        // the running, and a disabled button is painted in a flat colour
        // that would throw away the marks.
        onTap: () => _tap(index),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: DesignSystem.spaceSM,
            horizontal: DesignSystem.spaceSM,
          ),
          child: Row(
            children: [
              SizedBox(
                width: 34,
                child: Text(
                  '${index + 1}.',
                  style: TextStyle(
                    fontSize: DesignSystem.fontSizeMD,
                    fontWeight: FontWeight.w700,
                    color: _ink.withValues(alpha: cleared ? 0.4 : 0.75),
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  _problem.lines[index],
                  style: TextStyle(
                    fontSize: DesignSystem.fontSizeLG,
                    fontWeight: FontWeight.w800,
                    color: _ink.withValues(alpha: cleared ? 0.4 : 1.0),
                    decoration: _found && isWrong
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    decorationColor: DesignSystem.error,
                    decorationThickness: 2.5,
                  ),
                ),
              ),
              if (_found && isWrong)
                const Icon(Icons.close_rounded,
                    size: 26, color: DesignSystem.error),
              if (cleared)
                Icon(Icons.check_rounded,
                    size: 24, color: _ink.withValues(alpha: 0.35)),
            ],
          ),
        ),
      ),
    );
  }

  /// Paper and ink, rather than the theme's own colours.
  ///
  /// The point of the screen is that it looks like a copy on a desk, and the
  /// senior brief asks for dark on light everywhere regardless.
  static const Color _paper = Color(0xFFFDFBF3);
  static const Color _ink = Color(0xFF17283A);
  static const Color _rule = Color(0xFF8FA6BC);
}
