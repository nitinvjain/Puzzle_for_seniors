import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A mark of its own for every board game.
///
/// Nineteen games sit on the board at the top of the home screen, and until
/// now exactly one of them had a mark (KBC India). The other eighteen fell
/// back on a Material glyph tinted with the game's colour. That is fine in a
/// list of three hundred games and wrong for the screen he actually uses:
/// eighteen glyphs in eighteen tints, two to a row, look like one thing
/// repeated, and finding the game he wants becomes reading rather than
/// recognising. Recognition is the faculty that lasts longest, so the board
/// is the place to spend a drawing on.
///
/// Every mark is built from plain shapes -- no font, no image in the bundle,
/// sharp at 65px on the board and at 180px as the faint watermark behind a
/// card in the catalogue below. The fields are nineteen different colours and
/// no two marks share a silhouette: a coin and a note, a balance with a beam,
/// a record, an open book, an hourglass, a times sign.
///
/// Where two games are near neighbours the marks are made a matched pair
/// rather than two goes at the same picture. Check the Copy and Find the
/// Mistake are nearly the same game, so one is a page with a red tick through
/// it and the other is three lines of a sum with the middle one struck out.
///
/// Four of these were drawn, judged against a contact sheet at both sizes,
/// and drawn again: five cells in a plus read as a games controller, solid
/// quotation marks read as map pins, and a scalloped one-anna coin -- which
/// is the historically right coin, the real one had twelve waves -- read as a
/// sunflower, a thing this app already asks him to name elsewhere.

// --- the palette -----------------------------------------------------------
//
// Named per subject rather than taken from the game's own colour: a balance
// wants brass, a record wants black, and a coin wants gold whatever tint the
// registry gives the tile.

const Color _ink = Color(0xFF102A3A);
const Color _paper = Color(0xFFFFFDF5);
const Color _white = Color(0xFFFFFFFF);
const Color _cream = Color(0xFFF7E9C8);
const Color _gold = Color(0xFFF5A524);
const Color _navy = Color(0xFF0B1E3A);
const Color _red = Color(0xFFCE1126);
const Color _teal = Color(0xFF0D7D74);
const Color _indigo = Color(0xFF4338CA);
const Color _rose = Color(0xFFBE185D);
const Color _slate = Color(0xFF475569);
const Color _mist = Color(0xFFCBD5E1);
const Color _leaf = Color(0xFF2E7D32);
const Color _sky = Color(0xFF1D6FA8);
const Color _plum = Color(0xFF6B21A8);
const Color _clay = Color(0xFFB3401F);
const Color _steel = Color(0xFF1E3A5F);
const Color _moss = Color(0xFF3F6212);
const Color _grape = Color(0xFF581C87);
const Color _charcoal = Color(0xFF1F2937);
const Color _rust = Color(0xFF9A3412);
const Color _ocean = Color(0xFF0E7490);
const Color _wine = Color(0xFF7F1D1D);
const Color _forest = Color(0xFF14532D);
const Color _vinyl = Color(0xFF0C0C10);
const Color _berry = Color(0xFF7A1F5C);
const Color _bark = Color(0xFF4A3728);
const Color _teak = Color(0xFF6D3B0F);
const Color _board = Color(0xFF1F3B2F);
const Color _dusk = Color(0xFF3B2E5A);

// The five category marks share one near-black field and differ only in the
// colour of the mark. That is the point: the game tiles are nineteen
// different fields carrying a cream drawing, and a category tile is a door to
// a list rather than a game. He should be able to tell the two apart before
// he has read either.
const Color _slateDeep = Color(0xFF111A24);
const Color _catBlue = Color(0xFF4FA3E3);
const Color _catOrange = Color(0xFFF0912F);
const Color _catRose = Color(0xFFE8537F);
const Color _catPurple = Color(0xFFA872E8);
const Color _catGreen = Color(0xFF55B76B);

// --- the pen ---------------------------------------------------------------

/// Draws in a 0..100 square, whatever the widget's real size.
///
/// The same arrangement as quiz_figures.dart, and for the same reason: every
/// mark was authored in a Python twin of this class which wrote both an SVG
/// to look at and the Dart below, so what was approved on the contact sheet
/// is exactly what ships.
class _LogoPen {
  _LogoPen(this.canvas, this.k);

  final Canvas canvas;

  /// Side of the widget over 100.
  final double k;

