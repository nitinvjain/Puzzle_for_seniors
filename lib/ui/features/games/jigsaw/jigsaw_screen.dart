import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/senior_strings.dart';
import '../../../../utils/design_system.dart';
import '../../../../widgets/tangible.dart';
import '../quiz_ladder/quiz_figures.dart';
import 'jigsaw_data.dart';

/// तस्वीर जोड़िए -- six pieces of one of the drawings, put back.
///
/// The only game in this fork with no words in it at all. Everything else
/// asks him to read something, and reading in any language costs working
/// memory before the question has even started. This asks him to look.
///
/// Tap one piece, tap another, they swap. Not drag: a drag has to be started,
/// held and landed, and a hand that shakes loses it halfway. Two taps cannot
/// be dropped, and either tap can be taken back.
///
/// The finished picture stays on screen above the board the whole time. That
/// turns it from a recall task into a copying task, which is the right task:
/// holding a target picture in mind while rearranging pieces is exactly the
/// working memory this disease takes first, and a game that needs it is a
/// game he would lose for reasons that have nothing to do with the puzzle.
///
/// There is no timer, no move count and no way to be wrong. A piece in the
/// wrong place is just a piece not yet in the right one.
class JigsawScreen extends ConsumerStatefulWidget {
  const JigsawScreen({super.key});

  @override
  ConsumerState<JigsawScreen> createState() => _JigsawScreenState();
}

const int _cols = 3;
const int _rows = 2;
const int _pieces = _cols * _rows;

class _JigsawScreenState extends ConsumerState<JigsawScreen> {
  final Random _random = Random();

  late String _figureId;

  /// Which piece is sitting in each slot. `_slots[3] == 0` means the
  /// top-left piece of the picture is currently in slot 3.
  late List<int> _slots;

  int? _lifted;
  int _done = 0;
  bool _solved = false;

  /// Figures already used, so a sitting does not repeat one until it has
  /// been through all 161.
  final List<String> _bag = <String>[];

  @override
  void initState() {
    super.initState();
    _deal();
  }

  void _deal() {
    if (_bag.isEmpty) {
      _bag.addAll(jigsawFigureIds);
      _bag.shuffle(_random);
    }
    _figureId = _bag.removeLast();
    _slots = _scramble();
    _lifted = null;
    _solved = false;
  }

  /// A shuffle with no piece already at home.
  ///
  /// A plain shuffle leaves a piece or two in place about two rounds in three,
  /// and starting a puzzle that is already a third finished makes the finish
  /// mean less. Six pieces is small enough to simply redraw until the
  /// permutation is a derangement; the expected number of tries is under
  /// three.
  List<int> _scramble() {
    final order = List<int>.generate(_pieces, (i) => i);
    for (var attempt = 0; attempt < 50; attempt++) {
      order.shuffle(_random);
      var fixed = false;
      for (var i = 0; i < _pieces; i++) {
        if (order[i] == i) fixed = true;
      }
      if (!fixed) return order;
    }
    // Belt and braces: rotate, which never leaves anything at home.
    return List<int>.generate(_pieces, (i) => (i + 1) % _pieces);
  }

  void _tap(int slot) {
    if (_solved) return;
    setState(() {
      final lifted = _lifted;
      if (lifted == null) {
        _lifted = slot;
        return;
      }
      if (lifted == slot) {
        _lifted = null;
        return;
      }
      final held = _slots[lifted];
      _slots[lifted] = _slots[slot];
      _slots[slot] = held;
      _lifted = null;
      for (var i = 0; i < _pieces; i++) {
        if (_slots[i] != i) return;
      }
      _solved = true;
      _done++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = SeniorStrings.of(context);
    final screen = MediaQuery.sizeOf(context);

    // The board takes the width it can get, but never so much height that
    // the finished picture and the button fall off the bottom.
    final board = min(
      screen.width - DesignSystem.spaceLG * 2,
      screen.height * 0.42,
    ).clamp(220.0, 460.0);
    final pieceW = board / _cols;
    final pieceH = board / _rows;
    final crop = jigsawFigures[_figureId];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        toolbarHeight: 80,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded,
              size: 32, color: theme.colorScheme.onSurface),
          tooltip: s.back,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          s.jigsawTitle,
          style: theme.textTheme.displaySmall?.copyWith(letterSpacing: 1.5),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            DesignSystem.spaceLG,
            0,
            DesignSystem.spaceLG,
            DesignSystem.spaceLG,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _reference(context, crop),
              const SizedBox(height: DesignSystem.spaceMD),
              Center(
                child: TangibleContainer(
                  borderWidth: 2.0,
                  borderColor: theme.colorScheme.outline,
                  padding: const EdgeInsets.all(6),
                  child: SizedBox(
                    width: board,
                    height: board,
                    child: Column(
                      children: [
                        for (var r = 0; r < _rows; r++)
                          Row(
                            children: [
                              for (var c = 0; c < _cols; c++)
                                _slot(r * _cols + c, pieceW, pieceH, crop),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: DesignSystem.spaceMD),
              if (_solved)
                TangibleButton(
                  color: DesignSystem.gameGreen,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  semanticsLabel: s.nextPicture,
                  onTap: () => setState(_deal),
                  child: Text(
                    s.nextPicture,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Geist',
                      fontSize: DesignSystem.fontSizeLG,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                )
              else
                Text(
                  s.jigsawHint,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Geist',
                    fontSize: DesignSystem.fontSizeMD,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                  ),
                ),
              const SizedBox(height: DesignSystem.spaceSM),
              Text(
                s.picturesDone(_done),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Geist',
                  fontSize: DesignSystem.fontSizeSM,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The finished picture, small, with the word for what it is.
  Widget _reference(BuildContext context, List<double>? crop) {
    final theme = Theme.of(context);
    final s = SeniorStrings.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TangibleContainer(
          borderWidth: 2.0,
          borderColor: theme.colorScheme.outline,
          padding: const EdgeInsets.all(5),
          child: QuizFigureArt(_figureId, width: 72, height: 72, crop: crop),
        ),
        const SizedBox(width: DesignSystem.spaceMD),
        Flexible(
          child: Text(
            _solved ? s.jigsawDone : s.jigsawMakeThis,
            style: TextStyle(
              fontFamily: 'Geist',
              fontSize: DesignSystem.fontSizeLG,
              fontWeight: FontWeight.w800,
              color: _solved
                  ? DesignSystem.gameGreen
                  : theme.colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }

  Widget _slot(int slot, double w, double h, List<double>? crop) {
    final piece = _slots[slot];
    final lifted = _lifted == slot;
    return GestureDetector(
      onTap: () => _tap(slot),
      child: Semantics(
        button: true,
        child: Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            border: Border.all(
              color: lifted
                  ? DesignSystem.gameAmber
                  : Colors.black.withValues(alpha: _solved ? 0.0 : 0.12),
              width: lifted ? 4 : 1,
            ),
          ),
          child: ClipRect(
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                Positioned(
                  // The whole picture, pushed so that this piece's share of
                  // it lands in the window.
                  left: -(piece % _cols) * w,
                  top: -(piece ~/ _cols) * h,
                  width: w * _cols,
                  height: h * _rows,
                  child: QuizFigureArt(
                    _figureId,
                    width: w * _cols,
                    height: h * _rows,
                    crop: crop,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
