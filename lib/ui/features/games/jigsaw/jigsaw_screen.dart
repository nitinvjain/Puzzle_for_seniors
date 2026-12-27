import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/senior_strings.dart';
import '../../../../utils/design_system.dart';
import '../../../../widgets/tangible.dart';
import '../quiz_ladder/quiz_figures.dart';
import 'jigsaw_data.dart';

/// तस्वीर जोड़िए -- an empty frame, six loose pieces, put the picture back.
///
/// The first version of this filled all six holes from the start and let him
/// swap any two by tapping them. NJ tried it and said it was not clear how
/// to join the pieces, and he was right: a full grid of a jumbled picture has
/// no loose part in it. Nothing looks like it can be picked up, nothing looks
/// like it is waiting to be filled, and "tap two cells to exchange them" is
/// an operation you have to be told about -- which is exactly the kind of new
/// instruction this disease makes hardest to keep hold of.
///
/// So this is the physical thing instead. The frame starts empty, because an
/// empty hole says put something here without anyone explaining it. The
/// pieces sit in a tray underneath, because a loose piece on a table is a
/// loose piece. Tap a piece, tap a hole. He has done this with his hands.
///
/// A piece only goes into its own hole. That is not a rule being enforced,
/// it is the way a jigsaw has always behaved -- a piece that does not belong
/// simply does not fit, and nobody has ever taken that as being told off.
/// It also means the picture on the frame is true at every moment: what is
/// up there is right, and what is left is in the tray. There is no way to
/// reach a wrong arrangement, nothing to undo, and no state he can get into
/// that he cannot get out of.
///
/// Still no timer, no move count and no score.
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

  /// Pieces still loose, in the order they are laid out in the tray.
  late List<int> _tray;

  /// Which piece is in each hole, or null while the hole is empty.
  late List<int?> _frame;

  /// The piece he is holding.
  int? _held;

  /// A hole that has just refused a piece, so it can say so for a moment.
  int? _refused;
  Timer? _refusedTimer;

  int _done = 0;

  final List<String> _bag = <String>[];

  @override
  void initState() {
    super.initState();
    _deal();
  }

  @override
  void dispose() {
    _refusedTimer?.cancel();
    super.dispose();
  }

  bool get _solved => !_frame.contains(null);

  void _deal() {
    if (_bag.isEmpty) {
      _bag.addAll(jigsawFigureIds);
      _bag.shuffle(_random);
    }
    _figureId = _bag.removeLast();
    _tray = List<int>.generate(_pieces, (i) => i)..shuffle(_random);
    _frame = List<int?>.filled(_pieces, null);
    _held = null;
    _refused = null;
  }

  void _pickUp(int piece) {
    setState(() => _held = _held == piece ? null : piece);
  }

  void _dropInto(int hole) {
    final piece = _held;
    if (piece == null || _frame[hole] != null) return;

    if (piece != hole) {
      // It does not fit. Say so on the hole for a moment and keep the piece
      // in his hand, so the next thing he can do is try another hole rather
      // than start again.
      setState(() => _refused = hole);
      _refusedTimer?.cancel();
      _refusedTimer = Timer(const Duration(milliseconds: 450), () {
        if (mounted) setState(() => _refused = null);
      });
      return;
    }

    setState(() {
      _frame[hole] = piece;
      _tray.remove(piece);
      _held = null;
      _refused = null;
      if (_solved) _done++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = SeniorStrings.of(context);
    final screen = MediaQuery.sizeOf(context);

    // The frame takes less height than it could, because the tray below it
    // has to hold pieces big enough to hit. A frame sized to the width left
    // the loose pieces under 30px across on a small phone, which is a target
    // for a mouse and not for an eighty-four-year-old hand.
    final board = min(
      screen.width - DesignSystem.spaceLG * 2,
      screen.height * 0.30,
    ).clamp(180.0, 380.0);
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
              Center(child: _frameBoard(context, board, crop)),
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
                      fontFamilyFallback: DesignSystem.devanagariFallback,
                      fontSize: DesignSystem.fontSizeLG,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                )
              else ...[
                Text(
                  _held == null ? s.jigsawPickUp : s.jigsawPutDown,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Geist',
                    fontFamilyFallback: DesignSystem.devanagariFallback,
                    fontSize: DesignSystem.fontSizeMD,
                    fontWeight: FontWeight.w700,
                    color: _held == null
                        ? theme.colorScheme.onSurface.withValues(alpha: 0.65)
                        : DesignSystem.gameAmber,
                  ),
                ),
                const SizedBox(height: DesignSystem.spaceSM),
                Center(child: _trayRow(context, board, crop)),
              ],
              const SizedBox(height: DesignSystem.spaceSM),
              Text(
                s.picturesDone(_done),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Geist',
                  fontFamilyFallback: DesignSystem.devanagariFallback,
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

  /// The finished picture, small, beside the word for what to do with it.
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
              fontFamilyFallback: DesignSystem.devanagariFallback,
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

  /// The frame: six holes, filling up as they are filled.
  Widget _frameBoard(BuildContext context, double board, List<double>? crop) {
    final theme = Theme.of(context);
    final w = board / _cols;
    final h = board / _rows;
    return TangibleContainer(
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
                    _hole(context, r * _cols + c, w, h, crop),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _hole(
      BuildContext context, int hole, double w, double h, List<double>? crop) {
    final theme = Theme.of(context);
    final piece = _frame[hole];
    final filled = piece != null;
    final refused = _refused == hole;

    return GestureDetector(
      onTap: filled ? null : () => _dropInto(hole),
      child: Semantics(
        button: !filled,
        child: Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            // An empty hole is flat and grey; a filled one disappears into
            // the picture, so the part he has built reads as one drawing and
            // not as tiles.
            color: filled
                ? null
                : theme.colorScheme.onSurface
                    .withValues(alpha: refused ? 0.16 : 0.07),
            border: Border.all(
              color: refused
                  ? DesignSystem.gameAmber
                  : filled
                      ? Colors.transparent
                      : theme.colorScheme.onSurface.withValues(alpha: 0.18),
              width: refused ? 3 : 1.5,
            ),
          ),
          child: filled ? _art(piece, w, h, crop) : null,
        ),
      ),
    );
  }

  /// The tray: what is still loose, at a size that is easy to hit.
  Widget _trayRow(BuildContext context, double board, List<double>? crop) {
    final theme = Theme.of(context);
    // Three across, the same width as a hole in the frame, so the tray reads
    // as the same six pieces laid out below rather than as a row of chips.
    // Taking from the lower grid and putting into the upper one is the whole
    // instruction, and it does not have to be written down anywhere.
    final w = (board - DesignSystem.spaceSM * 2) / 3;
    final h = w * (_cols / _rows);
    // Held to the frame's width, or the Wrap takes the whole screen and lays
    // the six out four and two, which stops it mirroring the frame above.
    return SizedBox(
      width: board,
      child: Wrap(
      alignment: WrapAlignment.center,
      spacing: DesignSystem.spaceSM,
      runSpacing: DesignSystem.spaceSM,
      children: [
        for (final piece in _tray)
          GestureDetector(
            onTap: () => _pickUp(piece),
            child: Semantics(
              button: true,
              selected: _held == piece,
              child: Container(
                width: w,
                height: h,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(6),
                  // The border changes colour but never width: a piece that
                  // grew a thicker edge when picked up would shift its own
                  // picture by two pixels under his finger, and nothing on
                  // this screen should move except the piece he moved.
                  border: Border.all(
                    color: _held == piece
                        ? DesignSystem.gameAmber
                        : theme.colorScheme.outline,
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black
                          .withValues(alpha: _held == piece ? 0.22 : 0.10),
                      blurRadius: _held == piece ? 10 : 4,
                      offset: Offset(0, _held == piece ? 4 : 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: _art(piece, w - 6, h - 6, crop),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// One sixth of the drawing: the whole picture, pushed so that this piece's
  /// share of it lands in the window.
  Widget _art(int piece, double w, double h, List<double>? crop) {
    return ClipRect(
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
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
    );
  }
}