  Paint _fill(Color c) => Paint()
    ..color = c
    ..style = PaintingStyle.fill
    ..isAntiAlias = true;

  Paint _stroke(Color c, double w) => Paint()
    ..color = c
    ..style = PaintingStyle.stroke
    ..strokeWidth = w * k
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..isAntiAlias = true;

  void field(Color c, double r) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, 100 * k, 100 * k),
        Radius.circular(r * k),
      ),
      _fill(c),
    );
  }

  void rect(double x, double y, double w, double h, double r, Color? fill,
      Color? stroke, double sw) {
    final rr = RRect.fromRectAndRadius(
      Rect.fromLTWH(x * k, y * k, w * k, h * k),
      Radius.circular(r * k),
    );
    if (fill != null) canvas.drawRRect(rr, _fill(fill));
    if (stroke != null) canvas.drawRRect(rr, _stroke(stroke, sw));
  }

  void circ(double cx, double cy, double r, Color? fill, Color? stroke,
      double sw) {
    final c = Offset(cx * k, cy * k);
    if (fill != null) canvas.drawCircle(c, r * k, _fill(fill));
    if (stroke != null) canvas.drawCircle(c, r * k, _stroke(stroke, sw));
  }

  void poly(List<double> v, Color? fill, Color? stroke, double sw, bool close) {
    final path = Path()..moveTo(v[0] * k, v[1] * k);
    for (var i = 2; i < v.length; i += 2) {
      path.lineTo(v[i] * k, v[i + 1] * k);
    }
    if (close) path.close();
    if (fill != null) canvas.drawPath(path, _fill(fill));
    if (stroke != null) canvas.drawPath(path, _stroke(stroke, sw));
  }

  void line(double x1, double y1, double x2, double y2, Color c, double w) {
    canvas.drawLine(
        Offset(x1 * k, y1 * k), Offset(x2 * k, y2 * k), _stroke(c, w));
  }

  void arc(double cx, double cy, double r, double start, double sweep,
      Color? c, double w, Color? fill) {
    final rect = Rect.fromCircle(center: Offset(cx * k, cy * k), radius: r * k);
    final a0 = start * math.pi / 180;
    final a1 = sweep * math.pi / 180;
    if (fill != null) canvas.drawArc(rect, a0, a1, true, _fill(fill));
    if (c != null) canvas.drawArc(rect, a0, a1, false, _stroke(c, w));
  }

  void star(double cx, double cy, double outer, double inner, Color c) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final radius = (i.isEven ? outer : inner) * k;
      final angle = -math.pi / 2 + i * math.pi / 5;
      final p = Offset(cx * k + radius * math.cos(angle),
          cy * k + radius * math.sin(angle));
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    canvas.drawPath(path..close(), _fill(c));
  }
}

// --- the marks ---------------------------------------------------------------

void _l_cross_math(_LogoPen p) {
  p.field(_steel, 24);
  p.rect(14,14,32,32,5,_white,null,2);
  p.rect(54,14,32,32,5,_white,null,2);
  p.rect(14,54,32,32,5,_white,null,2);
  p.rect(54,54,32,32,5,_white,null,2);
  p.line(34,50,66,50,_gold,10);
  p.line(50,34,50,66,_gold,10);
}

void _l_simple_sudoku(_LogoPen p) {
  p.field(_moss, 24);
  p.rect(22,22,16,16,2,_gold,null,2);
  p.rect(42,42,16,16,2,_gold,null,2);
  p.rect(62,62,16,16,2,_gold,null,2);
  p.rect(20,20,60,60,4,null,_cream,5);
  p.line(40,20,40,80,_cream,3);
  p.line(20,40,80,40,_cream,3);
  p.line(60,20,60,80,_cream,3);
  p.line(20,60,80,60,_cream,3);
}

void _l_number_connect(_LogoPen p) {
  p.field(_grape, 24);
  p.poly(const [25,70,38,32,58,52,76,26,72,74],null,_gold,5,false);
  p.circ(25,70,8,_cream,null,2);
  p.circ(38,32,8,_cream,null,2);
  p.circ(58,52,8,_cream,null,2);
  p.circ(76,26,8,_cream,null,2);
  p.circ(72,74,8,_cream,null,2);
}

void _l_check_the_work(_LogoPen p) {
  p.field(_sky, 24);
  p.rect(22,18,56,64,4,_paper,null,2);
  p.line(30,34,66,34,_mist,3);
  p.line(30,48,66,48,_mist,3);
  p.line(30,62,66,62,_mist,3);
  p.poly(const [33,57,44,70,69,33],null,_red,7,false);
}

void _l_galti(_LogoPen p) {
  p.field(_rose, 24);
  p.rect(16,24,68,12,6,_cream,null,2);
  p.rect(16,44,68,12,6,_gold,null,2);
  p.rect(16,64,68,12,6,_cream,null,2);
  p.line(13,58,87,42,_ink,6);
}

void _l_song_title(_LogoPen p) {
  p.field(_rust, 24);
  p.circ(50,50,31,_vinyl,null,2);
  p.circ(50,50,26,null,_slate,1.5);
  p.circ(50,50,21,null,_slate,1.5);
  p.circ(50,50,16,null,_slate,1.5);
  p.arc(50,50,31,196,58,_white,3,null);
  p.circ(50,50,10,_cream,null,2);
  p.circ(50,50,2.5,_vinyl,null,2);
}

void _l_singer(_LogoPen p) {
  p.field(_wine, 24);
  p.rect(38,74,24,7,3.5,_cream,null,2);
  p.rect(47,50,6,25,3,_cream,null,2);
  p.rect(43,47,14,5,2.5,_gold,null,2);
  p.circ(50,32,17,_cream,null,2);
  p.line(38,26,62,26,_wine,2.5);
  p.line(38,32,62,32,_wine,2.5);
  p.line(38,38,62,38,_wine,2.5);
}

void _l_kahavat(_LogoPen p) {
  p.field(_charcoal, 24);
  p.poly(const [30,62,52,62,31,85],_gold,null,2,true);
  p.rect(13,20,74,46,12,_gold,null,2);
  p.line(26,36,74,36,_charcoal,5);
  p.line(26,50,60,50,_charcoal,5);
}

void _l_dohe(_LogoPen p) {
  p.field(_ocean, 24);
  p.poly(const [50,30,20,36,20,74,50,77],_paper,null,2,true);
  p.poly(const [50,30,80,36,80,74,50,77],_paper,null,2,true);
  p.line(26,46,44,46,_mist,2.5);
  p.line(56,46,74,46,_mist,2.5);
  p.line(26,56,44,56,_mist,2.5);
  p.line(56,56,74,56,_mist,2.5);
  p.line(26,66,44,66,_mist,2.5);
  p.line(56,66,74,66,_mist,2.5);
  p.line(50,30,50,77,_ocean,3);
}

void _l_purana_hisab(_LogoPen p) {
  p.field(_forest, 24);
  p.rect(10,28,66,34,3,_cream,null,2);
  p.rect(15,33,56,24,1.5,null,_forest,2);
  p.circ(43,45,6,null,_forest,2);
  p.circ(68,66,21,_gold,_forest,3);
  p.circ(68,66,13,null,_forest,2.5);
  p.circ(68,66,4,_forest,null,2);
}

void _l_formula(_LogoPen p) {
  p.field(_navy, 24);
  p.rect(18,18,38,38,0,_gold,null,2);
  p.rect(56,18,26,38,0,_sky,null,2);
  p.rect(18,56,38,26,0,_sky,null,2);
  p.rect(56,56,26,26,0,_clay,null,2);
  p.rect(18,18,64,64,2,null,_cream,3);
  p.line(56,18,56,82,_cream,3);
  p.line(18,56,82,56,_cream,3);
}

void _l_naap_tol(_LogoPen p) {
  p.field(_clay, 24);
  p.poly(const [34,82,66,82,60,74,40,74],_cream,null,2,true);
  p.rect(47,34,6,42,3,_cream,null,2);
  p.line(20,34,80,34,_cream,6);
  p.line(24,34,24,46,_cream,2.5);
  p.line(76,34,76,46,_cream,2.5);
  p.poly(const [12,46,36,46,31,58,17,58],_cream,null,2,true);
  p.poly(const [64,46,88,46,83,58,69,58],_cream,null,2,true);
  p.rect(18,38,12,8,2,_gold,null,2);
  p.circ(50,30,5,_gold,null,2);
}

void _l_hindi_shabd(_LogoPen p) {
  p.field(_indigo, 24);
  p.rect(16,20,68,14,7,_cream,null,2);
  p.rect(16,66,68,14,7,_cream,null,2);
  p.line(50,44,50,56,_gold,6);
  p.poly(const [43,46,57,46,50,37],_gold,null,2,true);
  p.poly(const [43,54,57,54,50,63],_gold,null,2,true);
}

void _l_pehchan(_LogoPen p) {
  p.field(_teal, 24);
  p.line(60,60,80,80,_cream,9);
  p.circ(44,44,22,_paper,_cream,5);
  p.poly(const [36,53,52,53,44,34],_gold,null,2,true);
}

void _l_which_came_first(_LogoPen p) {
  p.field(_plum, 24);
  p.poly(const [28,23,72,23,50,50],_paper,null,2,true);
  p.poly(const [50,50,28,77,72,77],_paper,null,2,true);
  p.poly(const [34,29,66,29,50,47],_gold,null,2,true);
  p.poly(const [34,77,66,77,58,66,42,66],_gold,null,2,true);
  p.line(50,50,50,64,_gold,2.5);
  p.rect(24,16,52,7,3,_cream,null,2);
  p.rect(24,77,52,7,3,_cream,null,2);
}

void _l_tables_drill(_LogoPen p) {
  p.field(_slate, 24);
  p.rect(16,16,68,68,10,null,_gold,3);
  p.line(31,31,69,69,_cream,13);
  p.line(69,31,31,69,_cream,13);
}

void _l_not_like_the_others(_LogoPen p) {
  p.field(_leaf, 24);
  p.circ(34,34,12,_cream,null,2);
  p.circ(66,34,12,_cream,null,2);
  p.circ(34,66,12,_cream,null,2);
  p.rect(54,54,24,24,3,_gold,null,2);
}

void _l_visible_match(_LogoPen p) {
  p.field(_ink, 24);
  p.rect(10,26,34,48,6,_paper,null,2);
  p.rect(56,26,34,48,6,_paper,null,2);
  p.poly(const [19,58,35,58,27,38],_gold,null,2,true);
  p.poly(const [65,58,81,58,73,38],_gold,null,2,true);
  p.line(46,46,54,46,_cream,3);
  p.line(46,54,54,54,_cream,3);
}


void _l_cat_memory(_LogoPen p) {
  p.field(_slateDeep, 24);
  p.rect(14,30,30,44,4,null,_catBlue,3);
  p.rect(26,26,30,44,4,_slateDeep,_catBlue,3);
  p.rect(38,22,34,48,4,_catBlue,null,2);
  p.star(55,46,13,6.5,_slateDeep);
}

void _l_cat_attention(_LogoPen p) {
  p.field(_slateDeep, 24);
  p.circ(50,50,30,null,_catOrange,5);
  p.circ(50,50,19,null,_catOrange,5);
  p.circ(50,50,8,_catOrange,null,2);
}

void _l_cat_word(_LogoPen p) {
  p.field(_slateDeep, 24);
  p.rect(14,14,22,22,2.5,_catPurple,null,2);
  p.rect(39,14,22,22,2.5,_catPurple,null,2);
  p.rect(64,14,22,22,2.5,_catPurple,null,2);
  p.rect(14,39,22,22,2.5,_catPurple,null,2);
  p.rect(64,39,22,22,2.5,_catPurple,null,2);
  p.rect(39,64,22,22,2.5,_catPurple,null,2);
  p.rect(64,64,22,22,2.5,_catPurple,null,2);
  p.rect(14,14,72,72,3,null,_catPurple,2.5);
}

void _l_cat_logic(_LogoPen p) {
  p.field(_slateDeep, 24);
  p.rect(49,36,8,8,1.5,_catRose,null,2);
  p.rect(44.02,48.02,8,8,1.5,_catRose,null,2);
  p.rect(32,53,8,8,1.5,_catRose,null,2);
  p.rect(19.98,48.02,8,8,1.5,_catRose,null,2);
  p.rect(15,36,8,8,1.5,_catRose,null,2);
  p.rect(19.98,23.98,8,8,1.5,_catRose,null,2);
  p.rect(32,19,8,8,1.5,_catRose,null,2);
  p.rect(44.02,23.98,8,8,1.5,_catRose,null,2);
  p.circ(36,40,17,_catRose,null,2);
  p.circ(36,40,7.14,_slateDeep,null,2);
  p.rect(73.78,65.49,8,8,1.5,_catRose,null,2);
  p.rect(65.05,72.64,8,8,1.5,_catRose,null,2);
  p.rect(54.02,70.26,8,8,1.5,_catRose,null,2);
  p.rect(49,60.16,8,8,1.5,_catRose,null,2);
  p.rect(53.77,49.94,8,8,1.5,_catRose,null,2);
  p.rect(64.73,47.29,8,8,1.5,_catRose,null,2);
  p.rect(73.64,54.21,8,8,1.5,_catRose,null,2);
  p.circ(66,64,13,_catRose,null,2);
  p.circ(66,64,5.46,_slateDeep,null,2);
}

void _l_cat_spatial(_LogoPen p) {
  p.field(_slateDeep, 24);
  p.poly(const [50,16,82,34,82,68,50,86,18,68,18,34],_catGreen,null,2,true);
  p.poly(const [50,16,82,34,50,52,18,34],_slateDeep,null,2,true);
  p.line(50,52,50,86,_slateDeep,3);
  p.poly(const [50,16,82,34,50,52,18,34],null,_catGreen,3,true);
}

void _l_word_search(_LogoPen p) {
  p.field(_berry, 24);
  p.line(20,20,60,60,_gold,21);
  p.line(20,20,60,60,_berry,14);
  p.line(13,20,27,20,_cream,4);
  p.line(33,20,47,20,_cream,4);
  p.line(53,20,67,20,_cream,4);
  p.line(73,20,87,20,_cream,4);
  p.line(13,40,27,40,_cream,4);
  p.line(33,40,47,40,_cream,4);
  p.line(53,40,67,40,_cream,4);
  p.line(73,40,87,40,_cream,4);
  p.line(13,60,27,60,_cream,4);
  p.line(33,60,47,60,_cream,4);
  p.line(53,60,67,60,_cream,4);
  p.line(73,60,87,60,_cream,4);
  p.line(13,80,27,80,_cream,4);
  p.line(33,80,47,80,_cream,4);
  p.line(53,80,67,80,_cream,4);
  p.line(73,80,87,80,_cream,4);
}

void _l_jigsaw(_LogoPen p) {
  p.field(_bark, 24);
  p.circ(50,25,9.5,_gold,null,2);
  p.rect(26,26,48,48,4,_gold,null,2);
  p.circ(76,50,9.5,_gold,null,2);
  p.circ(26,50,9.5,_bark,null,2);
  p.circ(50,74,9.5,_bark,null,2);
}

void _l_kaksha(_LogoPen p) {
  p.field(_teak, 24);
  p.rect(13,16,74,52,3,_board,_cream,4);
  p.line(22,30,62,30,_cream,3);
  p.line(22,40,70,40,_cream,3);
  p.line(22,50,48,50,_cream,3);
  p.circ(66,52,7,null,_gold,3);
  p.rect(11,70,78,6,3,_cream,null,2);
  p.rect(62,78,18,6,3,_gold,null,2);
}

void _l_antakshari(_LogoPen p) {
  p.field(_dusk, 24);
  p.rect(40,22,5,44,2.5,_gold,null,2);
  p.rect(74,16,5,50,2.5,_gold,null,2);
  p.poly(const [40,22,79,14,79,26,40,34],_gold,null,2,true);
  p.circ(32,66,11,_gold,null,2);
  p.circ(66,66,11,_gold,null,2);
}

void _l_purana_saman(_LogoPen p) {
  p.field(_teak, 24);
  p.rect(20, 44, 60, 34, 5, _cream, _ink, 3);
  p.rect(16, 32, 68, 16, 5, _gold, _ink, 3);
  p.line(30, 32, 30, 78, _ink, 3);
  p.line(70, 32, 70, 78, _ink, 3);
  p.rect(44, 46, 12, 13, 2, _gold, _ink, 2.5);
  p.circ(50, 64, 7, _gold, _ink, 3);
}

void _l_kitne_ka_tha(_LogoPen p) {
  p.field(_moss, 24);
  p.circ(71, 71, 15, _gold, _ink, 3);
  p.circ(71, 71, 8, null, _ink, 2);
  p.poly(const [15, 15, 49, 15, 69, 35, 35, 69, 15, 49], _cream, _ink, 3, true);
  p.circ(27, 27, 6.5, _moss, _ink, 3);
}

void _l_chitthi_patri(_LogoPen p) {
  p.field(_sky, 24);
  p.rect(13, 30, 74, 44, 5, _cream, _ink, 3);
  p.poly(const [13, 32, 50, 57, 87, 32], null, _ink, 3, false);
  p.rect(62, 38, 18, 15, 2, _gold, _ink, 2.5);
  p.line(65, 41, 77, 41, _ink, 1.6);
  p.line(65, 45, 77, 45, _ink, 1.6);
  p.line(65, 49, 72, 49, _ink, 1.6);
}

void _l_radio_ke_din(_LogoPen p) {
  p.field(_bark, 24);
  p.line(50, 34, 30, 14, _ink, 3);
  p.line(50, 34, 70, 14, _ink, 3);
  p.circ(29, 13, 3.5, _gold, _ink, 2);
  p.circ(71, 13, 3.5, _gold, _ink, 2);
  p.rect(10, 34, 80, 50, 6, _cream, _ink, 3);
  p.rect(17, 41, 50, 36, 3, _sky, _ink, 2.5);
  p.circ(78, 50, 5, _gold, _ink, 2.5);
  p.circ(78, 64, 5, _gold, _ink, 2.5);
  p.line(74, 75, 82, 75, _ink, 2.5);
}

/// A framed photograph with a nameplate under it.
///
/// The nameplate is doing work: without it the frame reads as the generic
/// profile avatar every app has, and with it the thing is plainly a
/// photograph somebody put on a shelf -- which is what this game is.
void _l_aapki_kahani(_LogoPen p) {
  p.field(_berry, 24);
  p.rect(20, 16, 60, 70, 6, _cream, _ink, 3);
  p.rect(27, 23, 46, 47, 3, _paper, _ink, 2);
  p.circ(50, 40, 9, _gold, _ink, 2.5);
  p.arc(50, 69, 16, 180, 180, _ink, 2.5, _gold);
  p.rect(27, 74, 46, 8, 2, _gold, _ink, 2);
}

// --- the register ------------------------------------------------------------

typedef _Draw = void Function(_LogoPen p);

const Map<String, _Draw> _logos = <String, _Draw>{
  'cross_math': _l_cross_math,
  'simple_sudoku': _l_simple_sudoku,
  'number_connect': _l_number_connect,
  'check_the_work': _l_check_the_work,
  'galti': _l_galti,
  'song_title': _l_song_title,
  'singer': _l_singer,
  'kahavat': _l_kahavat,
  'dohe': _l_dohe,
  'purana_hisab': _l_purana_hisab,
  'formula': _l_formula,
  'naap_tol': _l_naap_tol,
  'hindi_shabd': _l_hindi_shabd,
  'pehchan': _l_pehchan,
  'purana_saman': _l_purana_saman,
  'kitne_ka_tha': _l_kitne_ka_tha,
  'chitthi_patri': _l_chitthi_patri,
  'radio_ke_din': _l_radio_ke_din,
  'which_came_first': _l_which_came_first,
  'tables_drill': _l_tables_drill,
  'not_like_the_others': _l_not_like_the_others,
  'visible_match': _l_visible_match,
  'word_search': _l_word_search,
  'jigsaw': _l_jigsaw,
  'kaksha': _l_kaksha,
  'antakshari': _l_antakshari,
  // Categories. Keyed by the category name the registry uses, so there is no
  // second table to keep in step with the first.
  'MEMORY': _l_cat_memory,
  'ATTENTION': _l_cat_attention,
  'WORD': _l_cat_word,
  'LOGIC': _l_cat_logic,
  'SPATIAL': _l_cat_spatial,
  'aapki_kahani': _l_aapki_kahani,
};

/// True when [gameId] has a drawn mark of its own.
bool hasGameLogo(String gameId) => _logos.containsKey(gameId);

/// The mark for [gameId], drawn at [size] square.
///
/// Call [hasGameLogo] first; this throws rather than drawing nothing, so a
/// game that loses its drawing fails loudly here instead of quietly showing
/// an empty square on the board.
class GameLogo extends StatelessWidget {
  const GameLogo({super.key, required this.gameId, required this.size});

  final String gameId;
  final double size;

  @override
  Widget build(BuildContext context) {
    final draw = _logos[gameId]!;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _LogoPainter(draw)),
    );
  }
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter(this.draw);

  final _Draw draw;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide;
    if (s <= 0) return;
    draw(_LogoPen(canvas, s / 100));
  }

  @override
  bool shouldRepaint(_LogoPainter oldDelegate) => oldDelegate.draw != draw;
}
