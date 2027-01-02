/// The pictures some quiz questions are asked about.
///
/// Every figure here is drawn in code rather than shipped as an image. Three
/// reasons, in order of how much they mattered:
///
///   * a drawing made of lines stays sharp at any size, and these are read
///     by an eighty-four-year-old on an eleven-inch tablet;
///   * it adds no asset bundle, no image decoding and no new dependency to
///     a build that is deliberately kept to what the Flutter SDK already
///     has;
///   * and a figure defined by numbers can be checked. Each one here was
///     rendered and looked at before it shipped, which is how the half-moon
///     that was supposed to be a full one, a triangle with no obtuse angle
///     in it, and a pencil that measured seven centimetres against a ruler
///     that called it six were all caught.
///
/// Figures are authored in a 0..100 square with y running downwards, and
/// [_Pen] maps that square onto whatever canvas it is given, centred and to
/// a uniform scale. Dashes are not a pen feature: a dashed line or arc is
/// already a run of short solid pieces by the time it reaches here.
///
/// Dark ink on light paper in every theme. The senior brief asks for
/// high-contrast and dark-on-light, and geometry read light-on-dark is
/// harder on an older eye than text is.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../config/senior_strings.dart';

const Color _paper = Color(0xFFF4FAFF);
const Color _ink = Color(0xFF102A3A);
const Color _accent = Color(0xFF1D6FA8);
const Color _accent2 = Color(0xFFB3401F);
const Color _shade = Color(0xFFAFD8F4);
const Color _shade2 = Color(0xFFF6C76B);
const Color _shade3 = Color(0xFFCFD8DE);
const Color _white = Color(0xFFFFFFFF);
const Color _red = Color(0xFFCE1126);
const Color _green = Color(0xFF138808);
const Color _saffron = Color(0xFFFF9933);
const Color _navy = Color(0xFF000080);
const Color _blue = Color(0xFF0055A4);

/// The largest a figure is ever drawn, in logical pixels.
///
/// On the eleven-inch tablet he plays on, this is the size used, and the
/// question, the picture, all four answers and the lifelines are on the
/// screen together.
const double kQuizFigureMax = 220.0;

/// The smallest. Below this the labels inside a figure -- a 60 beside its
/// own arc, a 7 under its own tick -- stop being readable at arm's length,
/// and a figure that cannot be read is worse than no figure.
const double kQuizFigureMin = 130.0;

/// How big to draw a figure on this screen.
///
/// A fixed size was the obvious thing and it was wrong. At 220 on a
/// telephone the fourth answer button sits entirely below the fold: he
/// would have to know to scroll to find an option he has not been shown,
/// which for him means that option does not exist. A fifth of the screen
/// height keeps all four answers in view on a phone and still gives the
/// tablet the full size.
double quizFigureSide(BuildContext context) {
  final screen = MediaQuery.sizeOf(context);
  final byHeight = screen.height * 0.20;
  final byWidth = screen.width - 64.0;
  final side = byHeight < byWidth ? byHeight : byWidth;
  if (side > kQuizFigureMax) return kQuizFigureMax;
  if (side < kQuizFigureMin) return kQuizFigureMin;
  return side;
}

/// Draws into the 0..100 authoring square.
class _Pen {
  _Pen(this.canvas, this.scale, this.org);

  final Canvas canvas;
  final double scale;
  final Offset org;

  Offset _p(double x, double y) =>
      Offset(org.dx + x * scale, org.dy + y * scale);

  Paint _stroke(Color col, double w) => Paint()
    ..color = col
    ..strokeWidth = w * scale
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..isAntiAlias = true;

  Paint _fill(Color col) => Paint()
    ..color = col
    ..style = PaintingStyle.fill
    ..isAntiAlias = true;

  Rect _box(double cx, double cy, double rx, double ry) => Rect.fromCenter(
        center: _p(cx, cy),
        width: 2.0 * rx * scale,
        height: 2.0 * ry * scale,
      );

  /// Line.
  void l(double x1, double y1, double x2, double y2, Color col, double w) {
    canvas.drawLine(_p(x1, y1), _p(x2, y2), _stroke(col, w));
  }

  /// Polygon or polyline, from a flat list of x, y pairs.
  void g(List<double> v, Color col, double w, Color? fill, bool close) {
    if (v.length < 4) return;
    final first = _p(v[0], v[1]);
    final path = Path()..moveTo(first.dx, first.dy);
    for (var i = 2; i + 1 < v.length; i += 2) {
      final q = _p(v[i], v[i + 1]);
      path.lineTo(q.dx, q.dy);
    }
    if (close) path.close();
    if (fill != null) canvas.drawPath(path, _fill(fill));
    if (w > 0) canvas.drawPath(path, _stroke(col, w));
  }

  /// Circle, or an oval when rx and ry differ -- which is what a cylinder's
  /// rim and a cone's base need to stop them reading as a capsule.
  void e(double cx, double cy, double rx, double ry, Color col, double w,
      Color? fill) {
    final box = _box(cx, cy, rx, ry);
    if (fill != null) canvas.drawOval(box, _fill(fill));
    if (w > 0) canvas.drawOval(box, _stroke(col, w));
  }

  /// Arc, in degrees, zero at three o'clock and sweeping clockwise.
  /// [centre] closes it through the centre, making a wedge.
  void a(double cx, double cy, double rx, double ry, double start,
      double sweep, Color col, double w, Color? fill, bool centre) {
    final box = _box(cx, cy, rx, ry);
    final s = start * math.pi / 180.0;
    final d = sweep * math.pi / 180.0;
    if (fill != null) canvas.drawArc(box, s, d, centre, _fill(fill));
    if (w > 0) canvas.drawArc(box, s, d, centre, _stroke(col, w));
  }

  /// A label, centred on the point given.
  ///
  /// Deliberately not scaled by the system text size. These labels are
  /// placed against the geometry around them -- a 90 beside its own arc, a
  /// 7 under its own tick -- and growing them would move them off the thing
  /// they name. The figure as a whole grows with the screen instead.
  void t(String s, double x, double y, double size, Color col) {
    final tp = TextPainter(
      text: TextSpan(
        text: s,
        style: TextStyle(
          color: col,
          fontSize: size * scale,
          fontWeight: FontWeight.w700,
          height: 1.0,
        ),
      ),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
      textScaler: TextScaler.noScaling,
    )..layout();
    final q = _p(x, y);
    tp.paint(canvas, Offset(q.dx - tp.width / 2.0, q.dy - tp.height / 2.0));
  }
}

typedef _QuizFigureDraw = void Function(_Pen p);

const Map<String, _QuizFigureDraw> _figures = <String, _QuizFigureDraw>{
  'ang_right': _f_ang_right,
  'ang_acute': _f_ang_acute,
  'ang_obtuse': _f_ang_obtuse,
  'ang_straight': _f_ang_straight,
  'ang_reflex': _f_ang_reflex,
  'ang_complement': _f_ang_complement,
  'ang_supplement': _f_ang_supplement,
  'ang_vertical': _f_ang_vertical,
  'tri_equi': _f_tri_equi,
  'tri_iso': _f_tri_iso,
  'tri_scalene': _f_tri_scalene,
  'tri_right': _f_tri_right,
  'tri_obtuse': _f_tri_obtuse,
  'tri_sum': _f_tri_sum,
  'tri_exterior': _f_tri_exterior,
  'tri_pythag': _f_tri_pythag,
  'tri_area': _f_tri_area,
  'tri_similar': _f_tri_similar,
  'tri_altitude': _f_tri_altitude,
  'quad_square': _f_quad_square,
  'quad_rect': _f_quad_rect,
  'quad_rhombus': _f_quad_rhombus,
  'quad_parallel': _f_quad_parallel,
  'quad_trap': _f_quad_trap,
  'quad_kite': _f_quad_kite,
  'quad_sum': _f_quad_sum,
  'quad_diag': _f_quad_diag,
  'quad_perim': _f_quad_perim,
  'quad_sq_area': _f_quad_sq_area,
  'poly_pent': _f_poly_pent,
  'poly_hex': _f_poly_hex,
  'poly_hept': _f_poly_hept,
  'poly_oct': _f_poly_oct,
  'poly_tri_name': _f_poly_tri_name,
  'poly_irregular': _f_poly_irregular,
  'cir_radius': _f_cir_radius,
  'cir_diameter': _f_cir_diameter,
  'cir_chord': _f_cir_chord,
  'cir_tangent': _f_cir_tangent,
  'cir_arc': _f_cir_arc,
  'cir_sector': _f_cir_sector,
  'cir_segment': _f_cir_segment,
  'cir_centre': _f_cir_centre,
  'cir_semi': _f_cir_semi,
  'cir_quadrant': _f_cir_quadrant,
  'cir_circum': _f_cir_circum,
  'sol_cube': _f_sol_cube,
  'sol_cube_faces': _f_sol_cube_faces,
  'sol_cube_edges': _f_sol_cube_edges,
  'sol_cuboid': _f_sol_cuboid,
  'sol_cylinder': _f_sol_cylinder,
  'sol_cone': _f_sol_cone,
  'sol_sphere': _f_sol_sphere,
  'sol_pyramid': _f_sol_pyramid,
  'sol_prism': _f_sol_prism,
  'sol_cyl_faces': _f_sol_cyl_faces,
  'line_parallel': _f_line_parallel,
  'line_perp': _f_line_perp,
  'line_intersect': _f_line_intersect,
  'line_segment': _f_line_segment,
  'line_ray': _f_line_ray,
  'line_transversal': _f_line_transversal,
  'line_bisect': _f_line_bisect,
  'sym_square': _f_sym_square,
  'sym_rect': _f_sym_rect,
  'sym_equi': _f_sym_equi,
  'sym_circle': _f_sym_circle,
  'sym_letter': _f_sym_letter,
  'sym_none': _f_sym_none,
  'frac_half': _f_frac_half,
  'frac_quarter': _f_frac_quarter,
  'frac_threequarter': _f_frac_threequarter,
  'frac_third': _f_frac_third,
  'frac_twothird': _f_frac_twothird,
  'frac_fifth': _f_frac_fifth,
  'frac_eighth': _f_frac_eighth,
  'frac_bar_half': _f_frac_bar_half,
  'frac_bar_quarter': _f_frac_bar_quarter,
  'frac_bar_threefifth': _f_frac_bar_threefifth,
  'frac_equiv': _f_frac_equiv,
  'frac_compare': _f_frac_compare,
  'grid_count': _f_grid_count,
  'grid_area_rect': _f_grid_area_rect,
  'grid_perim': _f_grid_perim,
  'grid_half_shaded': _f_grid_half_shaded,
  'grid_lshape': _f_grid_lshape,
  'grid_bigger': _f_grid_bigger,
  'num_line_7': _f_num_line_7,
  'num_line_3': _f_num_line_3,
  'num_line_half': _f_num_line_half,
  'num_line_neg': _f_num_line_neg,
  'scale_ruler': _f_scale_ruler,
  'scale_ruler2': _f_scale_ruler2,
  'scale_thermo': _f_scale_thermo,
  'scale_balance': _f_scale_balance,
  'scale_protractor': _f_scale_protractor,
  'bar_tallest': _f_bar_tallest,
  'bar_total': _f_bar_total,
  'bar_diff': _f_bar_diff,
  'bar_fewest': _f_bar_fewest,
  'chart_pie_biggest': _f_chart_pie_biggest,
  'chart_tally': _f_chart_tally,
  'chart_picto': _f_chart_picto,
  'chart_line_rising': _f_chart_line_rising,
  'dice_pips': _f_dice_pips,
  'dice_total': _f_dice_total,
  'dice_opposite': _f_dice_opposite,
  'domino': _f_domino,
  'pat_dots_next': _f_pat_dots_next,
  'pat_squares': _f_pat_squares,
  'pat_shapes_next': _f_pat_shapes_next,
  'pat_odd_one': _f_pat_odd_one,
  'pat_matchstick': _f_pat_matchstick,
  'pat_shaded_next': _f_pat_shaded_next,
  'pat_number_pyr': _f_pat_number_pyr,
  'clk_3': _f_clk_3,
  'clk_6': _f_clk_6,
  'clk_half6': _f_clk_half6,
  'clk_quarterpast9': _f_clk_quarterpast9,
  'clk_quarterto5': _f_clk_quarterto5,
  'clk_10past2': _f_clk_10past2,
  'clk_20to8': _f_clk_20to8,
  'clk_745': _f_clk_745,
  'clk_angle3': _f_clk_angle3,
  'clk_angle6': _f_clk_angle6,
  'clk_minute_hand': _f_clk_minute_hand,
  'clk_half_hour': _f_clk_half_hour,
  'flag_japan': _f_flag_japan,
  'flag_bangladesh': _f_flag_bangladesh,
  'flag_india': _f_flag_india,
  'flag_france': _f_flag_france,
  'flag_italy': _f_flag_italy,
  'flag_switzerland': _f_flag_switzerland,
  'flag_indonesia': _f_flag_indonesia,
  'flag_nepal': _f_flag_nepal,
  'flag_tricolour_bands': _f_flag_tricolour_bands,
  'flag_chakra': _f_flag_chakra,
  'sci_magnet': _f_sci_magnet,
  'sci_circuit': _f_sci_circuit,
  'sci_moon': _f_sci_moon,
  'sci_plant': _f_sci_plant,
  'sci_shadow': _f_sci_shadow,
  'sci_compass': _f_sci_compass,
  'sci_states': _f_sci_states,
  'sci_eclipse': _f_sci_eclipse,
  'obj_lantern': _f_obj_lantern,
  'obj_charkha': _f_obj_charkha,
  'obj_ghada': _f_obj_ghada,
  'obj_tarazu': _f_obj_tarazu,
  'obj_slate': _f_obj_slate,
  'obj_davat': _f_obj_davat,
  'obj_chhata': _f_obj_chhata,
  'obj_tala': _f_obj_tala,
  'obj_radio': _f_obj_radio,
  'obj_cycle': _f_obj_cycle,
  'obj_hookah': _f_obj_hookah,
  'obj_chabi': _f_obj_chabi,
  'obj_chashma': _f_obj_chashma,
  'obj_diya': _f_obj_diya,
  'obj_kitab': _f_obj_kitab,
  'obj_kainchi': _f_obj_kainchi,
  'obj_tabla': _f_obj_tabla,
  'obj_silbatta': _f_obj_silbatta,
  'obj_kharal': _f_obj_kharal,
  'obj_primus': _f_obj_primus,
  'obj_khadau': _f_obj_khadau,
  'obj_kulhad': _f_obj_kulhad,
  'obj_bijna': _f_obj_bijna,
  'obj_chakki': _f_obj_chakki,
  'obj_sewing': _f_obj_sewing,
  'obj_typewriter': _f_obj_typewriter,
  'obj_gramophone': _f_obj_gramophone,
  'obj_angithi': _f_obj_angithi,
  'obj_fountain_pen': _f_obj_fountain_pen,
  'obj_letterbox': _f_obj_letterbox,
  'obj_kuan': _f_obj_kuan,
  'obj_handpump': _f_obj_handpump,
  'obj_baat': _f_obj_baat,
  'mon_taj': _f_mon_taj,
  'mon_qutub': _f_mon_qutub,
  'mon_indiagate': _f_mon_indiagate,
  'mon_charminar': _f_mon_charminar,
  'mon_redfort': _f_mon_redfort,
  'mon_gateway': _f_mon_gateway,
  'mon_konark': _f_mon_konark,
  'mon_sanchi': _f_mon_sanchi,
  'mon_hawamahal': _f_mon_hawamahal,
  'app_microscope': _f_app_microscope,
  'app_testtube': _f_app_testtube,
  'app_thermometer': _f_app_thermometer,
  'app_magnet': _f_app_magnet,
  'app_prism': _f_app_prism,
  'app_pulley': _f_app_pulley,
  'app_circuit': _f_app_circuit,
  'wl_peacock': _f_wl_peacock,
  'wl_elephant': _f_wl_elephant,
  'wl_camel': _f_wl_camel,
  'wl_cobra': _f_wl_cobra,
  'wl_tortoise': _f_wl_tortoise,
  'wl_parrot': _f_wl_parrot,
  'wl_fish': _f_wl_fish,
  'wl_cow': _f_wl_cow,
  'mu_sitar': _f_mu_sitar,
  'mu_harmonium': _f_mu_harmonium,
  'mu_flute': _f_mu_flute,
  'mu_dholak': _f_mu_dholak,
  'mu_shehnai': _f_mu_shehnai,
  'mu_manjira': _f_mu_manjira,
  'cr_sugarcane': _f_cr_sugarcane,
  'cr_wheat': _f_cr_wheat,
  'cr_maize': _f_cr_maize,
  'cr_mustard': _f_cr_mustard,
  'cr_cotton': _f_cr_cotton,
  'tl_sickle': _f_tl_sickle,
  'tl_axe': _f_tl_axe,
  'tl_hammer': _f_tl_hammer,
  'tl_saw': _f_tl_saw,
  'tl_spade': _f_tl_spade,
  'ch_patang': _f_ch_patang,
  'ch_lattu': _f_ch_lattu,
  'ch_gudiya': _f_ch_gudiya,
  'kt_thali': _f_kt_thali,
  'kt_lota': _f_kt_lota,
  'kt_kadhai': _f_kt_kadhai,
  'kt_tawa': _f_kt_tawa,
  'kt_chimta': _f_kt_chimta,
  'kt_belan': _f_kt_belan,
  'bd_ullu': _f_bd_ullu,
  'bd_kabootar': _f_bd_kabootar,
  'bd_murga': _f_bd_murga,
  'bd_batakh': _f_bd_batakh,
  'vh_naav': _f_vh_naav,
  'vh_railgadi': _f_vh_railgadi,
  'vh_bus': _f_vh_bus,
  'vh_riksha': _f_vh_riksha,
  'hm_charpai': _f_hm_charpai,
  'hm_pankha': _f_hm_pankha,
  'hm_kursi': _f_hm_kursi,
  'hm_sandook': _f_hm_sandook,
  'fs_rakhi': _f_fs_rakhi,
  'fs_pichkari': _f_fs_pichkari,
  'fs_toran': _f_fs_toran,
  'fs_kalash': _f_fs_kalash,
  'fs_pataka': _f_fs_pataka,
  'an_kauwa': _f_an_kauwa,
  'an_khargosh': _f_an_khargosh,
  'an_billi': _f_an_billi,
  'an_titli': _f_an_titli,
  'mn_gullak': _f_mn_gullak,
  'mn_note': _f_mn_note,
  'fl_gulab': _f_fl_gulab,
  'fl_genda': _f_fl_genda,
  'fl_kamal': _f_fl_kamal,
  'fl_surajmukhi': _f_fl_surajmukhi,
  'tr_nariyal': _f_tr_nariyal,
  'tr_bargad': _f_tr_bargad,
  'tr_tulsi': _f_tr_tulsi,
};

void _f_ang_right(_Pen p) {
  p.l(22.0,74.0,82.0,74.0,_ink,2.2);
  p.l(22.0,74.0,22.0,18.0,_ink,2.2);
  p.g(const[31.0,74.0,31.0,65.0,22.0,65.0],_ink,1.8,null,false);
  p.a(22.0,74.0,22.0,22.0,-90.0,90.0,_accent,2.0,null,false);
  p.t('90°',43.57,52.43,8.5,_accent);
}

void _f_ang_acute(_Pen p) {
  p.l(20.0,76.0,86.0,76.0,_ink,2.2);
  p.l(20.0,76.0,68.0,26.0,_ink,2.2);
  p.a(20.0,76.0,24.0,24.0,-46.17,46.17,_accent,2.0,null,false);
  p.t('45°',49.9,63.26,8.5,_accent);
}

void _f_ang_obtuse(_Pen p) {
  p.l(50.0,74.0,92.0,74.0,_ink,2.2);
  p.l(50.0,74.0,14.0,36.0,_ink,2.2);
  p.a(50.0,74.0,22.0,22.0,-133.45,133.45,_accent,2.0,null,false);
  p.t('135°',62.05,45.98,8.5,_accent);
}

void _f_ang_straight(_Pen p) {
  p.l(12.0,52.0,88.0,52.0,_ink,2.2);
  p.e(12.0,52.0,2.0,2.0,_ink,0.0,_ink);
  p.e(50.0,52.0,2.0,2.0,_ink,0.0,_ink);
  p.e(88.0,52.0,2.0,2.0,_ink,0.0,_ink);
  p.a(50.0,52.0,20.0,20.0,0.0,180.0,_accent,2.0,null,false);
  p.t('?',50.0,80.5,8.5,_accent);
}

void _f_ang_reflex(_Pen p) {
  p.l(50.0,52.0,92.0,52.0,_ink,2.2);
  p.l(50.0,52.0,37.0,16.0,_ink,2.2);
  p.a(50.0,52.0,19.0,19.0,0.0,250.0,_accent,2.2,null,false);
  p.t('250°',30.0,80.0,9.5,_accent);
}

void _f_ang_complement(_Pen p) {
  p.l(20.0,76.0,86.0,76.0,_ink,2.2);
  p.l(20.0,76.0,20.0,20.0,_ink,2.2);
  p.l(20.0,76.0,76.0,48.0,_ink,2.2);
  p.g(const[29.0,76.0,29.0,67.0,20.0,67.0],_ink,1.8,null,false);
  p.a(20.0,76.0,26.0,26.0,-26.57,26.57,_accent,2.0,null,false);
  p.t('30°',53.58,68.07,8.5,_accent);
  p.a(20.0,76.0,14.0,14.0,-90.0,63.43,_accent2,2.0,null,false);
  p.t('?',31.83,56.86,8.5,_accent2);
}

void _f_ang_supplement(_Pen p) {
  p.l(12.0,66.0,88.0,66.0,_ink,2.2);
  p.l(50.0,66.0,76.0,20.0,_ink,2.2);
  p.a(50.0,66.0,20.0,20.0,-60.52,60.52,_accent,2.0,null,false);
  p.t('70°',74.62,51.64,8.5,_accent);
  p.a(50.0,66.0,28.0,28.0,180.0,119.48,_accent2,2.0,null,false);
  p.t('?',31.61,34.47,8.5,_accent2);
}

void _f_ang_vertical(_Pen p) {
  p.l(14.0,24.0,86.0,76.0,_ink,2.2);
  p.l(14.0,76.0,86.0,24.0,_ink,2.2);
  p.e(50.0,50.0,2.0,2.0,_ink,0.0,_ink);
  p.t('55°',68.0,46.0,9.0,_accent);
  p.t('a',50.0,28.0,10.0,_accent2);
  p.t('b',30.0,52.0,10.0,_accent2);
  p.t('c',50.0,74.0,10.0,_accent2);
}

void _f_tri_equi(_Pen p) {
  p.g(const[50.0,18.0,18.0,76.0,82.0,76.0],_ink,2.2,null,true);
  p.l(36.63,48.45,31.37,45.55,_ink,2.0);
  p.l(50.0,73.0,50.0,79.0,_ink,2.0);
  p.l(63.37,48.45,68.63,45.55,_ink,2.0);
}

void _f_tri_iso(_Pen p) {
  p.g(const[50.0,16.0,22.0,78.0,78.0,78.0],_ink,2.2,null,true);
  p.l(39.35,46.87,33.88,44.4,_ink,2.0);
  p.l(38.12,49.6,32.65,47.13,_ink,2.0);
  p.l(61.88,49.6,67.35,47.13,_ink,2.0);
  p.l(60.65,46.87,66.12,44.4,_ink,2.0);
}

void _f_tri_scalene(_Pen p) {
  p.g(const[28.0,20.0,14.0,76.0,88.0,62.0],_ink,2.2,null,true);
}

void _f_tri_right(_Pen p) {
  p.g(const[22.0,76.0,22.0,22.0,84.0,76.0],_ink,2.2,null,true);
  p.g(const[31.0,76.0,31.0,67.0,22.0,67.0],_ink,1.8,null,false);
}

void _f_tri_obtuse(_Pen p) {
  p.g(const[10.0,74.0,40.0,74.0,73.0,27.0],_ink,2.2,null,true);
  p.a(40.0,74.0,17.0,17.0,180.0,125.07,_accent,2.0,null,false);
  p.t('125°',28.24,51.37,8.5,_accent);
}

void _f_tri_sum(_Pen p) {
  p.g(const[50.0,18.0,16.0,78.0,86.0,78.0],_ink,2.2,null,true);
  p.a(16.0,78.0,17.0,17.0,-60.46,60.46,_accent,2.0,null,false);
  p.t('60°',38.03,65.16,8.5,_accent);
  p.a(86.0,78.0,17.0,17.0,180.0,59.04,_accent,2.0,null,false);
  p.t('55°',63.81,65.44,8.5,_accent);
  p.a(50.0,18.0,15.0,15.0,59.04,60.5,_accent2,2.0,null,false);
  p.t('?',50.29,41.5,8.5,_accent2);
}

void _f_tri_exterior(_Pen p) {
  p.g(const[14.0,70.0,70.0,70.0,42.0,26.0],_ink,2.2,null,true);
  p.l(70.0,70.0,94.0,70.0,_ink,2.2);
  p.a(14.0,70.0,20.0,20.0,-57.53,57.53,_accent,2.0,null,false);
  p.t('40°',38.98,56.29,8.5,_accent);
  p.a(70.0,70.0,13.0,13.0,180.0,57.53,_accent,2.0,null,false);
  p.t('70°',51.15,59.65,8.5,_accent);
  p.a(70.0,70.0,22.0,22.0,-122.47,122.47,_accent2,2.0,null,false);
  p.t('?',84.68,43.26,8.5,_accent2);
}

void _f_tri_pythag(_Pen p) {
  p.g(const[24.0,74.0,24.0,26.0,84.0,74.0],_ink,2.2,null,true);
  p.g(const[33.0,74.0,33.0,65.0,24.0,65.0],_ink,1.8,null,false);
  p.t('3',16.0,50.0,10.0,_accent2);
  p.t('4',54.0,84.0,10.0,_accent2);
  p.t('?',60.0,44.0,11.0,_accent);
}

void _f_tri_area(_Pen p) {
  p.g(const[14.0,74.0,84.0,74.0,46.0,24.0],_ink,2.2,null,true);
  p.l(46.0,24.0,46.0,26.6,_accent,1.8);
  p.l(46.0,28.6,46.0,31.2,_accent,1.8);
  p.l(46.0,33.2,46.0,35.8,_accent,1.8);
  p.l(46.0,37.8,46.0,40.4,_accent,1.8);
  p.l(46.0,42.4,46.0,45.0,_accent,1.8);
  p.l(46.0,47.0,46.0,49.6,_accent,1.8);
  p.l(46.0,51.6,46.0,54.2,_accent,1.8);
  p.l(46.0,56.2,46.0,58.8,_accent,1.8);
  p.l(46.0,60.8,46.0,63.4,_accent,1.8);
  p.l(46.0,65.4,46.0,68.0,_accent,1.8);
  p.l(46.0,70.0,46.0,72.6,_accent,1.8);
  p.g(const[52.0,74.0,52.0,68.0,46.0,68.0],_accent,1.8,null,false);
  p.t('6 cm',63.0,46.0,8.5,_accent);
  p.t('10 cm',49.0,86.0,9.0,_accent2);
}

void _f_tri_similar(_Pen p) {
  p.g(const[10.0,70.0,44.0,70.0,27.0,40.0],_ink,2.2,null,true);
  p.g(const[54.0,76.0,94.0,76.0,74.0,41.0],_ink,2.2,null,true);
  p.a(10.0,70.0,10.0,10.0,-60.46,60.46,_accent,1.6,null,false);
  p.a(54.0,76.0,11.0,11.0,-60.26,60.26,_accent,1.6,null,false);
}

void _f_tri_altitude(_Pen p) {
  p.g(const[16.0,76.0,90.0,76.0,66.0,26.0],_ink,2.2,null,true);
  p.l(66.0,26.0,66.0,28.6,_accent,2.0);
  p.l(66.0,30.6,66.0,33.2,_accent,2.0);
  p.l(66.0,35.2,66.0,37.8,_accent,2.0);
  p.l(66.0,39.8,66.0,42.4,_accent,2.0);
  p.l(66.0,44.4,66.0,47.0,_accent,2.0);
  p.l(66.0,49.0,66.0,51.6,_accent,2.0);
  p.l(66.0,53.6,66.0,56.2,_accent,2.0);
  p.l(66.0,58.2,66.0,60.8,_accent,2.0);
  p.l(66.0,62.8,66.0,65.4,_accent,2.0);
  p.l(66.0,67.4,66.0,70.0,_accent,2.0);
  p.l(66.0,72.0,66.0,74.6,_accent,2.0);
  p.g(const[72.0,76.0,72.0,70.0,66.0,70.0],_accent,1.8,null,false);
}

void _f_quad_square(_Pen p) {
  p.g(const[27.0,27.0,73.0,27.0,73.0,73.0,27.0,73.0],_ink,2.2,null,true);
  p.l(50.0,24.0,50.0,30.0,_ink,2.0);
  p.l(76.0,50.0,70.0,50.0,_ink,2.0);
  p.l(50.0,76.0,50.0,70.0,_ink,2.0);
  p.l(24.0,50.0,30.0,50.0,_ink,2.0);
  p.g(const[34.0,27.0,34.0,34.0,27.0,34.0],_ink,1.8,null,false);
}

void _f_quad_rect(_Pen p) {
  p.g(const[14.0,33.0,86.0,33.0,86.0,67.0,14.0,67.0],_ink,2.2,null,true);
  p.g(const[21.0,33.0,21.0,40.0,14.0,40.0],_ink,1.8,null,false);
  p.g(const[79.0,67.0,79.0,60.0,86.0,60.0],_ink,1.8,null,false);
}

void _f_quad_rhombus(_Pen p) {
  p.g(const[50.0,16.0,86.0,50.0,50.0,84.0,14.0,50.0],_ink,2.2,null,true);
  p.l(70.06,30.82,65.94,35.18,_ink,2.0);
  p.l(70.06,69.18,65.94,64.82,_ink,2.0);
  p.l(29.94,69.18,34.06,64.82,_ink,2.0);
  p.l(29.94,30.82,34.06,35.18,_ink,2.0);
}

void _f_quad_parallel(_Pen p) {
  p.g(const[26.0,30.0,90.0,30.0,72.0,72.0,8.0,72.0],_ink,2.2,null,true);
}

void _f_quad_trap(_Pen p) {
  p.g(const[30.0,30.0,72.0,30.0,90.0,72.0,12.0,72.0],_ink,2.2,null,true);
}

void _f_quad_kite(_Pen p) {
  p.g(const[50.0,12.0,80.0,42.0,50.0,88.0,20.0,42.0],_ink,2.2,null,true);
  p.l(67.12,24.88,62.88,29.12,_ink,2.0);
  p.l(37.12,29.12,32.88,24.88,_ink,2.0);
  p.l(61.67,64.62,66.69,67.9,_ink,2.0);
  p.l(63.31,62.1,68.33,65.38,_ink,2.0);
  p.l(33.31,67.9,38.33,64.62,_ink,2.0);
  p.l(31.67,65.38,36.69,62.1,_ink,2.0);
}

void _f_quad_sum(_Pen p) {
  p.g(const[20.0,24.0,82.0,30.0,76.0,78.0,16.0,70.0],_ink,2.2,null,true);
  p.a(20.0,24.0,15.0,15.0,5.53,89.44,_accent,2.0,null,false);
  p.t('80°',35.03,42.07,8.5,_accent);
  p.a(82.0,30.0,15.0,15.0,97.13,88.4,_accent,2.0,null,false);
  p.t('95°',63.65,44.68,8.5,_accent);
  p.a(76.0,78.0,15.0,15.0,-172.41,89.53,_accent,2.0,null,false);
  p.t('85°',61.65,59.39,8.5,_accent);
  p.a(16.0,70.0,15.0,15.0,-85.03,92.62,_accent2,2.0,null,false);
  p.t('?',34.34,55.3,8.5,_accent2);
}

void _f_quad_diag(_Pen p) {
  p.g(const[16.0,30.0,84.0,30.0,84.0,70.0,16.0,70.0],_ink,2.2,null,true);
  p.l(16.0,30.0,84.0,70.0,_accent,2.4);
}

void _f_quad_perim(_Pen p) {
  p.g(const[12.0,36.0,74.0,36.0,74.0,64.0,12.0,64.0],_ink,2.2,null,true);
  p.t('8 cm',43.0,30.0,9.0,_accent2);
  p.t('3 cm',86.0,50.0,9.0,_accent2);
}

void _f_quad_sq_area(_Pen p) {
  p.g(const[24.0,28.0,66.0,28.0,66.0,72.0,24.0,72.0],_ink,2.2,null,true);
  p.t('7 cm',45.0,22.0,9.0,_accent2);
  p.t('7 cm',81.0,50.0,9.0,_accent2);
}

void _f_poly_pent(_Pen p) {
  p.g(const[50.0,19.0,81.38,41.8,69.4,78.7,30.6,78.7,18.62,41.8],_ink,2.2,null,true);
}

void _f_poly_hex(_Pen p) {
  p.g(const[50.0,19.0,78.58,35.5,78.58,68.5,50.0,85.0,21.42,68.5,21.42,35.5],_ink,2.2,null,true);
}

void _f_poly_hept(_Pen p) {
  p.g(const[50.0,19.0,75.8,31.42,82.17,59.34,64.32,81.73,35.68,81.73,17.83,59.34,24.2,31.42],_ink,2.2,null,true);
}

void _f_poly_oct(_Pen p) {
  p.g(const[50.0,19.0,73.33,28.67,83.0,52.0,73.33,75.33,50.0,85.0,26.67,75.33,17.0,52.0,26.67,28.67],_ink,2.2,null,true);
}

void _f_poly_tri_name(_Pen p) {
  p.g(const[50.0,19.0,78.58,68.5,21.42,68.5],_ink,2.2,null,true);
}

void _f_poly_irregular(_Pen p) {
  p.g(const[50.0,14.0,88.0,38.0,74.0,82.0,22.0,78.0,10.0,40.0],_ink,2.2,null,true);
}

void _f_cir_radius(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.2,null);
  p.e(50.0,50.0,2.0,2.0,_ink,0.0,_ink);
  p.l(50.0,50.0,84.0,50.0,_accent,2.8);
}

void _f_cir_diameter(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.2,null);
  p.e(50.0,50.0,2.0,2.0,_ink,0.0,_ink);
  p.l(16.0,50.0,84.0,50.0,_accent,2.8);
}

void _f_cir_chord(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.2,null);
  p.e(50.0,50.0,2.0,2.0,_ink,0.0,_ink);
  p.l(26.0,26.0,80.0,62.0,_accent,2.8);
}

void _f_cir_tangent(_Pen p) {
  p.e(50.0,50.0,30.0,30.0,_ink,2.2,null);
  p.e(50.0,50.0,2.0,2.0,_ink,0.0,_ink);
  p.l(12.0,80.0,90.0,80.0,_accent,2.8);
  p.e(50.0,80.0,2.6,2.6,_accent,0.0,_accent);
}

void _f_cir_arc(_Pen p) {
  p.e(50.0,50.0,32.0,32.0,_ink,1.6,null);
  p.a(50.0,50.0,32.0,32.0,-100.0,80.0,_accent,4.0,null,false);
}

void _f_cir_sector(_Pen p) {
  p.a(50.0,50.0,33.0,33.0,-90.0,95.0,_accent,2.2,_shade,true);
  p.e(50.0,50.0,33.0,33.0,_ink,2.2,null);
  p.e(50.0,50.0,2.0,2.0,_ink,0.0,_ink);
}

void _f_cir_segment(_Pen p) {
  p.e(50.0,50.0,33.0,33.0,_ink,2.2,null);
  p.a(50.0,50.0,33.0,33.0,-150.0,120.0,_accent,2.2,_shade,false);
  p.l(21.4,33.0,78.6,33.0,_accent,2.4);
}

void _f_cir_centre(_Pen p) {
  p.e(50.0,50.0,33.0,33.0,_ink,2.2,null);
  p.e(50.0,50.0,3.0,3.0,_accent,0.0,_accent);
}

void _f_cir_semi(_Pen p) {
  p.a(50.0,66.0,34.0,34.0,180.0,180.0,_ink,2.4,_shade,true);
  p.l(16.0,66.0,84.0,66.0,_ink,2.4);
}

void _f_cir_quadrant(_Pen p) {
  p.a(30.0,72.0,46.0,46.0,-90.0,90.0,_ink,2.4,_shade,true);
  p.l(30.0,72.0,30.0,26.0,_ink,2.4);
  p.l(30.0,72.0,76.0,72.0,_ink,2.4);
  p.g(const[38.0,72.0,38.0,64.0,30.0,64.0],_ink,1.8,null,false);
}

void _f_cir_circum(_Pen p) {
  p.e(50.0,50.0,32.0,32.0,_accent,4.0,null);
  p.e(50.0,50.0,2.0,2.0,_ink,0.0,_ink);
  p.l(50.0,50.0,52.6,50.0,_ink,1.6);
  p.l(54.6,50.0,57.2,50.0,_ink,1.6);
  p.l(59.2,50.0,61.8,50.0,_ink,1.6);
  p.l(63.8,50.0,66.4,50.0,_ink,1.6);
  p.l(68.4,50.0,71.0,50.0,_ink,1.6);
  p.l(73.0,50.0,75.6,50.0,_ink,1.6);
  p.l(77.6,50.0,80.2,50.0,_ink,1.6);
}

void _f_sol_cube(_Pen p) {
  p.g(const[22.0,34.0,68.0,34.0,68.0,80.0,22.0,80.0],_ink,2.2,null,true);
  p.l(22.0,34.0,36.0,23.0,_ink,2.2);
  p.l(68.0,34.0,82.0,23.0,_ink,2.2);
  p.l(68.0,80.0,82.0,69.0,_ink,2.2);
  p.l(36.0,23.0,82.0,23.0,_ink,2.2);
  p.l(82.0,23.0,82.0,69.0,_ink,2.2);
  p.l(22.0,80.0,24.04,78.39,_ink,1.2);
  p.l(25.62,77.16,27.66,75.55,_ink,1.2);
  p.l(29.23,74.32,31.28,72.71,_ink,1.2);
  p.l(32.85,71.47,34.9,69.87,_ink,1.2);
  p.l(36.0,69.0,36.0,66.4,_ink,1.2);
  p.l(36.0,64.4,36.0,61.8,_ink,1.2);
  p.l(36.0,59.8,36.0,57.2,_ink,1.2);
  p.l(36.0,55.2,36.0,52.6,_ink,1.2);
  p.l(36.0,50.6,36.0,48.0,_ink,1.2);
  p.l(36.0,46.0,36.0,43.4,_ink,1.2);
  p.l(36.0,41.4,36.0,38.8,_ink,1.2);
  p.l(36.0,36.8,36.0,34.2,_ink,1.2);
  p.l(36.0,32.2,36.0,29.6,_ink,1.2);
  p.l(36.0,27.6,36.0,25.0,_ink,1.2);
  p.l(36.0,69.0,38.6,69.0,_ink,1.2);
  p.l(40.6,69.0,43.2,69.0,_ink,1.2);
  p.l(45.2,69.0,47.8,69.0,_ink,1.2);
  p.l(49.8,69.0,52.4,69.0,_ink,1.2);
  p.l(54.4,69.0,57.0,69.0,_ink,1.2);
  p.l(59.0,69.0,61.6,69.0,_ink,1.2);
  p.l(63.6,69.0,66.2,69.0,_ink,1.2);
  p.l(68.2,69.0,70.8,69.0,_ink,1.2);
  p.l(72.8,69.0,75.4,69.0,_ink,1.2);
  p.l(77.4,69.0,80.0,69.0,_ink,1.2);
}

void _f_sol_cube_faces(_Pen p) {
  p.g(const[22.0,34.0,68.0,34.0,68.0,80.0,22.0,80.0],_ink,2.2,null,true);
  p.l(22.0,34.0,36.0,23.0,_ink,2.2);
  p.l(68.0,34.0,82.0,23.0,_ink,2.2);
  p.l(68.0,80.0,82.0,69.0,_ink,2.2);
  p.l(36.0,23.0,82.0,23.0,_ink,2.2);
  p.l(82.0,23.0,82.0,69.0,_ink,2.2);
  p.l(22.0,80.0,24.04,78.39,_ink,1.2);
  p.l(25.62,77.16,27.66,75.55,_ink,1.2);
  p.l(29.23,74.32,31.28,72.71,_ink,1.2);
  p.l(32.85,71.47,34.9,69.87,_ink,1.2);
  p.l(36.0,69.0,36.0,66.4,_ink,1.2);
  p.l(36.0,64.4,36.0,61.8,_ink,1.2);
  p.l(36.0,59.8,36.0,57.2,_ink,1.2);
  p.l(36.0,55.2,36.0,52.6,_ink,1.2);
  p.l(36.0,50.6,36.0,48.0,_ink,1.2);
  p.l(36.0,46.0,36.0,43.4,_ink,1.2);
  p.l(36.0,41.4,36.0,38.8,_ink,1.2);
  p.l(36.0,36.8,36.0,34.2,_ink,1.2);
  p.l(36.0,32.2,36.0,29.6,_ink,1.2);
  p.l(36.0,27.6,36.0,25.0,_ink,1.2);
  p.l(36.0,69.0,38.6,69.0,_ink,1.2);
  p.l(40.6,69.0,43.2,69.0,_ink,1.2);
  p.l(45.2,69.0,47.8,69.0,_ink,1.2);
  p.l(49.8,69.0,52.4,69.0,_ink,1.2);
  p.l(54.4,69.0,57.0,69.0,_ink,1.2);
  p.l(59.0,69.0,61.6,69.0,_ink,1.2);
  p.l(63.6,69.0,66.2,69.0,_ink,1.2);
  p.l(68.2,69.0,70.8,69.0,_ink,1.2);
  p.l(72.8,69.0,75.4,69.0,_ink,1.2);
  p.l(77.4,69.0,80.0,69.0,_ink,1.2);
}

void _f_sol_cube_edges(_Pen p) {
  p.g(const[22.0,34.0,68.0,34.0,68.0,80.0,22.0,80.0],_ink,2.2,null,true);
  p.l(22.0,34.0,36.0,23.0,_ink,2.2);
  p.l(68.0,34.0,82.0,23.0,_ink,2.2);
  p.l(68.0,80.0,82.0,69.0,_ink,2.2);
  p.l(36.0,23.0,82.0,23.0,_ink,2.2);
  p.l(82.0,23.0,82.0,69.0,_ink,2.2);
  p.l(22.0,80.0,24.04,78.39,_ink,1.2);
  p.l(25.62,77.16,27.66,75.55,_ink,1.2);
  p.l(29.23,74.32,31.28,72.71,_ink,1.2);
  p.l(32.85,71.47,34.9,69.87,_ink,1.2);
  p.l(36.0,69.0,36.0,66.4,_ink,1.2);
  p.l(36.0,64.4,36.0,61.8,_ink,1.2);
  p.l(36.0,59.8,36.0,57.2,_ink,1.2);
  p.l(36.0,55.2,36.0,52.6,_ink,1.2);
  p.l(36.0,50.6,36.0,48.0,_ink,1.2);
  p.l(36.0,46.0,36.0,43.4,_ink,1.2);
  p.l(36.0,41.4,36.0,38.8,_ink,1.2);
  p.l(36.0,36.8,36.0,34.2,_ink,1.2);
  p.l(36.0,32.2,36.0,29.6,_ink,1.2);
  p.l(36.0,27.6,36.0,25.0,_ink,1.2);
  p.l(36.0,69.0,38.6,69.0,_ink,1.2);
  p.l(40.6,69.0,43.2,69.0,_ink,1.2);
  p.l(45.2,69.0,47.8,69.0,_ink,1.2);
  p.l(49.8,69.0,52.4,69.0,_ink,1.2);
  p.l(54.4,69.0,57.0,69.0,_ink,1.2);
  p.l(59.0,69.0,61.6,69.0,_ink,1.2);
  p.l(63.6,69.0,66.2,69.0,_ink,1.2);
  p.l(68.2,69.0,70.8,69.0,_ink,1.2);
  p.l(72.8,69.0,75.4,69.0,_ink,1.2);
  p.l(77.4,69.0,80.0,69.0,_ink,1.2);
}

void _f_sol_cuboid(_Pen p) {
  p.g(const[14.0,42.0,72.0,42.0,72.0,74.0,14.0,74.0],_ink,2.2,null,true);
  p.l(14.0,42.0,28.0,31.0,_ink,2.2);
  p.l(72.0,42.0,86.0,31.0,_ink,2.2);
  p.l(72.0,74.0,86.0,63.0,_ink,2.2);
  p.l(28.0,31.0,86.0,31.0,_ink,2.2);
  p.l(86.0,31.0,86.0,63.0,_ink,2.2);
  p.l(14.0,74.0,16.04,72.39,_ink,1.2);
  p.l(17.62,71.16,19.66,69.55,_ink,1.2);
  p.l(21.23,68.32,23.28,66.71,_ink,1.2);
  p.l(24.85,65.47,26.9,63.87,_ink,1.2);
  p.l(28.0,63.0,28.0,60.4,_ink,1.2);
  p.l(28.0,58.4,28.0,55.8,_ink,1.2);
  p.l(28.0,53.8,28.0,51.2,_ink,1.2);
  p.l(28.0,49.2,28.0,46.6,_ink,1.2);
  p.l(28.0,44.6,28.0,42.0,_ink,1.2);
  p.l(28.0,40.0,28.0,37.4,_ink,1.2);
  p.l(28.0,35.4,28.0,32.8,_ink,1.2);
  p.l(28.0,63.0,30.6,63.0,_ink,1.2);
  p.l(32.6,63.0,35.2,63.0,_ink,1.2);
  p.l(37.2,63.0,39.8,63.0,_ink,1.2);
  p.l(41.8,63.0,44.4,63.0,_ink,1.2);
  p.l(46.4,63.0,49.0,63.0,_ink,1.2);
  p.l(51.0,63.0,53.6,63.0,_ink,1.2);
  p.l(55.6,63.0,58.2,63.0,_ink,1.2);
  p.l(60.2,63.0,62.8,63.0,_ink,1.2);
  p.l(64.8,63.0,67.4,63.0,_ink,1.2);
  p.l(69.4,63.0,72.0,63.0,_ink,1.2);
  p.l(74.0,63.0,76.6,63.0,_ink,1.2);
  p.l(78.6,63.0,81.2,63.0,_ink,1.2);
  p.l(83.2,63.0,85.8,63.0,_ink,1.2);
}

void _f_sol_cylinder(_Pen p) {
  p.a(50.0,30.0,26.0,9.0,180.0,180.0,_ink,2.2,null,false);
  p.a(50.0,30.0,26.0,9.0,0.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,18.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,36.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,54.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,72.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,90.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,108.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,126.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,144.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,162.0,9.9,_ink,1.2,null,false);
  p.l(24.0,30.0,24.0,72.0,_ink,2.2);
  p.l(76.0,30.0,76.0,72.0,_ink,2.2);
  p.a(50.0,72.0,26.0,9.0,0.0,180.0,_ink,2.2,null,false);
  p.a(50.0,72.0,26.0,9.0,180.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,198.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,216.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,234.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,252.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,270.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,288.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,306.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,324.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,342.0,9.9,_ink,1.2,null,false);
}

void _f_sol_cone(_Pen p) {
  p.l(50.0,20.0,24.0,70.0,_ink,2.2);
  p.l(50.0,20.0,76.0,70.0,_ink,2.2);
  p.a(50.0,70.0,26.0,9.0,0.0,180.0,_ink,2.2,null,false);
  p.a(50.0,70.0,26.0,9.0,180.0,9.9,_ink,1.2,null,false);
  p.a(50.0,70.0,26.0,9.0,198.0,9.9,_ink,1.2,null,false);
  p.a(50.0,70.0,26.0,9.0,216.0,9.9,_ink,1.2,null,false);
  p.a(50.0,70.0,26.0,9.0,234.0,9.9,_ink,1.2,null,false);
  p.a(50.0,70.0,26.0,9.0,252.0,9.9,_ink,1.2,null,false);
  p.a(50.0,70.0,26.0,9.0,270.0,9.9,_ink,1.2,null,false);
  p.a(50.0,70.0,26.0,9.0,288.0,9.9,_ink,1.2,null,false);
  p.a(50.0,70.0,26.0,9.0,306.0,9.9,_ink,1.2,null,false);
  p.a(50.0,70.0,26.0,9.0,324.0,9.9,_ink,1.2,null,false);
  p.a(50.0,70.0,26.0,9.0,342.0,9.9,_ink,1.2,null,false);
}

void _f_sol_sphere(_Pen p) {
  p.e(50.0,50.0,32.0,32.0,_ink,2.2,null);
  p.a(50.0,50.0,32.0,10.0,0.0,180.0,_ink,2.0,null,false);
  p.a(50.0,50.0,32.0,10.0,180.0,9.9,_ink,1.2,null,false);
  p.a(50.0,50.0,32.0,10.0,198.0,9.9,_ink,1.2,null,false);
  p.a(50.0,50.0,32.0,10.0,216.0,9.9,_ink,1.2,null,false);
  p.a(50.0,50.0,32.0,10.0,234.0,9.9,_ink,1.2,null,false);
  p.a(50.0,50.0,32.0,10.0,252.0,9.9,_ink,1.2,null,false);
  p.a(50.0,50.0,32.0,10.0,270.0,9.9,_ink,1.2,null,false);
  p.a(50.0,50.0,32.0,10.0,288.0,9.9,_ink,1.2,null,false);
  p.a(50.0,50.0,32.0,10.0,306.0,9.9,_ink,1.2,null,false);
  p.a(50.0,50.0,32.0,10.0,324.0,9.9,_ink,1.2,null,false);
  p.a(50.0,50.0,32.0,10.0,342.0,9.9,_ink,1.2,null,false);
}

void _f_sol_pyramid(_Pen p) {
  p.g(const[22.0,70.0,70.0,70.0,84.0,58.0,36.0,58.0],_ink,1.2,null,true);
  p.l(22.0,70.0,50.0,20.0,_ink,2.2);
  p.l(70.0,70.0,50.0,20.0,_ink,2.2);
  p.l(84.0,58.0,50.0,20.0,_ink,2.2);
  p.l(36.0,58.0,36.9,55.56,_ink,1.2);
  p.l(37.59,53.68,38.49,51.24,_ink,1.2);
  p.l(39.18,49.37,40.08,46.93,_ink,1.2);
  p.l(40.77,45.05,41.67,42.61,_ink,1.2);
  p.l(42.36,40.73,43.26,38.29,_ink,1.2);
  p.l(43.95,36.42,44.85,33.98,_ink,1.2);
  p.l(45.54,32.1,46.44,29.66,_ink,1.2);
  p.l(47.13,27.79,48.03,25.35,_ink,1.2);
  p.l(48.72,23.47,49.62,21.03,_ink,1.2);
  p.g(const[22.0,70.0,70.0,70.0,84.0,58.0],_ink,2.2,null,false);
}

void _f_sol_prism(_Pen p) {
  p.l(44.0,30.0,64.0,18.0,_ink,2.2);
  p.l(68.0,70.0,88.0,58.0,_ink,2.2);
  p.g(const[64.0,18.0,88.0,58.0],_ink,2.2,null,false);
  p.l(40.0,58.0,41.34,55.77,_ink,1.2);
  p.l(42.37,54.06,43.7,51.83,_ink,1.2);
  p.l(44.73,50.11,46.07,47.88,_ink,1.2);
  p.l(47.1,46.17,48.44,43.94,_ink,1.2);
  p.l(49.47,42.22,50.8,39.99,_ink,1.2);
  p.l(51.83,38.28,53.17,36.05,_ink,1.2);
  p.l(54.2,34.33,55.54,32.1,_ink,1.2);
  p.l(56.57,30.39,57.9,28.16,_ink,1.2);
  p.l(58.93,26.44,60.27,24.21,_ink,1.2);
  p.l(61.3,22.5,62.64,20.27,_ink,1.2);
  p.l(63.67,18.56,64.0,18.0,_ink,1.2);
  p.l(40.0,58.0,42.6,58.0,_ink,1.2);
  p.l(44.6,58.0,47.2,58.0,_ink,1.2);
  p.l(49.2,58.0,51.8,58.0,_ink,1.2);
  p.l(53.8,58.0,56.4,58.0,_ink,1.2);
  p.l(58.4,58.0,61.0,58.0,_ink,1.2);
  p.l(63.0,58.0,65.6,58.0,_ink,1.2);
  p.l(67.6,58.0,70.2,58.0,_ink,1.2);
  p.l(72.2,58.0,74.8,58.0,_ink,1.2);
  p.l(76.8,58.0,79.4,58.0,_ink,1.2);
  p.l(81.4,58.0,84.0,58.0,_ink,1.2);
  p.l(86.0,58.0,88.0,58.0,_ink,1.2);
  p.l(20.0,70.0,22.23,68.66,_ink,1.2);
  p.l(23.94,67.63,26.17,66.3,_ink,1.2);
  p.l(27.89,65.27,30.12,63.93,_ink,1.2);
  p.l(31.83,62.9,34.06,61.56,_ink,1.2);
  p.l(35.78,60.53,38.01,59.2,_ink,1.2);
  p.l(39.72,58.17,40.0,58.0,_ink,1.2);
  p.g(const[20.0,70.0,44.0,30.0,68.0,70.0],_ink,2.4,null,true);
}

void _f_sol_cyl_faces(_Pen p) {
  p.a(50.0,30.0,26.0,9.0,0.0,360.0,_accent,0.0,_shade,false);
  p.a(50.0,30.0,26.0,9.0,180.0,180.0,_ink,2.2,null,false);
  p.a(50.0,30.0,26.0,9.0,0.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,18.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,36.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,54.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,72.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,90.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,108.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,126.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,144.0,9.9,_ink,1.2,null,false);
  p.a(50.0,30.0,26.0,9.0,162.0,9.9,_ink,1.2,null,false);
  p.l(24.0,30.0,24.0,72.0,_ink,2.2);
  p.l(76.0,30.0,76.0,72.0,_ink,2.2);
  p.a(50.0,72.0,26.0,9.0,0.0,180.0,_ink,2.2,null,false);
  p.a(50.0,72.0,26.0,9.0,180.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,198.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,216.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,234.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,252.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,270.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,288.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,306.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,324.0,9.9,_ink,1.2,null,false);
  p.a(50.0,72.0,26.0,9.0,342.0,9.9,_ink,1.2,null,false);
}

void _f_line_parallel(_Pen p) {
  p.l(12.0,38.0,88.0,38.0,_ink,2.2);
  p.l(12.0,64.0,88.0,64.0,_ink,2.2);
  p.l(44.0,38.0,38.0,38.0,_accent,1.6);
  p.l(38.0,38.0,42.08,36.1,_accent,1.6);
  p.l(38.0,38.0,42.08,39.9,_accent,1.6);
  p.l(44.0,64.0,38.0,64.0,_accent,1.6);
  p.l(38.0,64.0,42.08,62.1,_accent,1.6);
  p.l(38.0,64.0,42.08,65.9,_accent,1.6);
}

void _f_line_perp(_Pen p) {
  p.l(14.0,66.0,86.0,66.0,_ink,2.2);
  p.l(50.0,18.0,50.0,86.0,_ink,2.2);
  p.g(const[58.0,66.0,58.0,58.0,50.0,58.0],_ink,1.8,null,false);
}

void _f_line_intersect(_Pen p) {
  p.l(14.0,22.0,86.0,78.0,_ink,2.2);
  p.l(14.0,78.0,86.0,22.0,_ink,2.2);
  p.e(50.0,50.0,3.0,3.0,_accent,0.0,_accent);
}

void _f_line_segment(_Pen p) {
  p.l(20.0,50.0,80.0,50.0,_ink,2.8);
  p.e(20.0,50.0,3.0,3.0,_ink,0.0,_ink);
  p.e(80.0,50.0,3.0,3.0,_ink,0.0,_ink);
  p.t('A',20.0,38.0,10.0,_ink);
  p.t('B',80.0,38.0,10.0,_ink);
}

void _f_line_ray(_Pen p) {
  p.e(18.0,50.0,3.0,3.0,_ink,0.0,_ink);
  p.l(18.0,50.0,88.0,50.0,_ink,2.6);
  p.l(88.0,50.0,83.92,51.9,_ink,2.6);
  p.l(88.0,50.0,83.92,48.1,_ink,2.6);
}

void _f_line_transversal(_Pen p) {
  p.l(10.0,36.0,90.0,36.0,_ink,2.2);
  p.l(10.0,68.0,90.0,68.0,_ink,2.2);
  p.l(44.0,36.0,38.0,36.0,_ink,1.4);
  p.l(38.0,36.0,42.08,34.1,_ink,1.4);
  p.l(38.0,36.0,42.08,37.9,_ink,1.4);
  p.l(44.0,68.0,38.0,68.0,_ink,1.4);
  p.l(38.0,68.0,42.08,66.1,_ink,1.4);
  p.l(38.0,68.0,42.08,69.9,_ink,1.4);
  p.l(28.0,20.0,72.0,84.0,_accent,2.6);
}

void _f_line_bisect(_Pen p) {
  p.l(16.0,56.0,84.0,56.0,_ink,2.6);
  p.l(33.0,53.0,33.0,59.0,_ink,2.0);
  p.l(67.0,53.0,67.0,59.0,_ink,2.0);
  p.l(50.0,22.0,50.0,24.6,_accent,2.2);
  p.l(50.0,26.6,50.0,29.2,_accent,2.2);
  p.l(50.0,31.2,50.0,33.8,_accent,2.2);
  p.l(50.0,35.8,50.0,38.4,_accent,2.2);
  p.l(50.0,40.4,50.0,43.0,_accent,2.2);
  p.l(50.0,45.0,50.0,47.6,_accent,2.2);
  p.l(50.0,49.6,50.0,52.2,_accent,2.2);
  p.l(50.0,54.2,50.0,56.8,_accent,2.2);
  p.l(50.0,58.8,50.0,61.4,_accent,2.2);
  p.l(50.0,63.4,50.0,66.0,_accent,2.2);
  p.l(50.0,68.0,50.0,70.6,_accent,2.2);
  p.l(50.0,72.6,50.0,75.2,_accent,2.2);
  p.l(50.0,77.2,50.0,79.8,_accent,2.2);
  p.l(50.0,81.8,50.0,84.4,_accent,2.2);
  p.l(50.0,86.4,50.0,88.0,_accent,2.2);
  p.g(const[57.0,56.0,57.0,49.0,50.0,49.0],_accent,1.8,null,false);
}

void _f_sym_square(_Pen p) {
  p.g(const[26.0,26.0,74.0,26.0,74.0,74.0,26.0,74.0],_ink,2.2,null,true);
  p.l(50.0,26.0,50.0,28.6,_accent,1.6);
  p.l(50.0,30.6,50.0,33.2,_accent,1.6);
  p.l(50.0,35.2,50.0,37.8,_accent,1.6);
  p.l(50.0,39.8,50.0,42.4,_accent,1.6);
  p.l(50.0,44.4,50.0,47.0,_accent,1.6);
  p.l(50.0,49.0,50.0,51.6,_accent,1.6);
  p.l(50.0,53.6,50.0,56.2,_accent,1.6);
  p.l(50.0,58.2,50.0,60.8,_accent,1.6);
  p.l(50.0,62.8,50.0,65.4,_accent,1.6);
  p.l(50.0,67.4,50.0,70.0,_accent,1.6);
  p.l(50.0,72.0,50.0,74.0,_accent,1.6);
  p.l(26.0,50.0,28.6,50.0,_accent,1.6);
  p.l(30.6,50.0,33.2,50.0,_accent,1.6);
  p.l(35.2,50.0,37.8,50.0,_accent,1.6);
  p.l(39.8,50.0,42.4,50.0,_accent,1.6);
  p.l(44.4,50.0,47.0,50.0,_accent,1.6);
  p.l(49.0,50.0,51.6,50.0,_accent,1.6);
  p.l(53.6,50.0,56.2,50.0,_accent,1.6);
  p.l(58.2,50.0,60.8,50.0,_accent,1.6);
  p.l(62.8,50.0,65.4,50.0,_accent,1.6);
  p.l(67.4,50.0,70.0,50.0,_accent,1.6);
  p.l(72.0,50.0,74.0,50.0,_accent,1.6);
  p.l(26.0,26.0,27.84,27.84,_accent,1.6);
  p.l(29.25,29.25,31.09,31.09,_accent,1.6);
  p.l(32.51,32.51,34.34,34.34,_accent,1.6);
  p.l(35.76,35.76,37.6,37.6,_accent,1.6);
  p.l(39.01,39.01,40.85,40.85,_accent,1.6);
  p.l(42.26,42.26,44.1,44.1,_accent,1.6);
  p.l(45.52,45.52,47.35,47.35,_accent,1.6);
  p.l(48.77,48.77,50.61,50.61,_accent,1.6);
  p.l(52.02,52.02,53.86,53.86,_accent,1.6);
  p.l(55.27,55.27,57.11,57.11,_accent,1.6);
  p.l(58.53,58.53,60.37,60.37,_accent,1.6);
  p.l(61.78,61.78,63.62,63.62,_accent,1.6);
  p.l(65.03,65.03,66.87,66.87,_accent,1.6);
  p.l(68.28,68.28,70.12,70.12,_accent,1.6);
  p.l(71.54,71.54,73.38,73.38,_accent,1.6);
  p.l(74.0,26.0,72.16,27.84,_accent,1.6);
  p.l(70.75,29.25,68.91,31.09,_accent,1.6);
  p.l(67.49,32.51,65.66,34.34,_accent,1.6);
  p.l(64.24,35.76,62.4,37.6,_accent,1.6);
  p.l(60.99,39.01,59.15,40.85,_accent,1.6);
  p.l(57.74,42.26,55.9,44.1,_accent,1.6);
  p.l(54.48,45.52,52.65,47.35,_accent,1.6);
  p.l(51.23,48.77,49.39,50.61,_accent,1.6);
  p.l(47.98,52.02,46.14,53.86,_accent,1.6);
  p.l(44.73,55.27,42.89,57.11,_accent,1.6);
  p.l(41.47,58.53,39.63,60.37,_accent,1.6);
  p.l(38.22,61.78,36.38,63.62,_accent,1.6);
  p.l(34.97,65.03,33.13,66.87,_accent,1.6);
  p.l(31.72,68.28,29.88,70.12,_accent,1.6);
  p.l(28.46,71.54,26.62,73.38,_accent,1.6);
}

void _f_sym_rect(_Pen p) {
  p.g(const[14.0,34.0,86.0,34.0,86.0,66.0,14.0,66.0],_ink,2.2,null,true);
  p.l(50.0,34.0,50.0,36.6,_accent,1.6);
  p.l(50.0,38.6,50.0,41.2,_accent,1.6);
  p.l(50.0,43.2,50.0,45.8,_accent,1.6);
  p.l(50.0,47.8,50.0,50.4,_accent,1.6);
  p.l(50.0,52.4,50.0,55.0,_accent,1.6);
  p.l(50.0,57.0,50.0,59.6,_accent,1.6);
  p.l(50.0,61.6,50.0,64.2,_accent,1.6);
  p.l(14.0,50.0,16.6,50.0,_accent,1.6);
  p.l(18.6,50.0,21.2,50.0,_accent,1.6);
  p.l(23.2,50.0,25.8,50.0,_accent,1.6);
  p.l(27.8,50.0,30.4,50.0,_accent,1.6);
  p.l(32.4,50.0,35.0,50.0,_accent,1.6);
  p.l(37.0,50.0,39.6,50.0,_accent,1.6);
  p.l(41.6,50.0,44.2,50.0,_accent,1.6);
  p.l(46.2,50.0,48.8,50.0,_accent,1.6);
  p.l(50.8,50.0,53.4,50.0,_accent,1.6);
  p.l(55.4,50.0,58.0,50.0,_accent,1.6);
  p.l(60.0,50.0,62.6,50.0,_accent,1.6);
  p.l(64.6,50.0,67.2,50.0,_accent,1.6);
  p.l(69.2,50.0,71.8,50.0,_accent,1.6);
  p.l(73.8,50.0,76.4,50.0,_accent,1.6);
  p.l(78.4,50.0,81.0,50.0,_accent,1.6);
  p.l(83.0,50.0,85.6,50.0,_accent,1.6);
}

void _f_sym_equi(_Pen p) {
  p.g(const[50.0,18.0,18.0,74.0,82.0,74.0],_ink,2.2,null,true);
  p.l(50.0,18.0,50.0,20.6,_accent,1.6);
  p.l(50.0,22.6,50.0,25.2,_accent,1.6);
  p.l(50.0,27.2,50.0,29.8,_accent,1.6);
  p.l(50.0,31.8,50.0,34.4,_accent,1.6);
  p.l(50.0,36.4,50.0,39.0,_accent,1.6);
  p.l(50.0,41.0,50.0,43.6,_accent,1.6);
  p.l(50.0,45.6,50.0,48.2,_accent,1.6);
  p.l(50.0,50.2,50.0,52.8,_accent,1.6);
  p.l(50.0,54.8,50.0,57.4,_accent,1.6);
  p.l(50.0,59.4,50.0,62.0,_accent,1.6);
  p.l(50.0,64.0,50.0,66.6,_accent,1.6);
  p.l(50.0,68.6,50.0,71.2,_accent,1.6);
  p.l(50.0,73.2,50.0,74.0,_accent,1.6);
  p.l(18.0,74.0,20.25,72.69,_accent,1.6);
  p.l(21.97,71.68,24.22,70.37,_accent,1.6);
  p.l(25.95,69.36,28.19,68.05,_accent,1.6);
  p.l(29.92,67.05,32.17,65.74,_accent,1.6);
  p.l(33.89,64.73,36.14,63.42,_accent,1.6);
  p.l(37.87,62.41,40.11,61.1,_accent,1.6);
  p.l(41.84,60.09,44.09,58.78,_accent,1.6);
  p.l(45.81,57.78,48.06,56.47,_accent,1.6);
  p.l(49.79,55.46,52.03,54.15,_accent,1.6);
  p.l(53.76,53.14,56.01,51.83,_accent,1.6);
  p.l(57.73,50.82,59.98,49.51,_accent,1.6);
  p.l(61.71,48.5,63.95,47.19,_accent,1.6);
  p.l(65.68,46.19,66.0,46.0,_accent,1.6);
  p.l(82.0,74.0,79.75,72.69,_accent,1.6);
  p.l(78.03,71.68,75.78,70.37,_accent,1.6);
  p.l(74.05,69.36,71.81,68.05,_accent,1.6);
  p.l(70.08,67.05,67.83,65.74,_accent,1.6);
  p.l(66.11,64.73,63.86,63.42,_accent,1.6);
  p.l(62.13,62.41,59.89,61.1,_accent,1.6);
  p.l(58.16,60.09,55.91,58.78,_accent,1.6);
  p.l(54.19,57.78,51.94,56.47,_accent,1.6);
  p.l(50.21,55.46,47.97,54.15,_accent,1.6);
  p.l(46.24,53.14,43.99,51.83,_accent,1.6);
  p.l(42.27,50.82,40.02,49.51,_accent,1.6);
  p.l(38.29,48.5,36.05,47.19,_accent,1.6);
  p.l(34.32,46.19,34.0,46.0,_accent,1.6);
}

void _f_sym_circle(_Pen p) {
  p.e(50.0,50.0,32.0,32.0,_ink,2.2,null);
  p.l(18.0,50.0,20.6,50.0,_accent,1.4);
  p.l(22.6,50.0,25.2,50.0,_accent,1.4);
  p.l(27.2,50.0,29.8,50.0,_accent,1.4);
  p.l(31.8,50.0,34.4,50.0,_accent,1.4);
  p.l(36.4,50.0,39.0,50.0,_accent,1.4);
  p.l(41.0,50.0,43.6,50.0,_accent,1.4);
  p.l(45.6,50.0,48.2,50.0,_accent,1.4);
  p.l(50.2,50.0,52.8,50.0,_accent,1.4);
  p.l(54.8,50.0,57.4,50.0,_accent,1.4);
  p.l(59.4,50.0,62.0,50.0,_accent,1.4);
  p.l(64.0,50.0,66.6,50.0,_accent,1.4);
  p.l(68.6,50.0,71.2,50.0,_accent,1.4);
  p.l(73.2,50.0,75.8,50.0,_accent,1.4);
  p.l(77.8,50.0,80.4,50.0,_accent,1.4);
  p.l(50.0,18.0,50.0,20.6,_accent,1.4);
  p.l(50.0,22.6,50.0,25.2,_accent,1.4);
  p.l(50.0,27.2,50.0,29.8,_accent,1.4);
  p.l(50.0,31.8,50.0,34.4,_accent,1.4);
  p.l(50.0,36.4,50.0,39.0,_accent,1.4);
  p.l(50.0,41.0,50.0,43.6,_accent,1.4);
  p.l(50.0,45.6,50.0,48.2,_accent,1.4);
  p.l(50.0,50.2,50.0,52.8,_accent,1.4);
  p.l(50.0,54.8,50.0,57.4,_accent,1.4);
  p.l(50.0,59.4,50.0,62.0,_accent,1.4);
  p.l(50.0,64.0,50.0,66.6,_accent,1.4);
  p.l(50.0,68.6,50.0,71.2,_accent,1.4);
  p.l(50.0,73.2,50.0,75.8,_accent,1.4);
  p.l(50.0,77.8,50.0,80.4,_accent,1.4);
  p.l(27.0,27.0,28.84,28.84,_accent,1.4);
  p.l(30.25,30.25,32.09,32.09,_accent,1.4);
  p.l(33.51,33.51,35.34,35.34,_accent,1.4);
  p.l(36.76,36.76,38.6,38.6,_accent,1.4);
  p.l(40.01,40.01,41.85,41.85,_accent,1.4);
  p.l(43.26,43.26,45.1,45.1,_accent,1.4);
  p.l(46.52,46.52,48.35,48.35,_accent,1.4);
  p.l(49.77,49.77,51.61,51.61,_accent,1.4);
  p.l(53.02,53.02,54.86,54.86,_accent,1.4);
  p.l(56.27,56.27,58.11,58.11,_accent,1.4);
  p.l(59.53,59.53,61.37,61.37,_accent,1.4);
  p.l(62.78,62.78,64.62,64.62,_accent,1.4);
  p.l(66.03,66.03,67.87,67.87,_accent,1.4);
  p.l(69.28,69.28,71.12,71.12,_accent,1.4);
  p.l(72.54,72.54,73.0,73.0,_accent,1.4);
  p.l(73.0,27.0,71.16,28.84,_accent,1.4);
  p.l(69.75,30.25,67.91,32.09,_accent,1.4);
  p.l(66.49,33.51,64.66,35.34,_accent,1.4);
  p.l(63.24,36.76,61.4,38.6,_accent,1.4);
  p.l(59.99,40.01,58.15,41.85,_accent,1.4);
  p.l(56.74,43.26,54.9,45.1,_accent,1.4);
  p.l(53.48,46.52,51.65,48.35,_accent,1.4);
  p.l(50.23,49.77,48.39,51.61,_accent,1.4);
  p.l(46.98,53.02,45.14,54.86,_accent,1.4);
  p.l(43.73,56.27,41.89,58.11,_accent,1.4);
  p.l(40.47,59.53,38.63,61.37,_accent,1.4);
  p.l(37.22,62.78,35.38,64.62,_accent,1.4);
  p.l(33.97,66.03,32.13,67.87,_accent,1.4);
  p.l(30.72,69.28,28.88,71.12,_accent,1.4);
  p.l(27.46,72.54,27.0,73.0,_accent,1.4);
}

void _f_sym_letter(_Pen p) {
  p.g(const[30.0,78.0,50.0,22.0,70.0,78.0],_ink,3.0,null,false);
  p.l(37.0,58.0,63.0,58.0,_ink,3.0);
  p.l(50.0,14.0,50.0,16.6,_accent,1.6);
  p.l(50.0,18.6,50.0,21.2,_accent,1.6);
  p.l(50.0,23.2,50.0,25.8,_accent,1.6);
  p.l(50.0,27.8,50.0,30.4,_accent,1.6);
  p.l(50.0,32.4,50.0,35.0,_accent,1.6);
  p.l(50.0,37.0,50.0,39.6,_accent,1.6);
  p.l(50.0,41.6,50.0,44.2,_accent,1.6);
  p.l(50.0,46.2,50.0,48.8,_accent,1.6);
  p.l(50.0,50.8,50.0,53.4,_accent,1.6);
  p.l(50.0,55.4,50.0,58.0,_accent,1.6);
  p.l(50.0,60.0,50.0,62.6,_accent,1.6);
  p.l(50.0,64.6,50.0,67.2,_accent,1.6);
  p.l(50.0,69.2,50.0,71.8,_accent,1.6);
  p.l(50.0,73.8,50.0,76.4,_accent,1.6);
  p.l(50.0,78.4,50.0,81.0,_accent,1.6);
  p.l(50.0,83.0,50.0,85.6,_accent,1.6);
}

void _f_sym_none(_Pen p) {
  p.g(const[8.0,38.0,34.0,38.0,34.0,64.0,8.0,64.0],_ink,2.2,null,true);
  p.e(52.0,51.0,14.0,14.0,_ink,2.2,null);
  p.g(const[70.0,64.0,92.0,64.0,86.0,38.0],_ink,2.2,null,true);
}

void _f_frac_half(_Pen p) {
  p.a(50.0,50.0,33.0,33.0,-90.0,180.0,_accent,2.2,_shade,true);
  p.e(50.0,50.0,33.0,33.0,_ink,2.4,null);
  p.l(50.0,50.0,50.0,17.0,_ink,1.6);
  p.l(50.0,50.0,50.0,83.0,_ink,1.6);
}

void _f_frac_quarter(_Pen p) {
  p.a(50.0,50.0,33.0,33.0,-90.0,90.0,_accent,2.2,_shade,true);
  p.e(50.0,50.0,33.0,33.0,_ink,2.4,null);
  p.l(50.0,50.0,50.0,17.0,_ink,1.6);
  p.l(50.0,50.0,83.0,50.0,_ink,1.6);
  p.l(50.0,50.0,50.0,83.0,_ink,1.6);
  p.l(50.0,50.0,17.0,50.0,_ink,1.6);
}

void _f_frac_threequarter(_Pen p) {
  p.a(50.0,50.0,33.0,33.0,-90.0,270.0,_accent,2.2,_shade,true);
  p.e(50.0,50.0,33.0,33.0,_ink,2.4,null);
  p.l(50.0,50.0,50.0,17.0,_ink,1.6);
  p.l(50.0,50.0,83.0,50.0,_ink,1.6);
  p.l(50.0,50.0,50.0,83.0,_ink,1.6);
  p.l(50.0,50.0,17.0,50.0,_ink,1.6);
}

void _f_frac_third(_Pen p) {
  p.a(50.0,50.0,33.0,33.0,-90.0,120.0,_accent,2.2,_shade,true);
  p.e(50.0,50.0,33.0,33.0,_ink,2.4,null);
  p.l(50.0,50.0,50.0,17.0,_ink,1.6);
  p.l(50.0,50.0,78.58,66.5,_ink,1.6);
  p.l(50.0,50.0,21.42,66.5,_ink,1.6);
}

void _f_frac_twothird(_Pen p) {
  p.a(50.0,50.0,33.0,33.0,-90.0,240.0,_accent,2.2,_shade,true);
  p.e(50.0,50.0,33.0,33.0,_ink,2.4,null);
  p.l(50.0,50.0,50.0,17.0,_ink,1.6);
  p.l(50.0,50.0,78.58,66.5,_ink,1.6);
  p.l(50.0,50.0,21.42,66.5,_ink,1.6);
}

void _f_frac_fifth(_Pen p) {
  p.a(50.0,50.0,33.0,33.0,-90.0,144.0,_accent,2.2,_shade,true);
  p.e(50.0,50.0,33.0,33.0,_ink,2.4,null);
  p.l(50.0,50.0,50.0,17.0,_ink,1.6);
  p.l(50.0,50.0,81.38,39.8,_ink,1.6);
  p.l(50.0,50.0,69.4,76.7,_ink,1.6);
  p.l(50.0,50.0,30.6,76.7,_ink,1.6);
  p.l(50.0,50.0,18.62,39.8,_ink,1.6);
}

void _f_frac_eighth(_Pen p) {
  p.a(50.0,50.0,33.0,33.0,-90.0,135.0,_accent,2.2,_shade,true);
  p.e(50.0,50.0,33.0,33.0,_ink,2.4,null);
  p.l(50.0,50.0,50.0,17.0,_ink,1.6);
  p.l(50.0,50.0,73.33,26.67,_ink,1.6);
  p.l(50.0,50.0,83.0,50.0,_ink,1.6);
  p.l(50.0,50.0,73.33,73.33,_ink,1.6);
  p.l(50.0,50.0,50.0,83.0,_ink,1.6);
  p.l(50.0,50.0,26.67,73.33,_ink,1.6);
  p.l(50.0,50.0,17.0,50.0,_ink,1.6);
  p.l(50.0,50.0,26.67,26.67,_ink,1.6);
}

void _f_frac_bar_half(_Pen p) {
  p.g(const[10.0,42.0,50.0,42.0,50.0,64.0,10.0,64.0],_accent,2.2,_shade,true);
  p.g(const[10.0,42.0,90.0,42.0,90.0,64.0,10.0,64.0],_ink,2.4,null,true);
  p.l(50.0,42.0,50.0,64.0,_ink,2.0);
}

void _f_frac_bar_quarter(_Pen p) {
  p.g(const[10.0,42.0,30.0,42.0,30.0,64.0,10.0,64.0],_accent,2.2,_shade,true);
  p.g(const[10.0,42.0,90.0,42.0,90.0,64.0,10.0,64.0],_ink,2.4,null,true);
  p.l(30.0,42.0,30.0,64.0,_ink,2.0);
  p.l(50.0,42.0,50.0,64.0,_ink,2.0);
  p.l(70.0,42.0,70.0,64.0,_ink,2.0);
}

void _f_frac_bar_threefifth(_Pen p) {
  p.g(const[10.0,42.0,58.0,42.0,58.0,64.0,10.0,64.0],_accent,2.2,_shade,true);
  p.g(const[10.0,42.0,90.0,42.0,90.0,64.0,10.0,64.0],_ink,2.4,null,true);
  p.l(26.0,42.0,26.0,64.0,_ink,2.0);
  p.l(42.0,42.0,42.0,64.0,_ink,2.0);
  p.l(58.0,42.0,58.0,64.0,_ink,2.0);
  p.l(74.0,42.0,74.0,64.0,_ink,2.0);
}

void _f_frac_equiv(_Pen p) {
  p.g(const[10.0,30.0,50.0,30.0,50.0,48.0,10.0,48.0],_accent,2.2,_shade,true);
  p.g(const[10.0,30.0,90.0,30.0,90.0,48.0,10.0,48.0],_ink,2.4,null,true);
  p.l(50.0,30.0,50.0,48.0,_ink,2.0);
  p.g(const[10.0,60.0,50.0,60.0,50.0,78.0,10.0,78.0],_accent,2.2,_shade,true);
  p.g(const[10.0,60.0,90.0,60.0,90.0,78.0,10.0,78.0],_ink,2.4,null,true);
  p.l(30.0,60.0,30.0,78.0,_ink,2.0);
  p.l(50.0,60.0,50.0,78.0,_ink,2.0);
  p.l(70.0,60.0,70.0,78.0,_ink,2.0);
}

void _f_frac_compare(_Pen p) {
  p.g(const[10.0,30.0,70.0,30.0,70.0,48.0,10.0,48.0],_accent,2.2,_shade,true);
  p.g(const[10.0,30.0,90.0,30.0,90.0,48.0,10.0,48.0],_ink,2.4,null,true);
  p.l(30.0,30.0,30.0,48.0,_ink,2.0);
  p.l(50.0,30.0,50.0,48.0,_ink,2.0);
  p.l(70.0,30.0,70.0,48.0,_ink,2.0);
  p.g(const[10.0,60.0,30.0,60.0,30.0,78.0,10.0,78.0],_accent,2.2,_shade,true);
  p.g(const[10.0,60.0,90.0,60.0,90.0,78.0,10.0,78.0],_ink,2.4,null,true);
  p.l(30.0,60.0,30.0,78.0,_ink,2.0);
  p.l(50.0,60.0,50.0,78.0,_ink,2.0);
  p.l(70.0,60.0,70.0,78.0,_ink,2.0);
}

void _f_grid_count(_Pen p) {
  p.g(const[22.0,30.0,36.0,30.0,36.0,44.0,22.0,44.0],_ink,1.5,null,true);
  p.g(const[36.0,30.0,50.0,30.0,50.0,44.0,36.0,44.0],_ink,1.5,null,true);
  p.g(const[50.0,30.0,64.0,30.0,64.0,44.0,50.0,44.0],_ink,1.5,null,true);
  p.g(const[64.0,30.0,78.0,30.0,78.0,44.0,64.0,44.0],_ink,1.5,null,true);
  p.g(const[22.0,44.0,36.0,44.0,36.0,58.0,22.0,58.0],_ink,1.5,null,true);
  p.g(const[36.0,44.0,50.0,44.0,50.0,58.0,36.0,58.0],_ink,1.5,null,true);
  p.g(const[50.0,44.0,64.0,44.0,64.0,58.0,50.0,58.0],_ink,1.5,null,true);
  p.g(const[64.0,44.0,78.0,44.0,78.0,58.0,64.0,58.0],_ink,1.5,null,true);
  p.g(const[22.0,58.0,36.0,58.0,36.0,72.0,22.0,72.0],_ink,1.5,null,true);
  p.g(const[36.0,58.0,50.0,58.0,50.0,72.0,36.0,72.0],_ink,1.5,null,true);
  p.g(const[50.0,58.0,64.0,58.0,64.0,72.0,50.0,72.0],_ink,1.5,null,true);
  p.g(const[64.0,58.0,78.0,58.0,78.0,72.0,64.0,72.0],_ink,1.5,null,true);
}

void _f_grid_area_rect(_Pen p) {
  p.g(const[22.0,30.0,36.0,30.0,36.0,44.0,22.0,44.0],_ink,1.5,_shade,true);
  p.g(const[36.0,30.0,50.0,30.0,50.0,44.0,36.0,44.0],_ink,1.5,_shade,true);
  p.g(const[50.0,30.0,64.0,30.0,64.0,44.0,50.0,44.0],_ink,1.5,_shade,true);
  p.g(const[64.0,30.0,78.0,30.0,78.0,44.0,64.0,44.0],_ink,1.5,_shade,true);
  p.g(const[22.0,44.0,36.0,44.0,36.0,58.0,22.0,58.0],_ink,1.5,_shade,true);
  p.g(const[36.0,44.0,50.0,44.0,50.0,58.0,36.0,58.0],_ink,1.5,_shade,true);
  p.g(const[50.0,44.0,64.0,44.0,64.0,58.0,50.0,58.0],_ink,1.5,_shade,true);
  p.g(const[64.0,44.0,78.0,44.0,78.0,58.0,64.0,58.0],_ink,1.5,_shade,true);
  p.g(const[22.0,58.0,36.0,58.0,36.0,72.0,22.0,72.0],_ink,1.5,_shade,true);
  p.g(const[36.0,58.0,50.0,58.0,50.0,72.0,36.0,72.0],_ink,1.5,_shade,true);
  p.g(const[50.0,58.0,64.0,58.0,64.0,72.0,50.0,72.0],_ink,1.5,_shade,true);
  p.g(const[64.0,58.0,78.0,58.0,78.0,72.0,64.0,72.0],_ink,1.5,_shade,true);
}

void _f_grid_perim(_Pen p) {
  p.g(const[22.0,30.0,36.0,30.0,36.0,44.0,22.0,44.0],_ink,1.5,_shade,true);
  p.g(const[36.0,30.0,50.0,30.0,50.0,44.0,36.0,44.0],_ink,1.5,_shade,true);
  p.g(const[50.0,30.0,64.0,30.0,64.0,44.0,50.0,44.0],_ink,1.5,_shade,true);
  p.g(const[64.0,30.0,78.0,30.0,78.0,44.0,64.0,44.0],_ink,1.5,_shade,true);
  p.g(const[22.0,44.0,36.0,44.0,36.0,58.0,22.0,58.0],_ink,1.5,_shade,true);
  p.g(const[36.0,44.0,50.0,44.0,50.0,58.0,36.0,58.0],_ink,1.5,_shade,true);
  p.g(const[50.0,44.0,64.0,44.0,64.0,58.0,50.0,58.0],_ink,1.5,_shade,true);
  p.g(const[64.0,44.0,78.0,44.0,78.0,58.0,64.0,58.0],_ink,1.5,_shade,true);
  p.g(const[22.0,58.0,36.0,58.0,36.0,72.0,22.0,72.0],_ink,1.5,_shade,true);
  p.g(const[36.0,58.0,50.0,58.0,50.0,72.0,36.0,72.0],_ink,1.5,_shade,true);
  p.g(const[50.0,58.0,64.0,58.0,64.0,72.0,50.0,72.0],_ink,1.5,_shade,true);
  p.g(const[64.0,58.0,78.0,58.0,78.0,72.0,64.0,72.0],_ink,1.5,_shade,true);
  p.g(const[22.0,30.0,78.0,30.0,78.0,72.0,22.0,72.0],_accent2,3.2,null,true);
}

void _f_grid_half_shaded(_Pen p) {
  p.g(const[22.0,22.0,36.0,22.0,36.0,36.0,22.0,36.0],_ink,1.5,_shade,true);
  p.g(const[36.0,22.0,50.0,22.0,50.0,36.0,36.0,36.0],_ink,1.5,null,true);
  p.g(const[50.0,22.0,64.0,22.0,64.0,36.0,50.0,36.0],_ink,1.5,_shade,true);
  p.g(const[64.0,22.0,78.0,22.0,78.0,36.0,64.0,36.0],_ink,1.5,null,true);
  p.g(const[22.0,36.0,36.0,36.0,36.0,50.0,22.0,50.0],_ink,1.5,null,true);
  p.g(const[36.0,36.0,50.0,36.0,50.0,50.0,36.0,50.0],_ink,1.5,_shade,true);
  p.g(const[50.0,36.0,64.0,36.0,64.0,50.0,50.0,50.0],_ink,1.5,null,true);
  p.g(const[64.0,36.0,78.0,36.0,78.0,50.0,64.0,50.0],_ink,1.5,_shade,true);
  p.g(const[22.0,50.0,36.0,50.0,36.0,64.0,22.0,64.0],_ink,1.5,_shade,true);
  p.g(const[36.0,50.0,50.0,50.0,50.0,64.0,36.0,64.0],_ink,1.5,null,true);
  p.g(const[50.0,50.0,64.0,50.0,64.0,64.0,50.0,64.0],_ink,1.5,_shade,true);
  p.g(const[64.0,50.0,78.0,50.0,78.0,64.0,64.0,64.0],_ink,1.5,null,true);
  p.g(const[22.0,64.0,36.0,64.0,36.0,78.0,22.0,78.0],_ink,1.5,null,true);
  p.g(const[36.0,64.0,50.0,64.0,50.0,78.0,36.0,78.0],_ink,1.5,_shade,true);
  p.g(const[50.0,64.0,64.0,64.0,64.0,78.0,50.0,78.0],_ink,1.5,null,true);
  p.g(const[64.0,64.0,78.0,64.0,78.0,78.0,64.0,78.0],_ink,1.5,_shade,true);
}

void _f_grid_lshape(_Pen p) {
  p.g(const[26.0,24.0,42.0,24.0,42.0,40.0,26.0,40.0],_ink,1.5,_shade,true);
  p.g(const[42.0,24.0,58.0,24.0,58.0,40.0,42.0,40.0],_ink,1.5,_shade,true);
  p.g(const[26.0,40.0,42.0,40.0,42.0,56.0,26.0,56.0],_ink,1.5,_shade,true);
  p.g(const[42.0,40.0,58.0,40.0,58.0,56.0,42.0,56.0],_ink,1.5,_shade,true);
  p.g(const[26.0,56.0,42.0,56.0,42.0,72.0,26.0,72.0],_ink,1.5,_shade,true);
  p.g(const[42.0,56.0,58.0,56.0,58.0,72.0,42.0,72.0],_ink,1.5,_shade,true);
  p.g(const[58.0,56.0,74.0,56.0,74.0,72.0,58.0,72.0],_ink,1.5,_shade,true);
  p.g(const[74.0,56.0,90.0,56.0,90.0,72.0,74.0,72.0],_ink,1.5,_shade,true);
}

void _f_grid_bigger(_Pen p) {
  p.g(const[8.0,34.0,23.0,34.0,23.0,49.0,8.0,49.0],_ink,1.5,_shade,true);
  p.g(const[23.0,34.0,38.0,34.0,38.0,49.0,23.0,49.0],_ink,1.5,_shade,true);
  p.g(const[8.0,49.0,23.0,49.0,23.0,64.0,8.0,64.0],_ink,1.5,_shade,true);
  p.g(const[23.0,49.0,38.0,49.0,38.0,64.0,23.0,64.0],_ink,1.5,_shade,true);
  p.g(const[56.0,34.0,71.0,34.0,71.0,49.0,56.0,49.0],_ink,1.5,_shade,true);
  p.g(const[71.0,34.0,86.0,34.0,86.0,49.0,71.0,49.0],_ink,1.5,_shade,true);
  p.g(const[86.0,34.0,101.0,34.0,101.0,49.0,86.0,49.0],_ink,1.5,_shade,true);
  p.g(const[56.0,49.0,71.0,49.0,71.0,64.0,56.0,64.0],_ink,1.5,_shade,true);
  p.g(const[71.0,49.0,86.0,49.0,86.0,64.0,71.0,64.0],_ink,1.5,_shade,true);
  p.g(const[86.0,49.0,101.0,49.0,101.0,64.0,86.0,64.0],_ink,1.5,_shade,true);
}

void _f_num_line_7(_Pen p) {
  p.l(8.0,52.0,94.0,52.0,_ink,2.4);
  p.l(94.0,52.0,89.92,53.9,_ink,2.4);
  p.l(94.0,52.0,89.92,50.1,_ink,2.4);
  p.l(12.0,46.0,12.0,58.0,_ink,2.2);
  p.t('0',12.0,68.0,9.0,_ink);
  p.l(19.6,48.0,19.6,56.0,_ink,1.5);
  p.l(27.2,46.0,27.2,58.0,_ink,2.2);
  p.t('2',27.2,68.0,9.0,_ink);
  p.l(34.8,48.0,34.8,56.0,_ink,1.5);
  p.l(42.4,46.0,42.4,58.0,_ink,2.2);
  p.t('4',42.4,68.0,9.0,_ink);
  p.l(50.0,48.0,50.0,56.0,_ink,1.5);
  p.l(57.6,46.0,57.6,58.0,_ink,2.2);
  p.t('6',57.6,68.0,9.0,_ink);
  p.l(65.2,48.0,65.2,56.0,_ink,1.5);
  p.l(72.8,46.0,72.8,58.0,_ink,2.2);
  p.t('8',72.8,68.0,9.0,_ink);
  p.l(80.4,48.0,80.4,56.0,_ink,1.5);
  p.l(88.0,46.0,88.0,58.0,_ink,2.2);
  p.t('10',88.0,68.0,9.0,_ink);
  p.e(65.2,52.0,3.4,3.4,_accent2,0.0,_accent2);
  p.t('?',65.2,39.0,11.0,_accent2);
}

void _f_num_line_3(_Pen p) {
  p.l(8.0,52.0,94.0,52.0,_ink,2.4);
  p.l(94.0,52.0,89.92,53.9,_ink,2.4);
  p.l(94.0,52.0,89.92,50.1,_ink,2.4);
  p.l(12.0,46.0,12.0,58.0,_ink,2.2);
  p.t('0',12.0,68.0,9.0,_ink);
  p.l(19.6,48.0,19.6,56.0,_ink,1.5);
  p.l(27.2,46.0,27.2,58.0,_ink,2.2);
  p.t('2',27.2,68.0,9.0,_ink);
  p.l(34.8,48.0,34.8,56.0,_ink,1.5);
  p.l(42.4,46.0,42.4,58.0,_ink,2.2);
  p.t('4',42.4,68.0,9.0,_ink);
  p.l(50.0,48.0,50.0,56.0,_ink,1.5);
  p.l(57.6,46.0,57.6,58.0,_ink,2.2);
  p.t('6',57.6,68.0,9.0,_ink);
  p.l(65.2,48.0,65.2,56.0,_ink,1.5);
  p.l(72.8,46.0,72.8,58.0,_ink,2.2);
  p.t('8',72.8,68.0,9.0,_ink);
  p.l(80.4,48.0,80.4,56.0,_ink,1.5);
  p.l(88.0,46.0,88.0,58.0,_ink,2.2);
  p.t('10',88.0,68.0,9.0,_ink);
  p.e(34.8,52.0,3.4,3.4,_accent2,0.0,_accent2);
  p.t('?',34.8,39.0,11.0,_accent2);
}

void _f_num_line_half(_Pen p) {
  p.l(8.0,52.0,94.0,52.0,_ink,2.4);
  p.l(94.0,52.0,89.92,53.9,_ink,2.4);
  p.l(94.0,52.0,89.92,50.1,_ink,2.4);
  p.l(12.0,46.0,12.0,58.0,_ink,2.2);
  p.t('0',12.0,68.0,9.0,_ink);
  p.l(19.6,48.0,19.6,56.0,_ink,1.5);
  p.l(27.2,46.0,27.2,58.0,_ink,2.2);
  p.t('1',27.2,68.0,9.0,_ink);
  p.l(34.8,48.0,34.8,56.0,_ink,1.5);
  p.l(42.4,46.0,42.4,58.0,_ink,2.2);
  p.t('2',42.4,68.0,9.0,_ink);
  p.l(50.0,48.0,50.0,56.0,_ink,1.5);
  p.l(57.6,46.0,57.6,58.0,_ink,2.2);
  p.t('3',57.6,68.0,9.0,_ink);
  p.l(65.2,48.0,65.2,56.0,_ink,1.5);
  p.l(72.8,46.0,72.8,58.0,_ink,2.2);
  p.t('4',72.8,68.0,9.0,_ink);
  p.l(80.4,48.0,80.4,56.0,_ink,1.5);
  p.l(88.0,46.0,88.0,58.0,_ink,2.2);
  p.t('5',88.0,68.0,9.0,_ink);
  p.e(50.0,52.0,3.4,3.4,_accent2,0.0,_accent2);
  p.t('?',50.0,39.0,11.0,_accent2);
}

void _f_num_line_neg(_Pen p) {
  p.l(8.0,52.0,94.0,52.0,_ink,2.4);
  p.l(94.0,52.0,89.92,53.9,_ink,2.4);
  p.l(94.0,52.0,89.92,50.1,_ink,2.4);
  p.l(12.0,46.0,12.0,58.0,_ink,2.2);
  p.t('-5',12.0,68.0,9.0,_ink);
  p.l(19.6,48.0,19.6,56.0,_ink,1.5);
  p.l(27.2,46.0,27.2,58.0,_ink,2.2);
  p.t('-3',27.2,68.0,9.0,_ink);
  p.l(34.8,48.0,34.8,56.0,_ink,1.5);
  p.l(42.4,46.0,42.4,58.0,_ink,2.2);
  p.t('-1',42.4,68.0,9.0,_ink);
  p.l(50.0,48.0,50.0,56.0,_ink,1.5);
  p.l(57.6,46.0,57.6,58.0,_ink,2.2);
  p.t('1',57.6,68.0,9.0,_ink);
  p.l(65.2,48.0,65.2,56.0,_ink,1.5);
  p.l(72.8,46.0,72.8,58.0,_ink,2.2);
  p.t('3',72.8,68.0,9.0,_ink);
  p.l(80.4,48.0,80.4,56.0,_ink,1.5);
  p.l(88.0,46.0,88.0,58.0,_ink,2.2);
  p.t('5',88.0,68.0,9.0,_ink);
  p.e(34.8,52.0,3.4,3.4,_accent2,0.0,_accent2);
  p.t('?',34.8,39.0,11.0,_accent2);
}

void _f_scale_ruler(_Pen p) {
  p.g(const[6.0,56.0,92.0,56.0,92.0,74.0,6.0,74.0],_ink,2.4,_paper,true);
  p.l(12.0,56.0,12.0,66.0,_ink,2.2);
  p.t('0',12.0,70.0,7.5,_ink);
  p.l(19.2,56.0,19.2,62.0,_ink,1.4);
  p.l(26.4,56.0,26.4,62.0,_ink,1.4);
  p.l(33.6,56.0,33.6,62.0,_ink,1.4);
  p.l(40.8,56.0,40.8,62.0,_ink,1.4);
  p.l(48.0,56.0,48.0,66.0,_ink,2.2);
  p.t('5',48.0,70.0,7.5,_ink);
  p.l(55.2,56.0,55.2,62.0,_ink,1.4);
  p.l(62.4,56.0,62.4,62.0,_ink,1.4);
  p.l(69.6,56.0,69.6,62.0,_ink,1.4);
  p.l(76.8,56.0,76.8,62.0,_ink,1.4);
  p.l(84.0,56.0,84.0,66.0,_ink,2.2);
  p.t('10',84.0,70.0,7.5,_ink);
  p.g(const[12.0,34.0,48.0,34.0,48.0,47.0,12.0,47.0],_accent,2.2,_shade,true);
  p.g(const[48.0,34.0,55.2,40.5,48.0,47.0],_accent,2.0,_shade,true);
  p.l(12.0,34.0,12.0,36.6,_accent2,1.2);
  p.l(12.0,38.6,12.0,41.2,_accent2,1.2);
  p.l(12.0,43.2,12.0,45.8,_accent2,1.2);
  p.l(12.0,47.8,12.0,50.4,_accent2,1.2);
  p.l(12.0,52.4,12.0,55.0,_accent2,1.2);
  p.l(55.2,40.5,55.2,43.1,_accent2,1.2);
  p.l(55.2,45.1,55.2,47.7,_accent2,1.2);
  p.l(55.2,49.7,55.2,52.3,_accent2,1.2);
  p.l(55.2,54.3,55.2,56.0,_accent2,1.2);
}

void _f_scale_ruler2(_Pen p) {
  p.g(const[6.0,56.0,92.0,56.0,92.0,74.0,6.0,74.0],_ink,2.4,_paper,true);
  p.l(12.0,56.0,12.0,66.0,_ink,2.2);
  p.t('0',12.0,70.0,7.5,_ink);
  p.l(19.2,56.0,19.2,62.0,_ink,1.4);
  p.l(26.4,56.0,26.4,62.0,_ink,1.4);
  p.l(33.6,56.0,33.6,62.0,_ink,1.4);
  p.l(40.8,56.0,40.8,62.0,_ink,1.4);
  p.l(48.0,56.0,48.0,66.0,_ink,2.2);
  p.t('5',48.0,70.0,7.5,_ink);
  p.l(55.2,56.0,55.2,62.0,_ink,1.4);
  p.l(62.4,56.0,62.4,62.0,_ink,1.4);
  p.l(69.6,56.0,69.6,62.0,_ink,1.4);
  p.l(76.8,56.0,76.8,62.0,_ink,1.4);
  p.l(84.0,56.0,84.0,66.0,_ink,2.2);
  p.t('10',84.0,70.0,7.5,_ink);
  p.g(const[12.0,34.0,76.8,34.0,76.8,47.0,12.0,47.0],_accent,2.2,_shade,true);
  p.l(12.0,34.0,12.0,36.6,_accent2,1.2);
  p.l(12.0,38.6,12.0,41.2,_accent2,1.2);
  p.l(12.0,43.2,12.0,45.8,_accent2,1.2);
  p.l(12.0,47.8,12.0,50.4,_accent2,1.2);
  p.l(12.0,52.4,12.0,55.0,_accent2,1.2);
  p.l(76.8,34.0,76.8,36.6,_accent2,1.2);
  p.l(76.8,38.6,76.8,41.2,_accent2,1.2);
  p.l(76.8,43.2,76.8,45.8,_accent2,1.2);
  p.l(76.8,47.8,76.8,50.4,_accent2,1.2);
  p.l(76.8,52.4,76.8,55.0,_accent2,1.2);
}

void _f_scale_thermo(_Pen p) {
  p.g(const[44.0,14.0,56.0,14.0,56.0,76.0,44.0,76.0],_ink,2.4,null,true);
  p.e(50.0,82.0,9.0,9.0,_ink,2.4,_shade2);
  p.g(const[46.0,46.0,54.0,46.0,54.0,76.0,46.0,76.0],_shade2,0.0,_shade2,true);
  p.l(44.0,14.0,56.0,14.0,_ink,2.0);
  p.t('50',36.0,18.0,8.0,_ink);
  p.t('40',36.0,32.0,8.0,_ink);
  p.t('30',36.0,46.0,8.0,_ink);
  p.t('20',36.0,60.0,8.0,_ink);
  p.t('10',36.0,74.0,8.0,_ink);
  p.l(56.0,18.0,62.0,18.0,_ink,1.4);
  p.l(56.0,32.0,62.0,32.0,_ink,1.4);
  p.l(56.0,46.0,66.0,46.0,_accent2,2.4);
  p.l(56.0,60.0,62.0,60.0,_ink,1.4);
  p.l(56.0,74.0,62.0,74.0,_ink,1.4);
}

void _f_scale_balance(_Pen p) {
  p.l(14.0,70.0,86.0,46.0,_ink,3.0);
  p.g(const[50.0,58.0,42.0,84.0,58.0,84.0],_ink,2.4,null,true);
  p.g(const[12.0,51.0,32.0,51.0,32.0,67.0,12.0,67.0],_accent,2.2,_shade,true);
  p.g(const[70.0,37.0,86.0,37.0,86.0,49.0,70.0,49.0],_accent,2.2,_shade,true);
}

void _f_scale_protractor(_Pen p) {
  p.a(50.0,70.0,38.0,38.0,180.0,180.0,_ink,2.4,_paper,false);
  p.l(12.0,70.0,88.0,70.0,_ink,2.4);
  p.l(50.0,70.0,88.0,70.0,_accent,2.8);
  p.l(50.0,70.0,69.0,37.0,_accent,2.8);
  p.a(50.0,70.0,18.0,18.0,-60.07,60.07,_accent2,2.0,null,false);
  p.t('?',72.94,56.74,8.5,_accent2);
  p.t('0',84.0,62.0,7.5,_ink);
  p.t('90',50.0,27.0,7.5,_ink);
  p.t('180',19.0,62.0,7.5,_ink);
}

void _f_bar_tallest(_Pen p) {
  p.l(11.0,76.0,94.0,76.0,_ink,2.4);
  p.l(11.0,76.0,11.0,18.0,_ink,2.4);
  p.g(const[16.0,45.14,29.0,45.14,29.0,76.0,16.0,76.0],_accent,1.8,_shade,true);
  p.t('Asha',22.5,87.0,7.0,_ink);
  p.t('4',22.5,39.14,8.5,_accent);
  p.g(const[35.0,22.0,48.0,22.0,48.0,76.0,35.0,76.0],_accent,1.8,_shade,true);
  p.t('Ravi',41.5,87.0,7.0,_ink);
  p.t('7',41.5,16.0,8.5,_accent);
  p.g(const[54.0,52.86,67.0,52.86,67.0,76.0,54.0,76.0],_accent,1.8,_shade,true);
  p.t('Jai',60.5,87.0,7.0,_ink);
  p.t('3',60.5,46.86,8.5,_accent);
  p.g(const[73.0,37.43,86.0,37.43,86.0,76.0,73.0,76.0],_accent,1.8,_shade,true);
  p.t('Meera',79.5,87.0,7.0,_ink);
  p.t('5',79.5,31.43,8.5,_accent);
}

void _f_bar_total(_Pen p) {
  p.l(11.0,76.0,94.0,76.0,_ink,2.4);
  p.l(11.0,76.0,11.0,18.0,_ink,2.4);
  p.g(const[16.0,46.0,29.0,46.0,29.0,76.0,16.0,76.0],_accent,1.8,_shade,true);
  p.t('1st',22.5,87.0,7.0,_ink);
  p.t('5',22.5,40.0,8.5,_accent);
  p.g(const[35.0,22.0,48.0,22.0,48.0,76.0,35.0,76.0],_accent,1.8,_shade,true);
  p.t('2nd',41.5,87.0,7.0,_ink);
  p.t('9',41.5,16.0,8.5,_accent);
  p.g(const[54.0,52.0,67.0,52.0,67.0,76.0,54.0,76.0],_accent,1.8,_shade,true);
  p.t('3rd',60.5,87.0,7.0,_ink);
  p.t('4',60.5,46.0,8.5,_accent);
  p.g(const[73.0,28.0,86.0,28.0,86.0,76.0,73.0,76.0],_accent,1.8,_shade,true);
  p.t('4th',79.5,87.0,7.0,_ink);
  p.t('8',79.5,22.0,8.5,_accent);
}

void _f_bar_diff(_Pen p) {
  p.l(11.0,76.0,94.0,76.0,_ink,2.4);
  p.l(11.0,76.0,11.0,18.0,_ink,2.4);
  p.g(const[16.0,43.6,29.0,43.6,29.0,76.0,16.0,76.0],_accent,1.8,_shade,true);
  p.t('Hari',22.5,87.0,7.0,_ink);
  p.t('6',22.5,37.6,8.5,_accent);
  p.g(const[35.0,22.0,48.0,22.0,48.0,76.0,35.0,76.0],_accent,1.8,_shade,true);
  p.t('Sita',41.5,87.0,7.0,_ink);
  p.t('10',41.5,16.0,8.5,_accent);
}

void _f_bar_fewest(_Pen p) {
  p.l(11.0,76.0,94.0,76.0,_ink,2.4);
  p.l(11.0,76.0,11.0,18.0,_ink,2.4);
  p.g(const[16.0,35.5,29.0,35.5,29.0,76.0,16.0,76.0],_accent,1.8,_shade,true);
  p.t('1st',22.5,87.0,7.0,_ink);
  p.t('6',22.5,29.5,8.5,_accent);
  p.g(const[35.0,22.0,48.0,22.0,48.0,76.0,35.0,76.0],_accent,1.8,_shade,true);
  p.t('2nd',41.5,87.0,7.0,_ink);
  p.t('8',41.5,16.0,8.5,_accent);
  p.g(const[54.0,55.75,67.0,55.75,67.0,76.0,54.0,76.0],_accent,1.8,_shade,true);
  p.t('3rd',60.5,87.0,7.0,_ink);
  p.t('3',60.5,49.75,8.5,_accent);
  p.g(const[73.0,28.75,86.0,28.75,86.0,76.0,73.0,76.0],_accent,1.8,_shade,true);
  p.t('4th',79.5,87.0,7.0,_ink);
  p.t('7',79.5,22.75,8.5,_accent);
}

void _f_chart_pie_biggest(_Pen p) {
  p.a(50.0,50.0,21.0,21.0,-90.0,160.0,_accent,1.8,_shade,true);
  p.t('Sleep',81.51,44.62,8.0,_ink);
  p.a(50.0,50.0,21.0,21.0,70.0,110.0,_accent,1.8,_shade2,true);
  p.t('Work',31.65,75.39,8.0,_ink);
  p.a(50.0,50.0,21.0,21.0,180.0,55.0,_accent,1.8,_shade3,true);
  p.t('Eat',21.62,35.69,8.0,_ink);
  p.a(50.0,50.0,21.0,21.0,235.0,35.0,_accent,1.8,_white,true);
  p.t('Rest',40.38,20.43,8.0,_ink);
  p.e(50.0,50.0,21.0,21.0,_ink,2.4,null);
}

void _f_chart_tally(_Pen p) {
  p.t('Votes',50.0,26.0,10.0,_ink);
  p.l(18.0,40.0,18.0,64.0,_ink,2.6);
  p.l(23.0,40.0,23.0,64.0,_ink,2.6);
  p.l(28.0,40.0,28.0,64.0,_ink,2.6);
  p.l(33.0,40.0,33.0,64.0,_ink,2.6);
  p.l(16.0,62.0,35.0,42.0,_accent,2.6);
  p.l(45.0,40.0,45.0,64.0,_ink,2.6);
  p.l(50.0,40.0,50.0,64.0,_ink,2.6);
  p.l(55.0,40.0,55.0,64.0,_ink,2.6);
  p.l(60.0,40.0,60.0,64.0,_ink,2.6);
  p.l(43.0,62.0,62.0,42.0,_accent,2.6);
  p.l(72.0,40.0,72.0,64.0,_ink,2.6);
  p.l(77.0,40.0,77.0,64.0,_ink,2.6);
}

void _f_chart_picto(_Pen p) {
  p.t('Cricket',22.0,34.0,9.0,_ink);
  p.e(52.0,34.0,6.0,6.0,_accent,2.2,_shade);
  p.e(68.0,34.0,6.0,6.0,_accent,2.2,_shade);
  p.e(84.0,34.0,6.0,6.0,_accent,2.2,_shade);
  p.t('Hockey',22.0,60.0,9.0,_ink);
  p.e(52.0,60.0,6.0,6.0,_accent,2.2,_shade);
  p.e(68.0,60.0,6.0,6.0,_accent,2.2,_shade);
  p.t('= 2 children',52.0,82.0,7.5,_accent2);
}

void _f_chart_line_rising(_Pen p) {
  p.l(16.0,76.0,92.0,76.0,_ink,2.4);
  p.l(16.0,76.0,16.0,20.0,_ink,2.4);
  p.g(const[22.0,70.0,42.0,58.0,62.0,42.0,84.0,26.0],_accent,3.0,null,false);
  p.e(22.0,70.0,2.6,2.6,_accent,0.0,_accent);
  p.e(42.0,58.0,2.6,2.6,_accent,0.0,_accent);
  p.e(62.0,42.0,2.6,2.6,_accent,0.0,_accent);
  p.e(84.0,26.0,2.6,2.6,_accent,0.0,_accent);
  p.t('weeks',56.0,88.0,8.0,_ink);
  p.t('height',30.0,14.0,8.0,_ink);
}

void _f_dice_pips(_Pen p) {
  p.g(const[30.0,30.0,70.0,30.0,70.0,70.0,30.0,70.0],_ink,2.4,_paper,true);
  p.e(40.0,40.0,3.4,3.4,_ink,0.0,_ink);
  p.e(60.0,40.0,3.4,3.4,_ink,0.0,_ink);
  p.e(50.0,50.0,3.4,3.4,_ink,0.0,_ink);
  p.e(40.0,60.0,3.4,3.4,_ink,0.0,_ink);
  p.e(60.0,60.0,3.4,3.4,_ink,0.0,_ink);
}

void _f_dice_total(_Pen p) {
  p.g(const[10.0,34.0,44.0,34.0,44.0,68.0,10.0,68.0],_ink,2.4,_paper,true);
  p.e(18.5,42.5,2.89,2.89,_ink,0.0,_ink);
  p.e(35.5,42.5,2.89,2.89,_ink,0.0,_ink);
  p.e(18.5,59.5,2.89,2.89,_ink,0.0,_ink);
  p.e(35.5,59.5,2.89,2.89,_ink,0.0,_ink);
  p.g(const[56.0,34.0,90.0,34.0,90.0,68.0,56.0,68.0],_ink,2.4,_paper,true);
  p.e(64.5,42.5,2.89,2.89,_ink,0.0,_ink);
  p.e(81.5,42.5,2.89,2.89,_ink,0.0,_ink);
  p.e(73.0,51.0,2.89,2.89,_ink,0.0,_ink);
  p.e(64.5,59.5,2.89,2.89,_ink,0.0,_ink);
  p.e(81.5,59.5,2.89,2.89,_ink,0.0,_ink);
}

void _f_dice_opposite(_Pen p) {
  p.g(const[30.0,30.0,70.0,30.0,70.0,70.0,30.0,70.0],_ink,2.4,_paper,true);
  p.e(40.0,40.0,3.4,3.4,_ink,0.0,_ink);
  p.e(60.0,60.0,3.4,3.4,_ink,0.0,_ink);
}

void _f_domino(_Pen p) {
  p.g(const[18.0,34.0,82.0,34.0,82.0,66.0,18.0,66.0],_ink,2.4,_paper,true);
  p.l(50.0,34.0,50.0,66.0,_ink,2.4);
  p.e(27.0,42.0,2.6,2.6,_ink,0.0,_ink);
  p.e(41.0,42.0,2.6,2.6,_ink,0.0,_ink);
  p.e(27.0,58.0,2.6,2.6,_ink,0.0,_ink);
  p.e(41.0,58.0,2.6,2.6,_ink,0.0,_ink);
  p.e(59.0,42.0,2.6,2.6,_ink,0.0,_ink);
  p.e(73.0,58.0,2.6,2.6,_ink,0.0,_ink);
  p.e(66.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_pat_dots_next(_Pen p) {
  p.e(12.0,72.0,2.8,2.8,_ink,0.0,_ink);
  p.e(33.0,62.0,2.8,2.8,_ink,0.0,_ink);
  p.e(27.0,74.0,2.8,2.8,_ink,0.0,_ink);
  p.e(39.0,74.0,2.8,2.8,_ink,0.0,_ink);
  p.e(64.0,50.0,2.8,2.8,_ink,0.0,_ink);
  p.e(58.0,62.0,2.8,2.8,_ink,0.0,_ink);
  p.e(70.0,62.0,2.8,2.8,_ink,0.0,_ink);
  p.e(52.0,74.0,2.8,2.8,_ink,0.0,_ink);
  p.e(64.0,74.0,2.8,2.8,_ink,0.0,_ink);
  p.e(76.0,74.0,2.8,2.8,_ink,0.0,_ink);
  p.t('1',12.0,88.0,9.0,_ink);
  p.t('3',33.0,88.0,9.0,_ink);
  p.t('6',64.0,88.0,9.0,_ink);
  p.t('?',93.0,70.0,14.0,_accent2);
}

void _f_pat_squares(_Pen p) {
  p.g(const[8.0,44.0,21.0,44.0,21.0,57.0,8.0,57.0],_ink,1.5,null,true);
  p.g(const[28.0,44.0,41.0,44.0,41.0,57.0,28.0,57.0],_ink,1.5,null,true);
  p.g(const[41.0,44.0,54.0,44.0,54.0,57.0,41.0,57.0],_ink,1.5,null,true);
  p.g(const[60.0,44.0,73.0,44.0,73.0,57.0,60.0,57.0],_ink,1.5,null,true);
  p.g(const[73.0,44.0,86.0,44.0,86.0,57.0,73.0,57.0],_ink,1.5,null,true);
  p.g(const[86.0,44.0,99.0,44.0,99.0,57.0,86.0,57.0],_ink,1.5,null,true);
  p.t('?',92.0,52.0,14.0,_accent2);
}

void _f_pat_shapes_next(_Pen p) {
  p.e(14.0,50.0,8.0,8.0,_ink,2.2,null);
  p.g(const[30.0,42.0,46.0,42.0,46.0,58.0,30.0,58.0],_ink,2.2,null,true);
  p.g(const[58.0,58.0,74.0,58.0,66.0,42.0],_ink,2.2,null,true);
  p.a(88.0,50.0,8.0,8.0,0.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,18.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,36.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,54.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,72.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,90.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,108.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,126.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,144.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,162.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,180.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,198.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,216.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,234.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,252.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,270.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,288.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,306.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,324.0,9.9,_accent,1.4,null,false);
  p.a(88.0,50.0,8.0,8.0,342.0,9.9,_accent,1.4,null,false);
  p.t('?',88.0,50.0,12.0,_accent2);
}

void _f_pat_odd_one(_Pen p) {
  p.g(const[6.0,40.0,26.0,40.0,26.0,60.0,6.0,60.0],_ink,2.2,null,true);
  p.g(const[32.0,62.0,52.0,62.0,42.0,40.0],_ink,2.2,null,true);
  p.g(const[58.0,44.0,82.0,44.0,82.0,58.0,58.0,58.0],_ink,2.2,null,true);
  p.g(const[92.0,38.0,99.0,51.0,92.0,64.0,85.0,51.0],_ink,2.2,null,true);
}

void _f_pat_matchstick(_Pen p) {
  p.g(const[20.0,40.0,40.0,40.0,40.0,60.0,20.0,60.0],_ink,1.5,null,true);
  p.g(const[40.0,40.0,60.0,40.0,60.0,60.0,40.0,60.0],_ink,1.5,null,true);
  p.g(const[60.0,40.0,80.0,40.0,80.0,60.0,60.0,60.0],_ink,1.5,null,true);
  p.t('?',50.0,76.0,12.0,_accent2);
}

void _f_pat_shaded_next(_Pen p) {
  p.g(const[14.0,22.0,31.0,22.0,31.0,39.0,14.0,39.0],_ink,1.5,_shade,true);
  p.g(const[31.0,22.0,48.0,22.0,48.0,39.0,31.0,39.0],_ink,1.5,null,true);
  p.g(const[48.0,22.0,65.0,22.0,65.0,39.0,48.0,39.0],_ink,1.5,null,true);
  p.g(const[65.0,22.0,82.0,22.0,82.0,39.0,65.0,39.0],_ink,1.5,null,true);
  p.g(const[14.0,44.0,31.0,44.0,31.0,61.0,14.0,61.0],_ink,1.5,null,true);
  p.g(const[31.0,44.0,48.0,44.0,48.0,61.0,31.0,61.0],_ink,1.5,_shade,true);
  p.g(const[48.0,44.0,65.0,44.0,65.0,61.0,48.0,61.0],_ink,1.5,null,true);
  p.g(const[65.0,44.0,82.0,44.0,82.0,61.0,65.0,61.0],_ink,1.5,null,true);
  p.g(const[14.0,66.0,31.0,66.0,31.0,83.0,14.0,83.0],_ink,1.5,null,true);
  p.g(const[31.0,66.0,48.0,66.0,48.0,83.0,31.0,83.0],_ink,1.5,null,true);
  p.g(const[48.0,66.0,65.0,66.0,65.0,83.0,48.0,83.0],_ink,1.5,_shade,true);
  p.g(const[65.0,66.0,82.0,66.0,82.0,83.0,65.0,83.0],_ink,1.5,null,true);
}

void _f_pat_number_pyr(_Pen p) {
  p.g(const[38.0,24.0,62.0,24.0,62.0,42.0,38.0,42.0],_ink,2.4,null,true);
  p.t('?',50.0,36.0,12.0,_accent2);
  p.g(const[22.0,48.0,46.0,48.0,46.0,66.0,22.0,66.0],_ink,2.4,null,true);
  p.t('5',34.0,60.0,11.0,_ink);
  p.g(const[54.0,48.0,78.0,48.0,78.0,66.0,54.0,66.0],_ink,2.4,null,true);
  p.t('7',66.0,60.0,11.0,_ink);
  p.g(const[6.0,72.0,30.0,72.0,30.0,90.0,6.0,90.0],_ink,2.4,null,true);
  p.t('2',18.0,84.0,11.0,_ink);
  p.g(const[38.0,72.0,62.0,72.0,62.0,90.0,38.0,90.0],_ink,2.4,null,true);
  p.t('3',50.0,84.0,11.0,_ink);
  p.g(const[70.0,72.0,94.0,72.0,94.0,90.0,70.0,90.0],_ink,2.4,null,true);
  p.t('4',82.0,84.0,11.0,_ink);
}

void _f_clk_3(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,67.68,50.0,_ink,4.0);
  p.l(50.0,50.0,50.0,22.8,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_clk_6(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,50.0,67.68,_ink,4.0);
  p.l(50.0,50.0,50.0,22.8,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_clk_half6(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,45.42,67.08,_ink,4.0);
  p.l(50.0,50.0,50.0,77.2,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_clk_quarterpast9(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,32.47,47.69,_ink,4.0);
  p.l(50.0,50.0,77.2,50.0,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_clk_quarterto5(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,60.76,64.03,_ink,4.0);
  p.l(50.0,50.0,22.8,50.0,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_clk_10past2(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,66.02,42.53,_ink,4.0);
  p.l(50.0,50.0,73.56,36.4,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_clk_20to8(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,36.46,61.36,_ink,4.0);
  p.l(50.0,50.0,26.44,63.6,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_clk_745(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,35.97,60.76,_ink,4.0);
  p.l(50.0,50.0,22.8,50.0,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_clk_angle3(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,67.68,50.0,_ink,4.0);
  p.l(50.0,50.0,50.0,22.8,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
  p.a(50.0,50.0,15.0,15.0,-90.0,90.0,_accent2,2.0,null,false);
}

void _f_clk_angle6(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,50.0,67.68,_ink,4.0);
  p.l(50.0,50.0,50.0,22.8,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
  p.a(50.0,50.0,13.0,13.0,-90.0,180.0,_accent2,2.0,null,false);
}

void _f_clk_minute_hand(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,35.52,39.86,_ink,4.0);
  p.l(50.0,50.0,73.56,36.4,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_clk_half_hour(_Pen p) {
  p.e(50.0,50.0,34.0,34.0,_ink,2.6,_paper);
  p.l(50.0,22.0,50.0,17.0,_ink,2.6);
  p.l(65.25,23.59,66.5,21.42,_ink,1.6);
  p.l(76.41,34.75,78.58,33.5,_ink,1.6);
  p.l(78.0,50.0,83.0,50.0,_ink,2.6);
  p.l(76.41,65.25,78.58,66.5,_ink,1.6);
  p.l(65.25,76.41,66.5,78.58,_ink,1.6);
  p.l(50.0,78.0,50.0,83.0,_ink,2.6);
  p.l(34.75,76.41,33.5,78.58,_ink,1.6);
  p.l(23.59,65.25,21.42,66.5,_ink,1.6);
  p.l(22.0,50.0,17.0,50.0,_ink,2.6);
  p.l(23.59,34.75,21.42,33.5,_ink,1.6);
  p.l(34.75,23.59,33.5,21.42,_ink,1.6);
  p.t('12',50.0,29.0,9.5,_ink);
  p.t('3',71.0,50.0,9.5,_ink);
  p.t('6',50.0,71.0,9.5,_ink);
  p.t('9',29.0,50.0,9.5,_ink);
  p.l(50.0,50.0,32.92,54.58,_ink,4.0);
  p.l(50.0,50.0,50.0,77.2,_accent,2.6);
  p.e(50.0,50.0,2.6,2.6,_ink,0.0,_ink);
}

void _f_flag_japan(_Pen p) {
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_ink,2.2,_white,true);
  p.e(50.0,59.0,15.0,15.0,_red,0.0,_red);
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_ink,2.2,null,true);
}

void _f_flag_bangladesh(_Pen p) {
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_green,0.0,_green,true);
  p.e(45.0,59.0,14.0,14.0,_red,0.0,_red);
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_ink,2.2,null,true);
}

void _f_flag_india(_Pen p) {
  p.g(const[12.0,34.0,88.0,34.0,88.0,50.7,12.0,50.7],_saffron,0.0,_saffron,true);
  p.g(const[12.0,50.7,88.0,50.7,88.0,67.4,12.0,67.4],_white,0.0,_white,true);
  p.g(const[12.0,67.3,88.0,67.3,88.0,84.0,12.0,84.0],_green,0.0,_green,true);
  p.e(50.0,59.0,7.0,7.0,_navy,1.8,null);
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_ink,2.2,null,true);
}

void _f_flag_france(_Pen p) {
  p.g(const[12.0,34.0,37.3,34.0,37.3,84.0,12.0,84.0],_blue,0.0,_blue,true);
  p.g(const[37.3,34.0,62.6,34.0,62.6,84.0,37.3,84.0],_white,0.0,_white,true);
  p.g(const[62.6,34.0,88.0,34.0,88.0,84.0,62.6,84.0],_red,0.0,_red,true);
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_ink,2.2,null,true);
}

void _f_flag_italy(_Pen p) {
  p.g(const[12.0,34.0,37.3,34.0,37.3,84.0,12.0,84.0],_green,0.0,_green,true);
  p.g(const[37.3,34.0,62.6,34.0,62.6,84.0,37.3,84.0],_white,0.0,_white,true);
  p.g(const[62.6,34.0,88.0,34.0,88.0,84.0,62.6,84.0],_red,0.0,_red,true);
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_ink,2.2,null,true);
}

void _f_flag_switzerland(_Pen p) {
  p.g(const[25.0,34.0,75.0,34.0,75.0,84.0,25.0,84.0],_red,0.0,_red,true);
  p.g(const[45.0,46.0,55.0,46.0,55.0,72.0,45.0,72.0],_white,0.0,_white,true);
  p.g(const[37.0,54.0,63.0,54.0,63.0,64.0,37.0,64.0],_white,0.0,_white,true);
  p.g(const[25.0,34.0,75.0,34.0,75.0,84.0,25.0,84.0],_ink,2.2,null,true);
}

void _f_flag_indonesia(_Pen p) {
  p.g(const[12.0,34.0,88.0,34.0,88.0,59.0,12.0,59.0],_red,0.0,_red,true);
  p.g(const[12.0,59.0,88.0,59.0,88.0,84.0,12.0,84.0],_white,0.0,_white,true);
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_ink,2.2,null,true);
}

void _f_flag_nepal(_Pen p) {
  p.g(const[30.0,20.0,66.0,44.0,30.0,44.0,70.0,70.0,30.0,70.0],_navy,2.6,_red,true);
  p.l(30.0,20.0,30.0,86.0,_navy,2.6);
  p.e(40.0,36.0,4.0,4.0,_white,1.6,null);
  p.e(40.0,60.0,4.6,4.6,_white,1.6,null);
}

void _f_flag_tricolour_bands(_Pen p) {
  p.g(const[12.0,34.0,88.0,34.0,88.0,50.7,12.0,50.7],_saffron,0.0,_saffron,true);
  p.g(const[12.0,50.7,88.0,50.7,88.0,67.4,12.0,67.4],_white,0.0,_white,true);
  p.g(const[12.0,67.3,88.0,67.3,88.0,84.0,12.0,84.0],_green,0.0,_green,true);
  p.e(50.0,59.0,7.0,7.0,_navy,1.8,null);
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_ink,2.2,null,true);
}

void _f_flag_chakra(_Pen p) {
  p.g(const[12.0,34.0,88.0,34.0,88.0,50.7,12.0,50.7],_saffron,0.0,_saffron,true);
  p.g(const[12.0,50.7,88.0,50.7,88.0,67.4,12.0,67.4],_white,0.0,_white,true);
  p.g(const[12.0,67.3,88.0,67.3,88.0,84.0,12.0,84.0],_green,0.0,_green,true);
  p.e(50.0,59.0,8.0,8.0,_navy,2.0,null);
  p.l(50.0,59.0,58.0,59.0,_navy,1.0);
  p.l(50.0,59.0,56.93,63.0,_navy,1.0);
  p.l(50.0,59.0,54.0,65.93,_navy,1.0);
  p.l(50.0,59.0,50.0,67.0,_navy,1.0);
  p.l(50.0,59.0,46.0,65.93,_navy,1.0);
  p.l(50.0,59.0,43.07,63.0,_navy,1.0);
  p.l(50.0,59.0,42.0,59.0,_navy,1.0);
  p.l(50.0,59.0,43.07,55.0,_navy,1.0);
  p.l(50.0,59.0,46.0,52.07,_navy,1.0);
  p.l(50.0,59.0,50.0,51.0,_navy,1.0);
  p.l(50.0,59.0,54.0,52.07,_navy,1.0);
  p.l(50.0,59.0,56.93,55.0,_navy,1.0);
  p.g(const[12.0,34.0,88.0,34.0,88.0,84.0,12.0,84.0],_ink,2.2,null,true);
}

void _f_sci_magnet(_Pen p) {
  p.g(const[16.0,42.0,84.0,42.0,84.0,64.0,16.0,64.0],_ink,2.4,_shade,true);
  p.g(const[16.0,42.0,38.0,42.0,38.0,64.0,16.0,64.0],_red,0.0,_red,true);
  p.g(const[62.0,42.0,84.0,42.0,84.0,64.0,62.0,64.0],_navy,0.0,_navy,true);
  p.g(const[16.0,42.0,84.0,42.0,84.0,64.0,16.0,64.0],_ink,2.4,null,true);
  p.t('N',27.0,56.0,12.0,_white);
  p.t('S',73.0,56.0,12.0,_white);
}

void _f_sci_circuit(_Pen p) {
  p.g(const[20.0,28.0,80.0,28.0,80.0,76.0,20.0,76.0],_ink,2.4,null,true);
  p.g(const[14.0,46.0,26.0,46.0,26.0,54.0,14.0,54.0],_ink,2.0,_shade,true);
  p.l(20.0,46.0,20.0,40.0,_ink,2.0);
  p.l(20.0,54.0,20.0,60.0,_ink,2.0);
  p.t('+',8.0,44.0,9.0,_ink);
  p.e(50.0,28.0,8.0,8.0,_ink,2.4,_paper);
  p.l(44.0,22.0,56.0,34.0,_ink,1.6);
  p.l(56.0,22.0,44.0,34.0,_ink,1.6);
  p.l(62.0,76.0,74.0,70.0,_ink,2.4);
  p.e(62.0,76.0,2.4,2.4,_ink,0.0,_ink);
  p.e(78.0,76.0,2.4,2.4,_ink,0.0,_ink);
}

void _f_sci_moon(_Pen p) {
  p.e(20.0,50.0,13.0,13.0,_ink,2.2,_ink);
  p.e(50.0,50.0,13.0,13.0,_ink,2.2,_ink);
  p.a(50.0,50.0,13.0,13.0,-90.0,180.0,_shade2,0.0,_shade2,true);
  p.e(50.0,50.0,13.0,13.0,_ink,2.2,null);
  p.e(80.0,50.0,13.0,13.0,_ink,2.2,_shade2);
}

void _f_sci_plant(_Pen p) {
  p.l(50.0,34.0,50.0,66.0,_ink,3.0);
  p.a(50.0,42.0,12.0,12.0,160.0,120.0,_ink,2.2,_shade,false);
  p.a(50.0,42.0,12.0,12.0,260.0,120.0,_ink,2.2,_shade,false);
  p.e(50.0,28.0,7.0,7.0,_ink,2.2,_shade2);
  p.l(50.0,66.0,42.0,82.0,_ink,2.2);
  p.l(50.0,66.0,58.0,82.0,_ink,2.2);
  p.l(50.0,66.0,50.0,86.0,_ink,2.2);
  p.l(86.0,84.0,58.0,79.0,_accent2,2.4);
  p.l(58.0,79.0,62.35,77.84,_accent2,2.4);
  p.l(58.0,79.0,61.68,81.59,_accent2,2.4);
}

void _f_sci_shadow(_Pen p) {
  p.e(14.0,24.0,9.0,9.0,_accent,2.2,_shade2);
  p.l(50.0,40.0,50.0,76.0,_ink,3.0);
  p.e(50.0,32.0,12.0,12.0,_ink,2.2,_shade);
  p.l(12.0,76.0,92.0,76.0,_ink,2.4);
  p.g(const[50.0,76.0,84.0,76.0,78.0,82.0,50.0,82.0],_accent2,1.8,_shade3,true);
}

void _f_sci_compass(_Pen p) {
  p.e(50.0,54.0,30.0,30.0,_ink,2.4,_paper);
  p.l(50.0,54.0,50.0,28.0,_accent2,3.0);
  p.l(50.0,28.0,51.9,32.08,_accent2,3.0);
  p.l(50.0,28.0,48.1,32.08,_accent2,3.0);
  p.t('N',50.0,18.0,11.0,_accent2);
  p.t('S',50.0,90.0,11.0,_ink);
  p.t('E',86.0,58.0,11.0,_ink);
  p.t('W',14.0,58.0,11.0,_ink);
  p.l(50.0,54.0,50.0,80.0,_ink,2.0);
  p.l(50.0,54.0,76.0,54.0,_ink,2.0);
  p.l(50.0,54.0,24.0,54.0,_ink,2.0);
}

void _f_sci_states(_Pen p) {
  p.g(const[8.0,34.0,32.0,34.0,32.0,68.0,8.0,68.0],_ink,2.2,null,true);
  p.e(13.0,39.0,2.4,2.4,_ink,0.0,_ink);
  p.e(20.0,39.0,2.4,2.4,_ink,0.0,_ink);
  p.e(27.0,39.0,2.4,2.4,_ink,0.0,_ink);
  p.e(13.0,47.0,2.4,2.4,_ink,0.0,_ink);
  p.e(20.0,47.0,2.4,2.4,_ink,0.0,_ink);
  p.e(27.0,47.0,2.4,2.4,_ink,0.0,_ink);
  p.e(13.0,55.0,2.4,2.4,_ink,0.0,_ink);
  p.e(20.0,55.0,2.4,2.4,_ink,0.0,_ink);
  p.e(27.0,55.0,2.4,2.4,_ink,0.0,_ink);
  p.e(13.0,63.0,2.4,2.4,_ink,0.0,_ink);
  p.e(20.0,63.0,2.4,2.4,_ink,0.0,_ink);
  p.e(27.0,63.0,2.4,2.4,_ink,0.0,_ink);
  p.g(const[38.0,34.0,62.0,34.0,62.0,68.0,38.0,68.0],_ink,2.2,null,true);
  p.g(const[38.0,52.0,62.0,52.0,62.0,68.0,38.0,68.0],_accent,1.8,_shade,true);
  p.g(const[38.0,34.0,62.0,34.0,62.0,68.0,38.0,68.0],_ink,2.2,null,true);
  p.g(const[68.0,34.0,92.0,34.0,92.0,68.0,68.0,68.0],_ink,2.2,null,true);
  p.e(74.0,40.0,2.2,2.2,_ink,0.0,_ink);
  p.e(85.0,46.0,2.2,2.2,_ink,0.0,_ink);
  p.e(72.0,54.0,2.2,2.2,_ink,0.0,_ink);
  p.e(86.0,62.0,2.2,2.2,_ink,0.0,_ink);
  p.e(78.0,66.0,2.2,2.2,_ink,0.0,_ink);
  p.e(80.0,36.0,2.2,2.2,_ink,0.0,_ink);
}

void _f_sci_eclipse(_Pen p) {
  p.e(16.0,54.0,13.0,13.0,_accent,2.2,_shade2);
  p.t('Sun',16.0,76.0,7.5,_ink);
  p.e(50.0,54.0,6.0,6.0,_ink,2.2,_ink);
  p.t('Moon',50.0,70.0,7.5,_ink);
  p.e(84.0,54.0,10.0,10.0,_ink,2.2,_shade);
  p.t('Earth',84.0,74.0,7.5,_ink);
  p.l(29.0,46.0,31.59,46.23,_ink,1.2);
  p.l(33.58,46.41,36.17,46.64,_ink,1.2);
  p.l(38.16,46.81,40.75,47.04,_ink,1.2);
  p.l(42.75,47.22,45.34,47.45,_ink,1.2);
  p.l(47.33,47.63,49.92,47.86,_ink,1.2);
  p.l(51.91,48.04,54.5,48.27,_ink,1.2);
  p.l(56.49,48.44,59.08,48.67,_ink,1.2);
  p.l(61.07,48.85,63.66,49.08,_ink,1.2);
  p.l(65.66,49.26,68.25,49.49,_ink,1.2);
  p.l(70.24,49.67,72.83,49.9,_ink,1.2);
  p.l(29.0,62.0,31.59,61.77,_ink,1.2);
  p.l(33.58,61.59,36.17,61.36,_ink,1.2);
  p.l(38.16,61.19,40.75,60.96,_ink,1.2);
  p.l(42.75,60.78,45.34,60.55,_ink,1.2);
  p.l(47.33,60.37,49.92,60.14,_ink,1.2);
  p.l(51.91,59.96,54.5,59.73,_ink,1.2);
  p.l(56.49,59.56,59.08,59.33,_ink,1.2);
  p.l(61.07,59.15,63.66,58.92,_ink,1.2);
  p.l(65.66,58.74,68.25,58.51,_ink,1.2);
  p.l(70.24,58.33,72.83,58.1,_ink,1.2);
}

/// True when [id] names a figure this build can draw.
bool hasQuizFigure(String id) => _figures.containsKey(id);

/// The picture for a question, on its own panel.
///
/// Returns an empty box for an unknown id rather than throwing: a question
/// whose figure went missing should still be answerable.
class QuizFigure extends StatelessWidget {
  const QuizFigure(this.id, {super.key});

  final String id;

  @override
  Widget build(BuildContext context) {
    final draw = _figures[id];
    if (draw == null) return const SizedBox.shrink();
    final side = quizFigureSide(context);
    return Semantics(
      label: SeniorStrings.of(context).figureLabel,
      child: Container(
        width: side,
        height: side,
        decoration: BoxDecoration(
          color: _paper,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(color: _accent, width: 2.0),
        ),
        child: CustomPaint(
          size: Size(side, side),
          painter: _FigurePainter(draw),
        ),
      ),
    );
  }
}

class _FigurePainter extends CustomPainter {
  const _FigurePainter(this.draw, {this.crop});

  final _QuizFigureDraw draw;

  /// An (x, y, side) window in the 0..100 space to fill the canvas with,
  /// instead of the whole square. The jigsaw uses it to crop each drawing to
  /// its own ink: cut a figure into six without cropping and the corner
  /// pieces are blank paper, which is not a piece -- it cannot be placed by
  /// looking at it, and two blank ones are interchangeable, so a puzzle can
  /// be "unfinished" while looking exactly like the finished picture.
  final List<double>? crop;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final window = crop;
    if (window != null && window.length == 3 && window[2] > 0) {
      final scale = math.min(size.width, size.height) / window[2];
      draw(_Pen(canvas, scale,
          Offset(-window[0] * scale, -window[1] * scale)));
      return;
    }
    // A uniform scale, centred, so nothing is ever stretched out of shape.
    final scale = math.min(size.width, size.height) / 100.0;
    final org = Offset(
      (size.width - 100.0 * scale) / 2.0,
      (size.height - 100.0 * scale) / 2.0,
    );
    draw(_Pen(canvas, scale, org));
  }

  @override
  bool shouldRepaint(covariant _FigurePainter old) =>
      old.draw != draw || old.crop != crop;
}

/// The drawing on its own, at any size, with no card around it.
///
/// [QuizFigure] is a finished object -- paper, border, rounded corners, a
/// size worked out from the screen -- because a quiz question wants one. The
/// jigsaw wants the opposite: the bare art, at a size it chooses, cropped to
/// [crop], so that it can paint the same drawing six times and show a
/// different sixth of it each time.
class QuizFigureArt extends StatelessWidget {
  const QuizFigureArt(
    this.id, {
    super.key,
    required this.width,
    required this.height,
    this.crop,
  });

  final String id;
  final double width;
  final double height;
  final List<double>? crop;

  @override
  Widget build(BuildContext context) {
    final draw = _figures[id];
    if (draw == null) return SizedBox(width: width, height: height);
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        size: Size(width, height),
        painter: _FigurePainter(draw, crop: crop),
      ),
    );
  }
}


// --- the things in his house, then ------------------------------------------
//
// Drawn for the Pehchaniye game rather than for a quiz question, but they
// live here because this is where the pen is and the pen is private to this
// library. Each was rendered and looked at before it shipped, which is how a
// hookah whose pipe was three disconnected arcs floating beside it, an
// inkwell that read as a flowerpot, and a lantern whose handle floated above
// its own cap were all caught. A hand mill and a well were drawn, looked at,
// and thrown away: neither could be made to read as itself, and a picture he
// cannot name is not a question, it is a failure handed to him.

void _f_obj_lantern(_Pen p) {
  p.l(39,30,39,24,_ink,1.4);
  p.l(61,30,61,24,_ink,1.4);
  p.a(50,24,11,8,180,180,_ink,1.4,null,false);
  p.g(const [36,30,64,30,60,38,40,38],_ink,1.8,_shade3,true);
  p.l(40,34,60,34,_ink,1);
  p.g(const [40,38,60,38,63,70,37,70],_ink,1.8,_white,true);
  p.e(50,54,7,10,_accent2,1.4,_shade2);
  p.l(50,62,50,68,_ink,1.2);
  p.g(const [34,70,66,70,62,82,38,82],_ink,1.8,_shade3,true);
  p.g(const [36,82,64,82,66,88,34,88],_ink,1.8,_shade3,true);
  p.e(62,76,3,3,_ink,1.2,null);
}

void _f_obj_charkha(_Pen p) {
  p.l(10,86,90,86,_ink,2.2);
  p.e(36,54,26,26,_ink,2,_white);
  p.e(36,54,3,3,_ink,1.6,_ink);
  p.l(10,54,62,54,_ink,1);
  p.l(13.48,41,58.52,67,_ink,1);
  p.l(23,31.48,49,76.52,_ink,1);
  p.l(36,28,36,80,_ink,1);
  p.l(49,31.48,23,76.52,_ink,1);
  p.l(58.52,41,13.48,67,_ink,1);
  p.l(36,54,36,86,_ink,1.8);
  p.l(78,64,78,86,_ink,1.8);
  p.e(78,64,6,6,_ink,1.6,_white);
  p.l(36,28,78,58,_accent,1.2);
  p.l(36,80,78,70,_accent,1.2);
  p.l(84,64,95,64,_ink,1.4);
}

void _f_obj_ghada(_Pen p) {
  p.e(50,58,28,25,_ink,2,_shade2);
  p.g(const [38,36,62,36,58,30,42,30],_ink,1.8,_shade2,true);
  p.e(50,29,12,4,_ink,1.8,_shade3);
  p.a(50,58,20,17,200,100,_accent2,1.2,null,false);
}

void _f_obj_tarazu(_Pen p) {
  p.l(50,22,50,70,_ink,2);
  p.g(const [40,70,60,70,64,78,36,78],_ink,1.8,_shade3,true);
  p.l(18,28,82,28,_ink,2);
  p.e(50,24,3,3,_ink,1.6,_ink);
  p.l(18,28,9,44,_ink,1);
  p.l(18,28,27,44,_ink,1);
  p.a(18,44,11,7,0,180,_ink,1.8,_shade,false);
  p.l(82,28,73,44,_ink,1);
  p.l(82,28,91,44,_ink,1);
  p.a(82,44,11,7,0,180,_ink,1.8,_shade,false);
  p.l(50,28,50,22,_ink,1.4);
}

void _f_obj_slate(_Pen p) {
  p.g(const [16,22,84,22,84,80,16,80],_ink,2,_shade2,true);
  p.g(const [23,29,77,29,77,73,23,73],_ink,1.6,_shade3,true);
  p.l(30,40,46,40,_accent,1.4);
  p.l(30,51,58,51,_accent,1.4);
  p.l(30,62,40,62,_accent,1.4);
  p.g(const [62,66,70,58,73,61,65,69],_ink,1.2,_white,true);
}

void _f_obj_davat(_Pen p) {
  p.l(14,78,86,78,_ink,1.6);
  p.g(const [34,78,62,78,60,60,36,60],_ink,2,_shade,true);
  p.g(const [36,60,60,60,56,54,40,54],_ink,1.8,_shade,true);
  p.g(const [42,54,54,54,54,48,42,48],_ink,1.8,_shade3,true);
  p.e(48,47,6,2.5,_ink,1.8,_shade3);
  p.g(const [36,70,60,70,60,77,36,77],_ink,0,_accent,true);
  p.l(84,18,54,46,_ink,2.2);
  p.l(80,22,84,18,_ink,3);
  p.g(const [54,46,60,40,62,43,56,49],_ink,1.2,_ink,true);
}

void _f_obj_chhata(_Pen p) {
  p.a(50,56,36,30,180,180,_ink,2,_shade,false);
  p.l(50,56,26,56,_ink,0);
  p.l(50,56,50,56,_ink,0);
  p.l(50,56,74,56,_ink,0);
  p.l(50,26,50,56,_ink,1);
  p.a(50,56,18,15,180,180,_ink,1,null,false);
  p.a(50,56,36,30,180,60,_ink,1.4,null,false);
  p.l(50,26,50,78,_ink,2);
  p.a(44,78,6,6,0,180,_ink,2,null,false);
  p.l(50,22,50,26,_ink,1.6);
}

void _f_obj_tala(_Pen p) {
  p.a(50,46,16,16,180,180,_ink,3,null,false);
  p.l(34,46,34,52,_ink,3);
  p.l(66,46,66,52,_ink,3);
  p.g(const [28,50,72,50,72,84,28,84],_ink,2,_shade2,true);
  p.e(50,63,5,5,_ink,1.6,_ink);
  p.g(const [47,63,53,63,51,75,49,75],_ink,0,_ink,true);
}

void _f_obj_radio(_Pen p) {
  p.g(const [14,32,86,32,86,80,14,80],_ink,2,_shade2,true);
  p.a(50,32,36,10,180,180,_ink,2,_shade2,false);
  p.g(const [22,42,54,42,54,70,22,70],_ink,1.6,_shade3,true);
  p.l(26,44,26,68,_ink,0.8);
  p.l(31,44,31,68,_ink,0.8);
  p.l(36,44,36,68,_ink,0.8);
  p.l(41,44,41,68,_ink,0.8);
  p.l(46,44,46,68,_ink,0.8);
  p.l(51,44,51,68,_ink,0.8);
  p.e(70,50,10,10,_ink,1.8,_white);
  p.l(70,50,76,45,_accent2,1.4);
  p.e(64,72,3,3,_ink,1.4,_shade3);
  p.e(76,72,3,3,_ink,1.4,_shade3);
}

void _f_obj_cycle(_Pen p) {
  p.e(24,66,16,16,_ink,2,_white);
  p.e(76,66,16,16,_ink,2,_white);
  p.e(24,66,2,2,_ink,1.2,_ink);
  p.e(76,66,2,2,_ink,1.2,_ink);
  p.g(const [24,66,44,66,52,44,34,44],_ink,1.8,null,true);
  p.l(44,66,76,66,_ink,1.8);
  p.l(52,44,76,66,_ink,1.8);
  p.l(34,44,30,40,_ink,1.8);
  p.l(26,40,34,40,_ink,2);
  p.l(76,66,78,40,_ink,1.8);
  p.l(70,38,86,38,_ink,2);
  p.e(44,66,4,4,_ink,1.4,_shade3);
}

void _f_obj_hookah(_Pen p) {
  p.e(40,74,22,16,_ink,2,_shade);
  p.a(40,74,16,11,200,140,_accent,1.2,null,false);
  p.g(const [33,60,47,60,45,52,35,52],_ink,1.8,_shade3,true);
  p.l(40,56,40,30,_ink,2.6);
  p.e(40,30,6,2.5,_ink,1.6,_shade3);
  p.g(const [33,30,47,30,45,20,35,20],_ink,1.8,_shade2,true);
  p.e(40,19,8,3,_ink,1.6,_shade3);
  p.g(const [44,36,58,34,68,40,72,52,68,64,74,72],_ink,2.2,null,false);
  p.l(74,72,86,78,_ink,2.8);
}

void _f_obj_chabi(_Pen p) {
  p.e(28,40,14,14,_ink,2.6,_white);
  p.e(28,40,5,5,_ink,1.8,_shade3);
  p.l(40,48,76,76,_ink,3);
  p.g(const [68,70,74,62,78,65,72,73],_ink,2,_shade3,true);
  p.g(const [74,74,80,68,84,71,78,77],_ink,2,_shade3,true);
}

void _f_obj_chashma(_Pen p) {
  p.e(30,52,16,13,_ink,2.4,_white);
  p.e(70,52,16,13,_ink,2.4,_white);
  p.a(50,50,10,7,200,140,_ink,2.2,null,false);
  p.l(14,46,4,36,_ink,2.2);
  p.l(86,46,96,36,_ink,2.2);
}

void _f_obj_diya(_Pen p) {
  p.a(50,62,24,13,0,180,_ink,2.2,_shade2,false);
  p.l(26,62,74,62,_ink,2);
  p.g(const [70,62,80,66,70,66],_ink,1.4,_shade2,true);
  p.l(72,62,76,58,_ink,1.6);
  p.e(77,52,5,8,_accent2,1.6,_shade2);
  p.e(50,78,20,4,_ink,1.4,_shade3);
}

void _f_obj_kitab(_Pen p) {
  p.g(const [50,34,16,42,16,76,50,70],_ink,2,_white,true);
  p.g(const [50,34,84,42,84,76,50,70],_ink,2,_white,true);
  p.l(50,34,50,70,_ink,2);
  p.l(22,48,44,46,_accent,1);
  p.l(56,46,78,48,_accent,1);
  p.l(22,55,44,53,_accent,1);
  p.l(56,53,78,55,_accent,1);
  p.l(22,62,44,60,_accent,1);
  p.l(56,60,78,62,_accent,1);
}

void _f_obj_kainchi(_Pen p) {
  p.g(const [36,62,46,62,74,18,70,16],_ink,2,_shade3,true);
  p.g(const [64,62,54,62,26,18,30,16],_ink,2,_shade3,true);
  p.e(50,46,3,3,_ink,1.6,_ink);
  p.e(32,76,12,10,_ink,2.6,_white);
  p.e(68,76,12,10,_ink,2.6,_white);
  p.l(44,62,38,68,_ink,2.2);
  p.l(56,62,62,68,_ink,2.2);
}

void _f_obj_tabla(_Pen p) {
  p.e(32,80,17,6,_ink,1.6,_shade3);
  p.g(const [19,46,45,46,42,80,22,80],_ink,2,_shade2,true);
  p.e(32,46,13,5,_ink,2,_white);
  p.e(32,46,5,2,_ink,1.4,_ink);
  p.e(70,82,19,6,_ink,1.6,_shade3);
  p.a(70,58,20,20,0,180,_ink,2,_shade3,false);
  p.g(const [50,58,90,58,88,82,52,82],_ink,0,_shade3,false);
  p.l(50,58,52,82,_ink,2);
  p.l(90,58,88,82,_ink,2);
  p.e(70,58,20,7,_ink,2,_white);
  p.e(70,58,7,2.5,_ink,1.4,_ink);
}

void _f_obj_silbatta(_Pen p) {
  p.g(const [8,70,92,70,84,82,0,82],_ink,1.8,_shade3,true);
  p.g(const [0,82,84,82,84,90,0,90],_ink,1.8,_shade,true);
  p.g(const [30,58,70,58,74,68,26,68],_ink,1.8,_shade,true);
  p.a(50,58,20,8,180,180,_ink,1.8,_shade,false);
  p.e(28,63,5.5,5.5,_ink,1.8,_shade3);
  p.e(72,63,5.5,5.5,_ink,1.8,_shade3);
}

void _f_obj_kharal(_Pen p) {
  p.l(70,16,58,52,_ink,3.4);
  p.e(71,14,5.5,5.5,_ink,1.8,_shade3);
  p.a(50,56,24,20,0,180,_ink,2,_shade3,false);
  p.e(50,56,24,8,_ink,2,_white);
  p.g(const [36,76,64,76,68,86,32,86],_ink,1.8,_shade3,true);
}

void _f_obj_primus(_Pen p) {
  p.g(const [27,56,73,56,73,76,27,76],_ink,2,_shade2,true);
  p.e(50,56,23,8,_ink,2,_shade2);
  p.a(50,76,23,8,0,180,_ink,2,null,false);
  p.l(50,56,50,44,_ink,2.2);
  p.e(50,42,11,4.5,_ink,2,_shade3);
  p.l(41,41,37,30,_ink,2);
  p.l(59,41,63,30,_ink,2);
  p.l(50,39,50,28,_ink,2);
  p.a(50,40,5,4,180,180,_accent2,1.6,_shade2,false);
  p.l(73,64,87,60,_ink,2);
  p.e(88,59,4.5,4.5,_ink,1.6,_shade3);
}


void _f_obj_khadau(_Pen p) {
  p.g(const [14,56,60,50,78,48,86,52,80,60,60,60,14,64],_ink,2,_accent2,true);
  p.g(const [22,64,34,63,34,78,22,78],_ink,2,_accent2,true);
  p.g(const [64,60,76,59,76,74,64,74],_ink,2,_accent2,true);
  p.l(22,78,34,78,_ink,2.4);
  p.l(64,74,76,74,_ink,2.4);
  p.e(72,42,5,5,_ink,2,_shade2);
  p.l(72,47,72,50,_ink,2.4);
}

void _f_obj_kulhad(_Pen p) {
  p.g(const [33,38,67,38,62,78,38,78],_ink,2,_accent2,true);
  p.e(50,38,17,5.5,_ink,2,_shade2);
  p.a(50,78,12,4,0,180,_ink,1.6,null,false);
}

void _f_obj_bijna(_Pen p) {
  p.e(50,42,31,26,_ink,2.4,_shade2);
  p.e(50,42,23,19,_ink,1,null);
  p.l(19,42,81,42,_ink,1);
  p.l(50,16,50,68,_ink,1);
  p.l(28,24,72,60,_ink,1);
  p.l(28,60,72,24,_ink,1);
  p.g(const [44,66,56,66,54,88,46,88],_ink,2.4,_accent2,true);
}

void _f_obj_chakki(_Pen p) {
  p.g(const [19,58,81,58,79,74,21,74],_ink,2,_shade3,true);
  p.e(50,58,31,12,_ink,2,_shade3);
  p.g(const [21,44,79,44,81,58,19,58],_ink,2,_shade,true);
  p.e(50,44,29,11,_ink,2,_white);
  p.e(50,44,5,2.5,_ink,1.6,_ink);
  p.g(const [69,41,78,41,77,18,70,18],_ink,2.4,_accent2,true);
}

void _f_obj_sewing(_Pen p) {
  p.g(const [8,74,92,74,92,82,8,82],_ink,2,_shade3,true);
  p.g(const [60,74,60,36,20,36,20,56,30,56,30,46,50,46,50,74],_ink,2,_white,true);
  p.l(25,56,25,68,_ink,1.8);
  p.l(25,70,25,73,_ink,1.4);
  p.e(74,48,11,11,_ink,2,_shade);
  p.e(74,48,3,3,_ink,1.4,_ink);
  p.l(60,48,63,48,_ink,1.6);
}

void _f_obj_typewriter(_Pen p) {
  p.g(const [18,34,82,34,82,44,18,44],_ink,1.8,_shade3,true);
  p.e(20,39,5,5,_ink,1.6,_white);
  p.e(80,39,5,5,_ink,1.6,_white);
  p.l(26,32,74,32,_ink,1.6);
  p.l(14,38,20,31,_ink,1.8);
  p.g(const [22,44,78,44,86,72,14,72],_ink,2,_white,true);
  p.e(32,52,3,2.4,_ink,1.2,_shade3);
  p.e(42,52,3,2.4,_ink,1.2,_shade3);
  p.e(52,52,3,2.4,_ink,1.2,_shade3);
  p.e(62,52,3,2.4,_ink,1.2,_shade3);
  p.e(72,52,3,2.4,_ink,1.2,_shade3);
  p.e(30,60,3,2.4,_ink,1.2,_shade3);
  p.e(41,60,3,2.4,_ink,1.2,_shade3);
  p.e(52,60,3,2.4,_ink,1.2,_shade3);
  p.e(63,60,3,2.4,_ink,1.2,_shade3);
  p.e(74,60,3,2.4,_ink,1.2,_shade3);
  p.e(28,68,3,2.4,_ink,1.2,_shade3);
  p.e(40,68,3,2.4,_ink,1.2,_shade3);
  p.e(52,68,3,2.4,_ink,1.2,_shade3);
  p.e(64,68,3,2.4,_ink,1.2,_shade3);
  p.e(76,68,3,2.4,_ink,1.2,_shade3);
}

void _f_obj_gramophone(_Pen p) {
  p.g(const [16,66,68,66,68,86,16,86],_ink,2,_shade3,true);
  p.e(42,65,19,6,_ink,1.8,_white);
  p.e(42,65,3,2,_ink,1.4,_ink);
  p.g(const [57,60,72,36,88,44,66,66],_ink,2,_shade2,true);
  p.e(80,40,12,10,_ink,2,_shade2);
  p.l(62,62,57,60,_ink,1.6);
  p.e(24,78,4,4,_ink,1.4,_shade);
}

void _f_obj_angithi(_Pen p) {
  p.g(const [24,46,76,46,69,74,31,74],_ink,2,_shade3,true);
  p.e(50,46,26,8,_ink,2,_white);
  p.e(42,46,6,3,_accent2,1.2,_accent2);
  p.e(57,47,6,3,_accent2,1.2,_shade2);
  p.e(49,43,6,3,_accent2,1.2,_accent2);
  p.l(34,74,29,88,_ink,1.8);
  p.l(66,74,71,88,_ink,1.8);
  p.l(50,74,50,88,_ink,1.8);
}

void _f_obj_fountain_pen(_Pen p) {
  p.g(const [16,46,56,46,56,58,16,58],_ink,2,_accent,true);
  p.a(16,52,6,6,90,180,_ink,2,_accent,false);
  p.g(const [56,47,72,49,72,55,56,57],_ink,2,_shade2,true);
  p.g(const [72,50,92,52,72,54],_ink,1.8,_shade2,true);
  p.l(78,52,89,52,_ink,1.2);
  p.l(28,45,28,35,_ink,1.8);
  p.l(28,35,44,35,_ink,1.8);
}

void _f_obj_letterbox(_Pen p) {
  p.g(const [31,32,69,32,69,82,31,82],_ink,2,_red,true);
  p.a(50,32,19,11,180,180,_ink,2,_red,false);
  p.g(const [38,42,62,42,62,48,38,48],_ink,1.8,_ink,true);
  p.e(50,62,9,9,_ink,1.6,_white);
  p.g(const [26,82,74,82,74,90,26,90],_ink,1.8,_shade3,true);
}

void _f_obj_kuan(_Pen p) {
  p.g(const [20,66,80,66,80,82,20,82],_ink,2,_shade3,true);
  p.e(50,66,30,10,_ink,2,_white);
  p.l(28,62,28,22,_ink,2);
  p.l(72,62,72,22,_ink,2);
  p.l(24,22,76,22,_ink,2);
  p.e(50,27,6,6,_ink,1.8,_white);
  p.l(50,33,50,48,_ink,1.2);
  p.g(const [44,48,56,48,54,60,46,60],_ink,1.8,_shade2,true);
}

void _f_obj_handpump(_Pen p) {
  p.g(const [18,82,82,82,82,90,18,90],_ink,1.8,_shade3,true);
  p.g(const [42,42,58,42,58,82,42,82],_ink,2,_shade3,true);
  p.g(const [42,52,22,56,22,64,42,60],_ink,2,_shade3,true);
  p.e(50,40,10,5,_ink,1.8,_shade3);
  p.l(52,38,86,24,_ink,3.2);
  p.e(87,23,4,4,_ink,1.6,_shade3);
  p.l(24,66,22,76,_accent,1.4);
  p.l(29,66,28,73,_accent,1.2);
}

void _f_obj_baat(_Pen p) {
  p.g(const [16,58,42,58,38,82,20,82],_ink,2,_shade2,true);
  p.l(29,58,29,52,_ink,2);
  p.e(29,50,4.5,3,_ink,1.6,_shade2);
  p.g(const [48,66,68,66,65,82,51,82],_ink,2,_shade2,true);
  p.l(58,66,58,61,_ink,1.8);
  p.e(58,59,3.6,2.4,_ink,1.4,_shade2);
  p.g(const [74,72,90,72,88,82,76,82],_ink,2,_shade2,true);
  p.l(82,72,82,68,_ink,1.6);
  p.e(82,66,3,2,_ink,1.2,_shade2);
}


// --- monuments and apparatus -------------------------------------------------
//
// Drawn rather than photographed, for the same reasons as everything else in
// this file, and for one more: a photograph of a monument carries somebody's
// copyright and an uncredited one carries it just as surely. A drawing of a
// four-hundred-year-old building, made here, carries none.
//
// Every one was rendered and looked at. Three were wrong first time and were
// rebuilt: the microscope was a grey blob with a loose circle beside it and
// read as no instrument at all, Charminar's four minarets collided into one
// another above a two-arch bridge, and the Konark wheel had sixteen even
// spokes, which is the Ashoka Chakra and not the wheel at Konark.

void _f_mon_taj(_Pen p) {
  p.g(const [6,84,94,84,94,90,6,90],_ink,2,_shade3,true);
  p.g(const [10,46,18,46,17,84,11,84],_ink,1.8,_white,true);
  p.e(14,46,5,2,_ink,1.4,_shade3);
  p.a(14,41,4,4.2,165,210,_ink,2,_white,false);
  p.l(11.92,43.2,12.4,44,_ink,2);
  p.l(16.08,43.2,15.6,44,_ink,2);
  p.l(14,36.2,14,34.2,_ink,1.6);
  p.e(14,36.4,0.56,0.56,_ink,1.4,_ink);
  p.g(const [82,46,90,46,89,84,83,84],_ink,1.8,_white,true);
  p.e(86,46,5,2,_ink,1.4,_shade3);
  p.a(86,41,4,4.2,165,210,_ink,2,_white,false);
  p.l(83.92,43.2,84.4,44,_ink,2);
  p.l(88.08,43.2,87.6,44,_ink,2);
  p.l(86,36.2,86,34.2,_ink,1.6);
  p.e(86,36.4,0.56,0.56,_ink,1.4,_ink);
  p.g(const [30,54,70,54,70,84,30,84],_ink,2,_white,true);
  p.g(const [37,60,63,60,63,84,37,84],_ink,0,_shade,true);
  p.a(50,62,13,13,180,180,_ink,1.8,_shade,false);
  p.l(37,62,37,84,_ink,1.8);
  p.l(63,62,63,84,_ink,1.8);
  p.a(50,42,16,16.8,165,210,_ink,2,_white,false);
  p.l(41.68,50.8,43.6,54,_ink,2);
  p.l(58.32,50.8,56.4,54,_ink,2);
  p.l(50,22.8,50,14.8,_ink,1.6);
  p.e(50,23.6,2.24,2.24,_ink,1.4,_ink);
  p.a(33,51.88,5.5,5.78,165,210,_ink,2,_white,false);
  p.l(30.14,54.9,30.8,56,_ink,2);
  p.l(35.86,54.9,35.2,56,_ink,2);
  p.l(33,45.27,33,42.52,_ink,1.6);
  p.e(33,45.55,0.77,0.77,_ink,1.4,_ink);
  p.a(67,51.88,5.5,5.78,165,210,_ink,2,_white,false);
  p.l(64.14,54.9,64.8,56,_ink,2);
  p.l(69.86,54.9,69.2,56,_ink,2);
  p.l(67,45.27,67,42.52,_ink,1.6);
  p.e(67,45.55,0.77,0.77,_ink,1.4,_ink);
}

void _f_mon_qutub(_Pen p) {
  p.g(const [10,88,90,88,90,93,10,93],_ink,2,_shade3,true);
  p.g(const [38,88,62,88,58,66,42,66],_ink,2,_shade2,true);
  p.g(const [42,66,58,66,55,48,45,48],_ink,2,_shade2,true);
  p.g(const [45,48,55,48,53,33,47,33],_ink,2,_shade2,true);
  p.g(const [47,33,53,33,52,22,48,22],_ink,2,_shade2,true);
  p.g(const [38.5,66,61.5,66,59.5,69,38.5,69],_ink,1.6,_shade3,true);
  p.g(const [41.5,48,58.5,48,56.5,51,41.5,51],_ink,1.6,_shade3,true);
  p.g(const [43.5,33,56.5,33,54.5,36,43.5,36],_ink,1.6,_shade3,true);
  p.g(const [44.8,22,55.2,22,53.2,25,44.8,25],_ink,1.6,_shade3,true);
  p.e(50,21,4,2,_ink,1.6,_shade3);
  p.a(50,21,4,5,180,180,_ink,1.6,_white,false);
  p.l(43,78,57,78,_ink,0.8);
  p.l(43,58,57,58,_ink,0.8);
  p.l(43,41,57,41,_ink,0.8);
  p.l(43,28,57,28,_ink,0.8);
}

void _f_mon_indiagate(_Pen p) {
  p.g(const [18,86,82,86,82,92,18,92],_ink,2,_shade3,true);
  p.g(const [24,30,76,30,76,86,24,86],_ink,2.2,_shade2,true);
  p.g(const [38,56,62,56,62,86,38,86],_ink,0,_paper,true);
  p.a(50,56,12,14,180,180,_ink,2,_paper,false);
  p.l(38,56,38,86,_ink,2);
  p.l(62,56,62,86,_ink,2);
  p.g(const [20,30,80,30,80,24,20,24],_ink,2,_shade3,true);
  p.g(const [30,24,70,24,70,18,30,18],_ink,2,_shade3,true);
  p.e(50,16,5,3,_ink,1.6,_shade3);
  p.l(28,40,28,52,_ink,1);
  p.l(72,40,72,52,_ink,1);
}

void _f_mon_charminar(_Pen p) {
  p.g(const [16,88,84,88,84,93,16,93],_ink,2,_shade3,true);
  p.g(const [22,46,78,46,78,88,22,88],_ink,2.2,_shade2,true);
  p.g(const [38,62,62,62,62,88,38,88],_ink,0,_paper,true);
  p.a(50,62,12,14,180,180,_ink,2,_paper,false);
  p.l(38,62,38,88,_ink,2);
  p.l(62,62,62,88,_ink,2);
  p.l(22,56,78,56,_ink,1.4);
  p.g(const [36.5,36,41.5,36,41,46,37,46],_ink,1.4,_shade3,true);
  p.e(39,36,3.2,1.4,_ink,1,_shade3);
  p.a(39,32.85,2.6,2.73,165,210,_ink,2,_white,false);
  p.l(37.65,34.28,37.96,34.8,_ink,2);
  p.l(40.35,34.28,40.04,34.8,_ink,2);
  p.l(39,29.73,39,28.43,_ink,1.6);
  p.e(39,29.86,0.36,0.36,_ink,1.4,_ink);
  p.g(const [58.5,36,63.5,36,63,46,59,46],_ink,1.4,_shade3,true);
  p.e(61,36,3.2,1.4,_ink,1,_shade3);
  p.a(61,32.85,2.6,2.73,165,210,_ink,2,_white,false);
  p.l(59.65,34.28,59.96,34.8,_ink,2);
  p.l(62.35,34.28,62.04,34.8,_ink,2);
  p.l(61,29.73,61,28.43,_ink,1.6);
  p.e(61,29.86,0.36,0.36,_ink,1.4,_ink);
  p.g(const [21,24,29,24,28.5,46,21.5,46],_ink,1.8,_white,true);
  p.e(25,24,5,2,_ink,1.4,_shade3);
  p.a(25,19,4,4.2,165,210,_ink,2,_white,false);
  p.l(22.92,21.2,23.4,22,_ink,2);
  p.l(27.08,21.2,26.6,22,_ink,2);
  p.l(25,14.2,25,12.2,_ink,1.6);
  p.e(25,14.4,0.56,0.56,_ink,1.4,_ink);
  p.l(21,36,29,36,_ink,1);
  p.g(const [71,24,79,24,78.5,46,71.5,46],_ink,1.8,_white,true);
  p.e(75,24,5,2,_ink,1.4,_shade3);
  p.a(75,19,4,4.2,165,210,_ink,2,_white,false);
  p.l(72.92,21.2,73.4,22,_ink,2);
  p.l(77.08,21.2,76.6,22,_ink,2);
  p.l(75,14.2,75,12.2,_ink,1.6);
  p.e(75,14.4,0.56,0.56,_ink,1.4,_ink);
  p.l(71,36,79,36,_ink,1);
}

void _f_mon_redfort(_Pen p) {
  p.g(const [6,46,94,46,94,88,6,88],_ink,2.2,_shade2,true);
  p.g(const [8,46,13,46,13,41,10.5,38,8,41],_ink,1.4,_shade2,true);
  p.g(const [16,46,21,46,21,41,18.5,38,16,41],_ink,1.4,_shade2,true);
  p.g(const [24,46,29,46,29,41,26.5,38,24,41],_ink,1.4,_shade2,true);
  p.g(const [32,46,37,46,37,41,34.5,38,32,41],_ink,1.4,_shade2,true);
  p.g(const [40,46,45,46,45,41,42.5,38,40,41],_ink,1.4,_shade2,true);
  p.g(const [48,46,53,46,53,41,50.5,38,48,41],_ink,1.4,_shade2,true);
  p.g(const [56,46,61,46,61,41,58.5,38,56,41],_ink,1.4,_shade2,true);
  p.g(const [64,46,69,46,69,41,66.5,38,64,41],_ink,1.4,_shade2,true);
  p.g(const [72,46,77,46,77,41,74.5,38,72,41],_ink,1.4,_shade2,true);
  p.g(const [80,46,85,46,85,41,82.5,38,80,41],_ink,1.4,_shade2,true);
  p.g(const [88,46,93,46,93,41,90.5,38,88,41],_ink,1.4,_shade2,true);
  p.g(const [38,56,62,56,62,88,38,88],_ink,2,_shade3,true);
  p.g(const [44,70,56,70,56,88,44,88],_ink,0,_paper,true);
  p.a(50,70,6,7,180,180,_ink,1.8,_paper,false);
  p.l(44,70,44,88,_ink,1.8);
  p.l(56,70,56,88,_ink,1.8);
  p.g(const [29,52,39,52,38,56,30,56],_ink,1.6,_shade3,true);
  p.a(34,48.25,5,5.25,165,210,_ink,2,_white,false);
  p.l(31.4,51,32,52,_ink,2);
  p.l(36.6,51,36,52,_ink,2);
  p.l(34,42.25,34,39.75,_ink,1.6);
  p.e(34,42.5,0.7,0.7,_ink,1.4,_ink);
  p.g(const [61,52,71,52,70,56,62,56],_ink,1.6,_shade3,true);
  p.a(66,48.25,5,5.25,165,210,_ink,2,_white,false);
  p.l(63.4,51,64,52,_ink,2);
  p.l(68.6,51,68,52,_ink,2);
  p.l(66,42.25,66,39.75,_ink,1.6);
  p.e(66,42.5,0.7,0.7,_ink,1.4,_ink);
  p.l(6,88,94,88,_ink,2.2);
}

void _f_mon_gateway(_Pen p) {
  p.g(const [10,86,90,86,90,92,10,92],_ink,2,_shade3,true);
  p.g(const [26,28,74,28,74,86,26,86],_ink,2.2,_shade2,true);
  p.g(const [38,54,62,54,62,86,38,86],_ink,0,_paper,true);
  p.a(50,54,12,16,180,180,_ink,2,_paper,false);
  p.l(38,54,38,86,_ink,2);
  p.l(62,54,62,86,_ink,2);
  p.g(const [15,44,25,44,25,86,15,86],_ink,1.8,_shade3,true);
  p.e(20,44,6,2.5,_ink,1.4,_shade3);
  p.a(20,38.25,5,5.25,165,210,_ink,2,_white,false);
  p.l(17.4,41,18,42,_ink,2);
  p.l(22.6,41,22,42,_ink,2);
  p.l(20,32.25,20,29.75,_ink,1.6);
  p.e(20,32.5,0.7,0.7,_ink,1.4,_ink);
  p.g(const [75,44,85,44,85,86,75,86],_ink,1.8,_shade3,true);
  p.e(80,44,6,2.5,_ink,1.4,_shade3);
  p.a(80,38.25,5,5.25,165,210,_ink,2,_white,false);
  p.l(77.4,41,78,42,_ink,2);
  p.l(82.6,41,82,42,_ink,2);
  p.l(80,32.25,80,29.75,_ink,1.6);
  p.e(80,32.5,0.7,0.7,_ink,1.4,_ink);
  p.g(const [24,28,76,28,76,22,24,22],_ink,2,_shade3,true);
  p.a(50,22,13,9,180,180,_ink,1.8,_shade3,false);
}

void _f_mon_konark(_Pen p) {
  p.e(50,52,34,34,_ink,2.4,_white);
  p.e(50,52,28,28,_ink,1.8,_shade2);
  p.e(50,52,7,7,_ink,2,_shade3);
  p.l(57,52,78,52,_ink,2.2);
  p.l(54.95,56.95,69.8,71.8,_ink,2.2);
  p.l(50,59,50,80,_ink,2.2);
  p.l(45.05,56.95,30.2,71.8,_ink,2.2);
  p.l(43,52,22,52,_ink,2.2);
  p.l(45.05,47.05,30.2,32.2,_ink,2.2);
  p.l(50,45,50,24,_ink,2.2);
  p.l(54.95,47.05,69.8,32.2,_ink,2.2);
  p.l(56.47,54.68,75.87,62.72,_ink,0.9);
  p.l(52.68,58.47,60.72,77.87,_ink,0.9);
  p.l(47.32,58.47,39.28,77.87,_ink,0.9);
  p.l(43.53,54.68,24.13,62.72,_ink,0.9);
  p.l(43.53,49.32,24.13,41.28,_ink,0.9);
  p.l(47.32,45.53,39.28,26.13,_ink,0.9);
  p.l(52.68,45.53,60.72,26.13,_ink,0.9);
  p.l(56.47,49.32,75.87,41.28,_ink,0.9);
  p.e(78.64,63.86,2.2,2.2,_ink,1,_shade3);
  p.e(61.86,80.64,2.2,2.2,_ink,1,_shade3);
  p.e(38.14,80.64,2.2,2.2,_ink,1,_shade3);
  p.e(21.36,63.86,2.2,2.2,_ink,1,_shade3);
  p.e(21.36,40.14,2.2,2.2,_ink,1,_shade3);
  p.e(38.14,23.36,2.2,2.2,_ink,1,_shade3);
  p.e(61.86,23.36,2.2,2.2,_ink,1,_shade3);
  p.e(78.64,40.14,2.2,2.2,_ink,1,_shade3);
  p.l(16,90,84,90,_ink,2);
}

void _f_mon_sanchi(_Pen p) {
  p.l(8,86,92,86,_ink,2.2);
  p.g(const [16,76,84,76,84,86,16,86],_ink,2,_shade3,true);
  p.a(50,76,32,30,180,180,_ink,2.4,_shade2,false);
  p.g(const [42,46,58,46,58,42,42,42],_ink,1.8,_shade3,true);
  p.l(50,42,50,30,_ink,2);
  p.l(41,36,59,36,_ink,1.8);
  p.l(43,32,57,32,_ink,1.8);
  p.l(45,28,55,28,_ink,1.8);
  p.g(const [22,66,26,66,26,86,22,86],_ink,1.6,_white,true);
  p.g(const [74,66,78,66,78,86,74,86],_ink,1.6,_white,true);
  p.l(20,70,80,70,_ink,1.2);
  p.l(20,76,80,76,_ink,1.2);
}

void _f_mon_hawamahal(_Pen p) {
  p.g(const [10,88,90,88,90,93,10,93],_ink,2,_shade3,true);
  p.g(const [12,34,88,34,84,88,16,88],_ink,2.2,_shade2,true);
  p.g(const [13,42,21,42,21,51,13,51],_ink,1.2,_white,true);
  p.a(17,42,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [24,42,32,42,32,51,24,51],_ink,1.2,_white,true);
  p.a(28,42,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [35,42,43,42,43,51,35,51],_ink,1.2,_white,true);
  p.a(39,42,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [46,42,54,42,54,51,46,51],_ink,1.2,_white,true);
  p.a(50,42,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [57,42,65,42,65,51,57,51],_ink,1.2,_white,true);
  p.a(61,42,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [68,42,76,42,76,51,68,51],_ink,1.2,_white,true);
  p.a(72,42,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [79,42,87,42,87,51,79,51],_ink,1.2,_white,true);
  p.a(83,42,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [16,56,24,56,24,65,16,65],_ink,1.2,_white,true);
  p.a(20,56,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [28,56,36,56,36,65,28,65],_ink,1.2,_white,true);
  p.a(32,56,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [40,56,48,56,48,65,40,65],_ink,1.2,_white,true);
  p.a(44,56,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [52,56,60,56,60,65,52,65],_ink,1.2,_white,true);
  p.a(56,56,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [64,56,72,56,72,65,64,65],_ink,1.2,_white,true);
  p.a(68,56,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [76,56,84,56,84,65,76,65],_ink,1.2,_white,true);
  p.a(80,56,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [20,70,28,70,28,79,20,79],_ink,1.2,_white,true);
  p.a(24,70,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [33,70,41,70,41,79,33,79],_ink,1.2,_white,true);
  p.a(37,70,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [46,70,54,70,54,79,46,79],_ink,1.2,_white,true);
  p.a(50,70,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [59,70,67,70,67,79,59,79],_ink,1.2,_white,true);
  p.a(63,70,4,4,180,180,_ink,1.2,_white,false);
  p.g(const [72,70,80,70,80,79,72,79],_ink,1.2,_white,true);
  p.a(76,70,4,4,180,180,_ink,1.2,_white,false);
  p.a(50,34,20,12,180,180,_ink,2,_shade3,false);
  p.l(24,24,24,34,_ink,1);
  p.l(50,24,50,34,_ink,1);
  p.l(76,24,76,34,_ink,1);
}

void _f_app_microscope(_Pen p) {
  p.g(const [22,84,78,84,74,90,26,90],_ink,2.2,_shade3,true);
  p.g(const [58,40,70,40,70,86,58,86],_ink,2.2,_shade2,true);
  p.a(58,52,14,14,270,90,_ink,2.2,null,false);
  p.g(const [34,20,50,20,50,30,34,30],_ink,2.2,_shade3,true);
  p.g(const [36,30,48,30,48,56,36,56],_ink,2.2,_white,true);
  p.g(const [38,56,46,56,44,62,40,62],_ink,2,_shade3,true);
  p.g(const [24,64,60,64,60,70,24,70],_ink,2.2,_shade2,true);
  p.g(const [36,65,50,65,50,67,36,67],_ink,0,_accent,true);
  p.e(42,78,8,5,_ink,2,_white);
  p.l(42,73,42,76,_ink,1.6);
  p.e(64,58,6,6,_ink,2,_white);
  p.e(64,70,4,4,_ink,1.8,_white);
}

void _f_app_testtube(_Pen p) {
  p.l(16,82,84,82,_ink,2);
  p.g(const [30,34,70,34,70,40,30,40],_ink,2,_shade3,true);
  p.g(const [30,76,70,76,70,82,30,82],_ink,2,_shade3,true);
  p.l(32,40,32,76,_ink,1.6);
  p.l(68,40,68,76,_ink,1.6);
  p.g(const [35,30,47,30,47,66,35,66],_ink,1.8,_white,true);
  p.a(41,66,6,6,0,180,_ink,1.8,_white,false);
  p.g(const [35,58,47,58,47,66,35,66],_ink,0,_shade,true);
  p.a(41,66,6,6,0,180,_accent,0,_shade,false);
  p.e(41,30,6,2,_ink,1.6,null);
  p.g(const [53,30,65,30,65,66,53,66],_ink,1.8,_white,true);
  p.a(59,66,6,6,0,180,_ink,1.8,_white,false);
  p.g(const [53,50,65,50,65,66,53,66],_ink,0,_shade,true);
  p.a(59,66,6,6,0,180,_accent,0,_shade,false);
  p.e(59,30,6,2,_ink,1.6,null);
}

void _f_app_thermometer(_Pen p) {
  p.g(const [44,18,56,18,56,70,44,70],_ink,2,_white,true);
  p.a(50,18,6,6,180,180,_ink,2,_white,false);
  p.e(50,78,11,11,_ink,2.2,_accent2);
  p.g(const [47,48,53,48,53,70,47,70],_ink,0,_accent2,true);
  p.l(50,70,50,74,_accent2,5);
  p.l(56,24,62,24,_ink,1);
  p.l(56,29,59,29,_ink,1);
  p.l(56,34,62,34,_ink,1);
  p.l(56,39,59,39,_ink,1);
  p.l(56,44,62,44,_ink,1);
  p.l(56,49,59,49,_ink,1);
  p.l(56,54,62,54,_ink,1);
  p.l(56,59,59,59,_ink,1);
  p.l(56,64,62,64,_ink,1);
}

void _f_app_magnet(_Pen p) {
  p.a(50,52,26,26,180,180,_ink,2.6,null,false);
  p.l(24,52,24,78,_ink,2.6);
  p.l(76,52,76,78,_ink,2.6);
  p.g(const [16,78,32,78,32,88,16,88],_ink,2,_accent2,true);
  p.g(const [68,78,84,78,84,88,68,88],_ink,2,_accent,true);
  p.t('N',24,83,8,_white);
  p.t('S',76,83,8,_white);
  p.a(50,52,18,18,180,180,_ink,1,null,false);
}

void _f_app_prism(_Pen p) {
  p.g(const [50,24,76,70,24,70],_ink,2.2,_shade,true);
  p.l(6,44,40,47,_ink,2);
  p.l(60,52,94,48.4,_accent2,1.8);
  p.l(60,52,94,54.8,_shade2,1.8);
  p.l(60,52,94,61.2,_accent,1.8);
  p.l(60,52,94,67.6,_ink,1.8);
  p.l(40,47,60,52,_ink,1.4);
}

void _f_app_pulley(_Pen p) {
  p.l(10,16,90,16,_ink,2.4);
  p.l(50,16,50,24,_ink,1.8);
  p.e(50,34,10,10,_ink,2.2,_white);
  p.e(50,34,2.5,2.5,_ink,1.6,_ink);
  p.l(40,34,40,62,_ink,1.4);
  p.l(60,34,60,76,_ink,1.4);
  p.g(const [32,62,48,62,48,78,32,78],_ink,2,_shade3,true);
  p.t('W',40,70,8,_ink);
  p.a(50,34,10,10,0,180,_ink,1.4,null,false);
  p.e(60,80,5,5,_ink,1.8,_shade2);
}

void _f_app_circuit(_Pen p) {
  p.g(const [20,30,80,30,80,76,20,76],_ink,1.8,null,false);
  p.l(20,30,20,76,_ink,1.8);
  p.g(const [34,26,40,26,40,34,34,34],_ink,2,_shade3,true);
  p.l(46,24,46,36,_ink,2.6);
  p.t('+',40,20,8,_ink);
  p.t('−',50,20,8,_ink);
  p.l(40,30,46,30,_paper,3);
  p.e(66,76,9,9,_ink,2,_shade2);
  p.g(const [62,84,70,84,70,88,62,88],_ink,1.8,_shade3,true);
  p.l(63,78,66,72,_ink,1.2);
  p.l(66,72,69,78,_ink,1.2);
  p.l(78,76,82,76,_shade2,1.4);
  p.l(72,86.39,74,89.86,_shade2,1.4);
  p.l(60,86.39,58,89.86,_shade2,1.4);
  p.l(54,76,50,76,_shade2,1.4);
  p.l(60,65.61,58,62.14,_shade2,1.4);
  p.l(72,65.61,74,62.14,_shade2,1.4);
}


// --- wildlife, instruments, crops and tools ---------------------------------
//
// Twenty-six were drawn and two thrown away: the paddy panicle came out as a
// broken stick with grains scattered beside it, and the plough read as a
// crane. Three more were rebuilt rather than shipped -- the elephant stood on
// four loose boxes with a flap for a trunk, the cow was a white blob whose
// horns were too small to see, and the cobra sat on what looked like a range
// of hills until it was given proper coils to rise from.
//
// The sugarcane is here deliberately. Baghpat is cane country and he worked
// in Baraut; of every crop in this app it is the one he knows by sight.

void _f_wl_peacock(_Pen p) {
  p.a(50,70,40,34,180,180,_ink,2,_shade,false);
  p.e(18,70,3.4,3.4,_ink,1.2,_shade2);
  p.e(18,70,1.5,1.5,_ink,0,_accent);
  p.e(22.29,56.5,3.4,3.4,_ink,1.2,_shade2);
  p.e(22.29,56.5,1.5,1.5,_ink,0,_accent);
  p.e(34,46.62,3.4,3.4,_ink,1.2,_shade2);
  p.e(34,46.62,1.5,1.5,_ink,0,_accent);
  p.e(50,43,3.4,3.4,_ink,1.2,_shade2);
  p.e(50,43,1.5,1.5,_ink,0,_accent);
  p.e(66,46.62,3.4,3.4,_ink,1.2,_shade2);
  p.e(66,46.62,1.5,1.5,_ink,0,_accent);
  p.e(77.71,56.5,3.4,3.4,_ink,1.2,_shade2);
  p.e(77.71,56.5,1.5,1.5,_ink,0,_accent);
  p.e(82,70,3.4,3.4,_ink,1.2,_shade2);
  p.e(82,70,1.5,1.5,_ink,0,_accent);
  p.l(50,70,22,70,_accent,0.8);
  p.l(50,70,25.75,58.5,_accent,0.8);
  p.l(50,70,36,50.08,_accent,0.8);
  p.l(50,70,50,47,_accent,0.8);
  p.l(50,70,64,50.08,_accent,0.8);
  p.l(50,70,74.25,58.5,_accent,0.8);
  p.l(50,70,78,70,_accent,0.8);
  p.e(50,64,11,13,_ink,2,_accent);
  p.g(const [48,54,52,54,53,40,47,40],_ink,2,_accent,true);
  p.e(50,36,7,6,_ink,2,_accent);
  p.g(const [56,34,64,31,56,37],_ink,1.4,_shade2,true);
  p.l(50,30,50,24,_ink,1.2);
  p.e(50,23,2,2,_ink,1,_shade2);
  p.l(47,31,45,26,_ink,1);
  p.l(53,31,55,26,_ink,1);
  p.e(53,35,1.4,1.4,_ink,0,_ink);
  p.l(47,76,45,86,_ink,1.8);
  p.l(53,76,55,86,_ink,1.8);
}

void _f_wl_elephant(_Pen p) {
  p.g(const [20,56,32,56,31,84,21,84],_ink,2.2,_shade3,true);
  p.a(26,84,5,3,0,180,_ink,2,_shade3,false);
  p.g(const [34,56,46,56,45,84,35,84],_ink,2.2,_shade3,true);
  p.a(40,84,5,3,0,180,_ink,2,_shade3,false);
  p.g(const [52,56,64,56,63,84,53,84],_ink,2.2,_shade3,true);
  p.a(58,84,5,3,0,180,_ink,2,_shade3,false);
  p.g(const [66,56,78,56,77,84,67,84],_ink,2.2,_shade3,true);
  p.a(72,84,5,3,0,180,_ink,2,_shade3,false);
  p.e(44,48,30,22,_ink,2.4,_shade3);
  p.e(74,44,16,17,_ink,2.4,_shade3);
  p.a(66,44,14,16,250,180,_ink,2.2,_shade,false);
  p.g(const [84,50,90,58,89,72,84,80,79,78,83,68,82,58],_ink,2.4,_shade3,true);
  p.a(84,80,5,4,0,180,_ink,2,_shade3,false);
  p.g(const [80,60,88,66,85,69],_ink,1.8,_white,true);
  p.e(80,40,2,2,_ink,0,_ink);
  p.l(14,44,8,36,_ink,2);
  p.e(8,34,2,2.6,_ink,1.4,_ink);
}

void _f_wl_camel(_Pen p) {
  p.e(46,58,26,15,_ink,2.2,_shade2);
  p.a(46,52,14,13,180,180,_ink,2.2,_shade2,false);
  p.g(const [66,54,74,34,80,32,76,52],_ink,2.2,_shade2,true);
  p.e(80,28,9,6,_ink,2.2,_shade2);
  p.g(const [86,26,92,27,86,31],_ink,1.6,_shade2,true);
  p.e(82,26,1.5,1.5,_ink,0,_ink);
  p.l(77,23,79,19,_ink,1.2);
  p.l(83,23,84,19,_ink,1.2);
  p.l(28,70,27,88,_ink,2.4);
  p.l(27,88,31,88,_ink,2);
  p.l(40,70,39,88,_ink,2.4);
  p.l(39,88,43,88,_ink,2);
  p.l(54,70,53,88,_ink,2.4);
  p.l(53,88,57,88,_ink,2);
  p.l(64,70,63,88,_ink,2.4);
  p.l(63,88,67,88,_ink,2);
  p.l(20,54,14,64,_ink,1.6);
}

void _f_wl_cobra(_Pen p) {
  p.e(50,82,30,9,_ink,2.4,_shade2);
  p.e(50,80,19,6,_ink,2.2,_shade2);
  p.a(50,78,10,4,180,180,_ink,1.6,null,false);
  p.g(const [45,80,55,80,54,70,46,70],_ink,2.4,_shade2,true);
  p.g(const [44,76,56,76,62,52,38,52],_ink,2.2,_shade2,true);
  p.a(50,52,12,11,180,180,_ink,2.2,_shade2,false);
  p.e(44,48,3.4,3.4,_ink,1.2,_white);
  p.e(56,48,3.4,3.4,_ink,1.2,_white);
  p.e(50,45,8,6,_ink,2,_shade2);
  p.e(47,44,1.5,1.5,_ink,0,_ink);
  p.e(53,44,1.5,1.5,_ink,0,_ink);
  p.l(50,40,50,34,_accent2,1.4);
  p.l(50,34,47,31,_accent2,1.4);
  p.l(50,34,53,31,_accent2,1.4);
}

void _f_wl_tortoise(_Pen p) {
  p.a(50,64,30,24,180,180,_ink,2.4,_shade2,false);
  p.l(20,64,80,64,_ink,2.2);
  p.e(50,64,20,15,_ink,1.4,null);
  p.l(32.68,56.5,24.02,52,_ink,1.2);
  p.l(40,51.01,35,43.22,_ink,1.2);
  p.l(50,49,50,40,_ink,1.2);
  p.l(60,51.01,65,43.22,_ink,1.2);
  p.l(67.32,56.5,75.98,52,_ink,1.2);
  p.e(84,62,9,7,_ink,2.2,_shade3);
  p.e(87,60,1.5,1.5,_ink,0,_ink);
  p.g(const [24,64,36,64,35,72,25,72],_ink,2,_shade3,true);
  p.g(const [60,64,72,64,71,72,61,72],_ink,2,_shade3,true);
  p.l(16,64,8,60,_ink,2);
}

void _f_wl_parrot(_Pen p) {
  p.l(16,82,84,82,_ink,2.2);
  p.e(50,50,15,19,_ink,2.2,_green);
  p.e(56,34,11,10,_ink,2.2,_green);
  p.g(const [64,32,74,36,64,42],_ink,2,_accent2,true);
  p.a(64,34,5,5,90,120,_ink,1.4,null,false);
  p.e(59,32,2,2,_ink,1.2,_white);
  p.e(59,32,0.9,0.9,_ink,0,_ink);
  p.g(const [46,64,56,64,52,86,44,84],_ink,2.2,_green,true);
  p.a(44,48,9,13,250,140,_ink,1.6,_shade2,false);
  p.l(52,68,52,80,_ink,1.8);
  p.l(48,80,56,80,_ink,1.6);
  p.l(50,26,46,21,_accent2,1.2);
}

void _f_wl_fish(_Pen p) {
  p.a(48,54,30,20,0,180,_ink,2.2,_shade,false);
  p.a(48,54,30,20,180,180,_ink,2.2,_shade,false);
  p.g(const [78,54,92,40,92,68],_ink,2.2,_shade,true);
  p.a(44,34,14,10,180,180,_ink,1.8,_shade2,false);
  p.a(44,74,14,10,0,180,_ink,1.8,_shade2,false);
  p.e(28,48,3.6,3.6,_ink,1.6,_white);
  p.e(28,48,1.6,1.6,_ink,0,_ink);
  p.a(36,54,10,16,110,140,_ink,1.4,null,false);
  p.a(52,54,7,11,110,140,_ink,0.8,null,false);
  p.a(62,54,7,11,110,140,_ink,0.8,null,false);
  p.a(70,54,7,11,110,140,_ink,0.8,null,false);
}

void _f_wl_cow(_Pen p) {
  p.g(const [24,56,32,56,32,84,24,84],_ink,2,_white,true);
  p.g(const [24,80,32,80,32,84,24,84],_ink,0,_ink,true);
  p.g(const [36,56,44,56,44,84,36,84],_ink,2,_white,true);
  p.g(const [36,80,44,80,44,84,36,84],_ink,0,_ink,true);
  p.g(const [54,56,62,56,62,84,54,84],_ink,2,_white,true);
  p.g(const [54,80,62,80,62,84,54,84],_ink,0,_ink,true);
  p.g(const [66,56,74,56,74,84,66,84],_ink,2,_white,true);
  p.g(const [66,80,74,80,74,84,66,84],_ink,0,_ink,true);
  p.e(44,48,28,18,_ink,2.4,_white);
  p.a(46,36,13,11,180,180,_ink,2.4,_shade3,false);
  p.g(const [68,40,80,36,86,48,78,58,68,56],_ink,2.4,_white,true);
  p.g(const [68,52,76,58,70,64],_ink,2.2,_white,true);
  p.e(85,50,5,4,_ink,2,_shade3);
  p.a(72,30,9,10,30,120,_ink,2.4,null,false);
  p.a(84,30,9,10,30,120,_ink,2.4,null,false);
  p.e(79,45,1.8,1.8,_ink,0,_ink);
  p.a(68,42,6,4,120,140,_ink,2,_shade3,false);
  p.l(16,42,12,70,_ink,2);
  p.e(12,73,2.6,4,_ink,1.6,_ink);
  p.e(36,52,8,5,_ink,0,_shade3);
}

void _f_mu_sitar(_Pen p) {
  p.e(42,76,20,17,_ink,2.4,_shade2);
  p.a(42,76,13,11,180,180,_ink,1.2,null,false);
  p.g(const [38,60,52,58,60,24,50,22],_ink,2.4,_shade3,true);
  p.l(39,58,53,56,_ink,1);
  p.l(40.83,52.45,53.7,50.61,_ink,1);
  p.l(42.67,46.89,54.4,45.22,_ink,1);
  p.l(44.5,41.34,55.1,39.83,_ink,1);
  p.l(46.33,35.79,55.8,34.44,_ink,1);
  p.l(48.17,30.23,56.5,29.05,_ink,1);
  p.l(50,24.68,57.2,23.66,_ink,1);
  p.l(44,60,55,25,_ink,0.8);
  p.l(47,60,57,25,_ink,0.8);
  p.g(const [46,22,62,18,64,24,48,28],_ink,2,_shade3,true);
  p.e(52,16,2.4,2.4,_ink,1.4,_shade2);
  p.e(58,14,2.4,2.4,_ink,1.4,_shade2);
  p.e(62,22,2.4,2.4,_ink,1.4,_shade2);
  p.e(34,74,4,4,_ink,1.4,_ink);
}

void _f_mu_harmonium(_Pen p) {
  p.g(const [10,44,90,44,90,78,10,78],_ink,2.4,_shade2,true);
  p.g(const [10,44,90,44,84,36,16,36],_ink,2.2,_shade3,true);
  p.g(const [18,58,74,58,74,70,18,70],_ink,1.8,_white,true);
  p.l(22,58,22,70,_ink,1);
  p.l(29,58,29,70,_ink,1);
  p.l(36,58,36,70,_ink,1);
  p.l(43,58,43,70,_ink,1);
  p.l(50,58,50,70,_ink,1);
  p.l(57,58,57,70,_ink,1);
  p.l(64,58,64,70,_ink,1);
  p.l(71,58,71,70,_ink,1);
  p.g(const [22,58,26,58,26,65,22,65],_ink,0,_ink,true);
  p.g(const [29,58,33,58,33,65,29,65],_ink,0,_ink,true);
  p.g(const [43,58,47,58,47,65,43,65],_ink,0,_ink,true);
  p.g(const [50,58,54,58,54,65,50,65],_ink,0,_ink,true);
  p.g(const [57,58,61,58,61,65,57,65],_ink,0,_ink,true);
  p.l(20,46,20,54,_ink,1.2);
  p.l(29,46,29,54,_ink,1.2);
  p.l(38,46,38,54,_ink,1.2);
  p.l(47,46,47,54,_ink,1.2);
  p.l(56,46,56,54,_ink,1.2);
  p.l(65,46,65,54,_ink,1.2);
  p.l(74,46,74,54,_ink,1.2);
  p.g(const [78,58,86,58,86,72,78,72],_ink,1.8,_shade3,true);
  p.l(10,78,90,78,_ink,2.4);
}

void _f_mu_flute(_Pen p) {
  p.g(const [10,46,90,46,90,56,10,56],_ink,2.4,_shade2,true);
  p.e(10,51,3,5,_ink,2,_shade3);
  p.e(90,51,3,5,_ink,2,_shade3);
  p.e(22,51,3.2,3.2,_ink,1.6,_ink);
  p.e(40,51,2.6,2.6,_ink,1.4,_ink);
  p.e(50,51,2.6,2.6,_ink,1.4,_ink);
  p.e(60,51,2.6,2.6,_ink,1.4,_ink);
  p.e(70,51,2.6,2.6,_ink,1.4,_ink);
  p.e(80,51,2.6,2.6,_ink,1.4,_ink);
  p.l(32,46,32,56,_ink,1);
  p.l(86,46,86,56,_ink,1);
  p.l(16,62,84,62,_shade3,1);
}

void _f_mu_dholak(_Pen p) {
  p.g(const [22,34,78,34,86,50,78,66,22,66,14,50],_ink,2.4,_shade2,true);
  p.e(18,50,7,17,_ink,2.2,_white);
  p.e(82,50,7,17,_ink,2.2,_white);
  p.l(20,36,80,38,_accent2,1);
  p.l(20,40.6,80,40.6,_accent2,1);
  p.l(20,45.2,80,47.2,_accent2,1);
  p.l(20,49.8,80,49.8,_accent2,1);
  p.l(20,54.4,80,56.4,_accent2,1);
  p.l(20,59,80,59,_accent2,1);
  p.l(20,63.6,80,65.6,_accent2,1);
  p.e(18,50,3,7,_ink,1.2,_shade3);
  p.l(10,74,90,74,_ink,1.6);
}

void _f_mu_shehnai(_Pen p) {
  p.g(const [46,16,54,16,58,62,42,62],_ink,2.4,_shade3,true);
  p.g(const [42,62,58,62,70,84,30,84],_ink,2.4,_shade2,true);
  p.a(50,84,20,5,0,180,_ink,2,_shade2,false);
  p.g(const [47,10,53,10,54,16,46,16],_ink,2,_shade2,true);
  p.e(50,28,2.2,2.2,_ink,1.2,_ink);
  p.e(50,36,2.2,2.2,_ink,1.2,_ink);
  p.e(50,44,2.2,2.2,_ink,1.2,_ink);
  p.e(50,52,2.2,2.2,_ink,1.2,_ink);
  p.l(44,66,56,66,_ink,1);
}

void _f_mu_manjira(_Pen p) {
  p.e(32,46,17,17,_ink,2.4,_shade2);
  p.e(32,46,8,8,_ink,1.4,_shade3);
  p.e(32,46,3,3,_ink,1.2,_ink);
  p.e(68,62,17,17,_ink,2.4,_shade2);
  p.e(68,62,8,8,_ink,1.4,_shade3);
  p.e(68,62,3,3,_ink,1.2,_ink);
  p.g(const [32,43,40,30,56,28,68,45,68,59],_accent2,2,null,false);
  p.a(46,34,8,7,200,140,_accent2,1.6,null,false);
}

void _f_cr_sugarcane(_Pen p) {
  p.g(const [37,20.7,45,20.7,42,88,34,88],_ink,2,_shade2,true);
  p.l(36.57,28,44.57,28,_ink,1.4);
  p.l(36.14,38,44.14,38,_ink,1.4);
  p.l(35.71,48,43.71,48,_ink,1.4);
  p.l(35.29,58,43.29,58,_ink,1.4);
  p.l(34.86,68,42.86,68,_ink,1.4);
  p.l(34.43,78,42.43,78,_ink,1.4);
  p.g(const [46,18,54,18,54,88,46,88],_ink,2,_shade2,true);
  p.l(46,28,54,28,_ink,1.4);
  p.l(46,38,54,38,_ink,1.4);
  p.l(46,48,54,48,_ink,1.4);
  p.l(46,58,54,58,_ink,1.4);
  p.l(46,68,54,68,_ink,1.4);
  p.l(46,78,54,78,_ink,1.4);
  p.g(const [55,20.7,63,20.7,66,88,58,88],_ink,2,_shade2,true);
  p.l(55.43,28,63.43,28,_ink,1.4);
  p.l(55.86,38,63.86,38,_ink,1.4);
  p.l(56.29,48,64.29,48,_ink,1.4);
  p.l(56.71,58,64.71,58,_ink,1.4);
  p.l(57.14,68,65.14,68,_ink,1.4);
  p.l(57.57,78,65.57,78,_ink,1.4);
  p.a(30,40,26,30,300,70,_green,2.4,null,false);
  p.a(70,40,26,30,150,70,_green,2.4,null,false);
  p.a(34,26,22,26,310,60,_green,2,null,false);
  p.a(66,26,22,26,170,60,_green,2,null,false);
}

void _f_cr_wheat(_Pen p) {
  p.l(50,52,50,90,_ink,2.4);
  p.e(45,23,4.5,3.4,_ink,1.6,_shade2);
  p.l(42,21,37,12,_ink,1);
  p.e(55,23,4.5,3.4,_ink,1.6,_shade2);
  p.l(58,21,63,12,_ink,1);
  p.e(45,29,4.5,3.4,_ink,1.6,_shade2);
  p.l(42,27,37,18,_ink,1);
  p.e(55,29,4.5,3.4,_ink,1.6,_shade2);
  p.l(58,27,63,18,_ink,1);
  p.e(45,35,4.5,3.4,_ink,1.6,_shade2);
  p.l(42,33,37,24,_ink,1);
  p.e(55,35,4.5,3.4,_ink,1.6,_shade2);
  p.l(58,33,63,24,_ink,1);
  p.e(45,41,4.5,3.4,_ink,1.6,_shade2);
  p.l(42,39,37,30,_ink,1);
  p.e(55,41,4.5,3.4,_ink,1.6,_shade2);
  p.l(58,39,63,30,_ink,1);
  p.e(45,47,4.5,3.4,_ink,1.6,_shade2);
  p.l(42,45,37,36,_ink,1);
  p.e(55,47,4.5,3.4,_ink,1.6,_shade2);
  p.l(58,45,63,36,_ink,1);
  p.e(45,53,4.5,3.4,_ink,1.6,_shade2);
  p.l(42,51,37,42,_ink,1);
  p.e(55,53,4.5,3.4,_ink,1.6,_shade2);
  p.l(58,51,63,42,_ink,1);
  p.e(50,16,4,5,_ink,1.6,_shade2);
  p.l(50,14,50,6,_ink,1);
  p.a(38,66,16,14,300,70,_green,2,null,false);
  p.a(62,74,16,14,150,70,_green,2,null,false);
}

void _f_cr_maize(_Pen p) {
  p.g(const [34,30,66,30,62,86,38,86],_ink,2.4,_shade2,true);
  p.e(39,36,3,2.6,_ink,0.9,null);
  p.e(46.4,36,3,2.6,_ink,0.9,null);
  p.e(53.8,36,3,2.6,_ink,0.9,null);
  p.e(61.2,36,3,2.6,_ink,0.9,null);
  p.e(39,42.5,3,2.6,_ink,0.9,null);
  p.e(46.4,42.5,3,2.6,_ink,0.9,null);
  p.e(53.8,42.5,3,2.6,_ink,0.9,null);
  p.e(61.2,42.5,3,2.6,_ink,0.9,null);
  p.e(39,49,3,2.6,_ink,0.9,null);
  p.e(46.4,49,3,2.6,_ink,0.9,null);
  p.e(53.8,49,3,2.6,_ink,0.9,null);
  p.e(61.2,49,3,2.6,_ink,0.9,null);
  p.e(39,55.5,3,2.6,_ink,0.9,null);
  p.e(46.4,55.5,3,2.6,_ink,0.9,null);
  p.e(53.8,55.5,3,2.6,_ink,0.9,null);
  p.e(61.2,55.5,3,2.6,_ink,0.9,null);
  p.e(39,62,3,2.6,_ink,0.9,null);
  p.e(46.4,62,3,2.6,_ink,0.9,null);
  p.e(53.8,62,3,2.6,_ink,0.9,null);
  p.e(61.2,62,3,2.6,_ink,0.9,null);
  p.e(39,68.5,3,2.6,_ink,0.9,null);
  p.e(46.4,68.5,3,2.6,_ink,0.9,null);
  p.e(53.8,68.5,3,2.6,_ink,0.9,null);
  p.e(61.2,68.5,3,2.6,_ink,0.9,null);
  p.e(39,75,3,2.6,_ink,0.9,null);
  p.e(46.4,75,3,2.6,_ink,0.9,null);
  p.e(53.8,75,3,2.6,_ink,0.9,null);
  p.e(61.2,75,3,2.6,_ink,0.9,null);
  p.e(39,81.5,3,2.6,_ink,0.9,null);
  p.e(46.4,81.5,3,2.6,_ink,0.9,null);
  p.e(53.8,81.5,3,2.6,_ink,0.9,null);
  p.e(61.2,81.5,3,2.6,_ink,0.9,null);
  p.g(const [34,34,22,46,20,72,32,60],_ink,2.2,_green,true);
  p.g(const [66,34,78,46,80,72,68,60],_ink,2.2,_green,true);
  p.a(50,28,10,8,200,140,_accent2,1,null,false);
  p.a(50,28,12,8,208,140,_accent2,1,null,false);
  p.a(50,28,14,8,216,140,_accent2,1,null,false);
  p.a(50,28,16,8,224,140,_accent2,1,null,false);
  p.a(50,28,18,8,232,140,_accent2,1,null,false);
}

void _f_cr_mustard(_Pen p) {
  p.l(50,46,50,90,_ink,2.4);
  p.l(50,50,34,36,_ink,1.6);
  p.e(38,36,3,3,_ink,1,_shade2);
  p.e(35.24,39.8,3,3,_ink,1,_shade2);
  p.e(30.76,38.35,3,3,_ink,1,_shade2);
  p.e(30.76,33.65,3,3,_ink,1,_shade2);
  p.e(35.24,32.2,3,3,_ink,1,_shade2);
  p.e(34,36,2.4,2.4,_ink,0,_accent2);
  p.l(50,50,66,36,_ink,1.6);
  p.e(70,36,3,3,_ink,1,_shade2);
  p.e(67.24,39.8,3,3,_ink,1,_shade2);
  p.e(62.76,38.35,3,3,_ink,1,_shade2);
  p.e(62.76,33.65,3,3,_ink,1,_shade2);
  p.e(67.24,32.2,3,3,_ink,1,_shade2);
  p.e(66,36,2.4,2.4,_ink,0,_accent2);
  p.l(50,50,40,22,_ink,1.6);
  p.e(44,22,3,3,_ink,1,_shade2);
  p.e(41.24,25.8,3,3,_ink,1,_shade2);
  p.e(36.76,24.35,3,3,_ink,1,_shade2);
  p.e(36.76,19.65,3,3,_ink,1,_shade2);
  p.e(41.24,18.2,3,3,_ink,1,_shade2);
  p.e(40,22,2.4,2.4,_ink,0,_accent2);
  p.l(50,50,60,22,_ink,1.6);
  p.e(64,22,3,3,_ink,1,_shade2);
  p.e(61.24,25.8,3,3,_ink,1,_shade2);
  p.e(56.76,24.35,3,3,_ink,1,_shade2);
  p.e(56.76,19.65,3,3,_ink,1,_shade2);
  p.e(61.24,18.2,3,3,_ink,1,_shade2);
  p.e(60,22,2.4,2.4,_ink,0,_accent2);
  p.l(50,50,50,14,_ink,1.6);
  p.e(54,14,3,3,_ink,1,_shade2);
  p.e(51.24,17.8,3,3,_ink,1,_shade2);
  p.e(46.76,16.35,3,3,_ink,1,_shade2);
  p.e(46.76,11.65,3,3,_ink,1,_shade2);
  p.e(51.24,10.2,3,3,_ink,1,_shade2);
  p.e(50,14,2.4,2.4,_ink,0,_accent2);
  p.a(34,68,16,14,300,70,_green,2,null,false);
  p.a(66,74,16,14,150,70,_green,2,null,false);
}

void _f_cr_cotton(_Pen p) {
  p.l(50,44,50,90,_ink,2.4);
  p.l(50,60,32,52,_ink,1.8);
  p.l(50,70,70,62,_ink,1.8);
  p.e(43.66,27.69,7.8,7.8,_ink,1.8,_white);
  p.e(50,23.25,7.8,7.8,_ink,1.8,_white);
  p.e(56.34,27.69,7.8,7.8,_ink,1.8,_white);
  p.e(50,36.75,7.8,7.8,_ink,1.8,_white);
  p.e(50,30,6.3,6.3,_ink,1.4,_white);
  p.g(const [50,30,39.81,41,36.36,37.88,35.37,33.33],_ink,1.2,_accent2,true);
  p.g(const [50,30,45.57,15.67,50,14.25,54.43,15.67],_ink,1.2,_accent2,true);
  p.g(const [50,30,64.63,33.33,63.64,37.88,60.19,41],_ink,1.2,_accent2,true);
  p.e(27.35,46.31,5.72,5.72,_ink,1.8,_white);
  p.e(32,43.05,5.72,5.72,_ink,1.8,_white);
  p.e(36.65,46.31,5.72,5.72,_ink,1.8,_white);
  p.e(32,52.95,5.72,5.72,_ink,1.8,_white);
  p.e(32,48,4.62,4.62,_ink,1.4,_white);
  p.g(const [32,48,24.52,56.07,22,53.77,21.27,50.44],_ink,1.2,_accent2,true);
  p.g(const [32,48,28.75,37.49,32,36.45,35.25,37.49],_ink,1.2,_accent2,true);
  p.g(const [32,48,42.73,50.44,42,53.77,39.48,56.07],_ink,1.2,_accent2,true);
  p.e(65.35,56.31,5.72,5.72,_ink,1.8,_white);
  p.e(70,53.05,5.72,5.72,_ink,1.8,_white);
  p.e(74.65,56.31,5.72,5.72,_ink,1.8,_white);
  p.e(70,62.95,5.72,5.72,_ink,1.8,_white);
  p.e(70,58,4.62,4.62,_ink,1.4,_white);
  p.g(const [70,58,62.52,66.07,60,63.77,59.27,60.44],_ink,1.2,_accent2,true);
  p.g(const [70,58,66.75,47.49,70,46.45,73.25,47.49],_ink,1.2,_accent2,true);
  p.g(const [70,58,80.73,60.44,80,63.77,77.48,66.07],_ink,1.2,_accent2,true);
}

void _f_tl_sickle(_Pen p) {
  p.a(54,52,30,30,120,170,_ink,3.2,null,false);
  p.a(54,52,24,24,125,160,_ink,1.2,null,false);
  p.g(const [26,70,34,64,46,82,38,88],_ink,2.4,_accent2,true);
  p.l(30,72,42,84,_ink,1);
}

void _f_tl_axe(_Pen p) {
  p.g(const [40,66,50,30,58,28,56,70],_ink,2.6,_accent2,true);
  p.g(const [52,18,72,14,82,28,74,40,54,34],_ink,2.6,_shade3,true);
  p.a(78,27,10,13,290,140,_ink,2.2,_shade3,false);
  p.l(56,22,58,36,_ink,1.4);
  p.g(const [38,66,58,62,60,74,40,78],_ink,2.2,_accent2,true);
}

void _f_tl_hammer(_Pen p) {
  p.g(const [44,30,56,30,54,86,46,86],_ink,2.6,_accent2,true);
  p.g(const [30,18,62,18,62,34,30,34],_ink,2.6,_shade3,true);
  p.g(const [62,20,74,24,74,30,62,32],_ink,2.4,_shade3,true);
  p.a(70,27,8,8,250,130,_ink,2,null,false);
  p.l(34,20,34,32,_ink,1.2);
  p.l(45,70,55,70,_ink,1);
  p.l(45,76,55,76,_ink,1);
  p.l(45,82,55,82,_ink,1);
}

void _f_tl_saw(_Pen p) {
  p.g(const [24,34,86,30,88,44,26,50],_ink,2.4,_shade3,true);
  p.g(const [27,49,29,53,31,49],_ink,1.2,_shade3,true);
  p.g(const [30.8,49,32.8,53,34.8,49],_ink,1.2,_shade3,true);
  p.g(const [34.6,49,36.6,53,38.6,49],_ink,1.2,_shade3,true);
  p.g(const [38.4,49,40.4,53,42.4,49],_ink,1.2,_shade3,true);
  p.g(const [42.2,49,44.2,53,46.2,49],_ink,1.2,_shade3,true);
  p.g(const [46,49,48,53,50,49],_ink,1.2,_shade3,true);
  p.g(const [49.8,49,51.8,53,53.8,49],_ink,1.2,_shade3,true);
  p.g(const [53.6,49,55.6,53,57.6,49],_ink,1.2,_shade3,true);
  p.g(const [57.4,49,59.4,53,61.4,49],_ink,1.2,_shade3,true);
  p.g(const [61.2,49,63.2,53,65.2,49],_ink,1.2,_shade3,true);
  p.g(const [65,49,67,53,69,49],_ink,1.2,_shade3,true);
  p.g(const [68.8,49,70.8,53,72.8,49],_ink,1.2,_shade3,true);
  p.g(const [72.6,49,74.6,53,76.6,49],_ink,1.2,_shade3,true);
  p.g(const [76.4,49,78.4,53,80.4,49],_ink,1.2,_shade3,true);
  p.g(const [80.2,49,82.2,53,84.2,49],_ink,1.2,_shade3,true);
  p.g(const [84,49,86,53,88,49],_ink,1.2,_shade3,true);
  p.g(const [10,30,26,32,26,54,10,56],_ink,2.4,_accent2,true);
  p.a(18,43,7,9,0,360,_ink,2,_paper,false);
  p.l(30,38,82,35,_ink,1);
}

void _f_tl_spade(_Pen p) {
  p.l(50,10,50,56,_ink,3);
  p.g(const [44,10,56,10,56,18,44,18],_ink,2.2,_accent2,true);
  p.g(const [40,56,60,56,62,78,38,78],_ink,2.6,_shade3,true);
  p.a(50,78,12,10,0,180,_ink,2.4,_shade3,false);
  p.l(50,58,50,84,_ink,1.2);
  p.g(const [44,50,56,50,56,56,44,56],_ink,2,_shade3,true);
}


// --- his childhood, his kitchen, the road and the house ----------------------
//
// Twenty-two drawn, one thrown away. The swing was a plank on two strings and
// read as a table; a swing with nobody on it is not a swing. Two more were
// rebuilt: the tongs were an inverted U with no hinge and no grip, and the
// charpai had long legs and a plain top, which makes a table and not a cot --
// it is the woven tape across the whole frame that says charpai.
//
// The kite, the top and the doll are here for the same reason the sugarcane
// is: they are what a boy in Baoli in the nineteen-forties had to hand.

void _f_ch_patang(_Pen p) {
  p.g(const [50,10,86,46,50,82,14,46],_ink,2.4,_shade2,true);
  p.l(50,10,50,82,_ink,1.4);
  p.l(14,46,86,46,_ink,1.4);
  p.g(const [50,82,44,90,56,94,48,100],_ink,2,null,false);
  p.l(50,82,50,88,_ink,1.2);
  p.a(30,62,26,26,300,50,_ink,1.2,null,false);
}

void _f_ch_lattu(_Pen p) {
  p.g(const [26,30,74,30,62,62,38,62],_ink,2.4,_accent2,true);
  p.e(50,30,24,7,_ink,2.2,_shade2);
  p.g(const [44,62,56,62,52,80,48,80],_ink,2.2,_shade3,true);
  p.l(50,80,50,88,_ink,2);
  p.a(50,46,16,10,200,140,_ink,1.2,null,false);
  p.a(50,52,14,9,200,140,_ink,1.2,null,false);
}

void _f_ch_gudiya(_Pen p) {
  p.e(50,24,13,14,_ink,2.2,_shade2);
  p.a(50,18,13,10,180,180,_ink,2,_accent2,false);
  p.e(45,24,1.6,1.6,_ink,0,_ink);
  p.e(55,24,1.6,1.6,_ink,0,_ink);
  p.a(50,28,5,4,0,180,_ink,1.4,null,false);
  p.g(const [42,38,58,38,66,72,34,72],_ink,2.2,_shade,true);
  p.l(42,40,28,56,_ink,2.2);
  p.l(58,40,72,56,_ink,2.2);
  p.e(27,58,3,3,_ink,1.6,_shade2);
  p.e(73,58,3,3,_ink,1.6,_shade2);
  p.l(44,72,42,86,_ink,2.2);
  p.l(56,72,58,86,_ink,2.2);
  p.a(42,88,4,3,0,180,_ink,1.8,_shade2,false);
  p.a(58,88,4,3,0,180,_ink,1.8,_shade2,false);
}

void _f_kt_thali(_Pen p) {
  p.e(50,54,38,26,_ink,2.4,_shade3);
  p.e(50,54,30,19,_ink,1.6,_white);
  p.e(34,48,7,4.34,_ink,1.6,_shade2);
  p.e(52,45,6,3.72,_ink,1.6,_shade2);
  p.e(66,52,6.5,4.03,_ink,1.6,_shade2);
  p.e(50,66,9,4,_ink,1.4,_shade2);
  p.a(50,54,38,26,0,180,_ink,1.2,null,false);
}

void _f_kt_lota(_Pen p) {
  p.e(50,64,22,20,_ink,2.4,_shade2);
  p.g(const [40,46,60,46,56,38,44,38],_ink,2.2,_shade2,true);
  p.e(50,37,11,4,_ink,2.2,_shade3);
  p.a(50,64,15,13,200,100,_accent2,1.2,null,false);
  p.e(50,84,14,4,_ink,1.4,_shade3);
}

void _f_kt_kadhai(_Pen p) {
  p.a(50,44,30,26,0,180,_ink,2.6,_shade3,false);
  p.l(20,44,80,44,_ink,2.4);
  p.e(50,44,30,6,_ink,1.6,_shade3);
  p.e(16,44,7,7,_ink,2.4,null);
  p.e(84,44,7,7,_ink,2.4,null);
  p.a(50,44,22,19,20,140,_ink,1,null,false);
}

void _f_kt_tawa(_Pen p) {
  p.e(44,56,32,12,_ink,2.4,_shade3);
  p.g(const [12,56,76,56,76,62,12,62],_ink,0,_shade3,true);
  p.e(44,62,32,12,_ink,2.4,_shade3);
  p.l(76,59,94,66,_ink,3);
  p.e(94,67,3.5,3.5,_ink,2,_accent2);
}

void _f_kt_chimta(_Pen p) {
  p.a(50,20,9,9,180,180,_ink,3.4,null,false);
  p.g(const [41,20,47,20,34,78,26,76],_ink,2.6,_shade3,true);
  p.g(const [59,20,53,20,66,78,74,76],_ink,2.6,_shade3,true);
  p.g(const [22,74,40,80,38,88,18,82],_ink,2.4,_shade3,true);
  p.g(const [78,74,60,80,62,88,82,82],_ink,2.4,_shade3,true);
  p.l(44,44,56,44,_ink,2.2);
  p.e(50,44,4,3,_ink,2,null);
}

void _f_kt_belan(_Pen p) {
  p.g(const [24,44,76,44,76,58,24,58],_ink,2.4,_accent2,true);
  p.e(24,51,5,7,_ink,2.2,_accent2);
  p.e(76,51,5,7,_ink,2.2,_accent2);
  p.g(const [8,48,24,48,24,54,8,54],_ink,2.2,_accent2,true);
  p.g(const [76,48,92,48,92,54,76,54],_ink,2.2,_accent2,true);
  p.e(8,51,3,3,_ink,1.8,_accent2);
  p.e(92,51,3,3,_ink,1.8,_accent2);
  p.l(40,44,40,58,_ink,0.8);
  p.l(60,44,60,58,_ink,0.8);
}

void _f_bd_ullu(_Pen p) {
  p.e(50,56,24,28,_ink,2.4,_accent2);
  p.g(const [30,34,38,20,44,34],_ink,2.2,_accent2,true);
  p.g(const [70,34,62,20,56,34],_ink,2.2,_accent2,true);
  p.e(41,44,9,9,_ink,2.2,_white);
  p.e(59,44,9,9,_ink,2.2,_white);
  p.e(41,44,4,4,_ink,0,_ink);
  p.e(59,44,4,4,_ink,0,_ink);
  p.g(const [50,50,54,56,46,56],_ink,1.8,_shade2,true);
  p.a(50,62,14,6,180,180,_ink,1,null,false);
  p.a(50,70,14,6,180,180,_ink,1,null,false);
  p.a(50,78,14,6,180,180,_ink,1,null,false);
  p.l(16,86,84,86,_ink,2.2);
  p.l(44,82,42,86,_ink,2);
  p.l(56,82,58,86,_ink,2);
}

void _f_bd_kabootar(_Pen p) {
  p.e(46,56,24,17,_ink,2.4,_shade3);
  p.e(70,42,12,11,_ink,2.4,_shade3);
  p.g(const [80,42,88,45,80,48],_ink,1.8,_shade2,true);
  p.e(73,39,1.8,1.8,_ink,0,_ink);
  p.a(44,52,16,11,190,140,_ink,2,_white,false);
  p.g(const [22,56,8,50,10,62],_ink,2.2,_shade3,true);
  p.l(44,72,42,84,_ink,1.8);
  p.l(52,72,54,84,_ink,1.8);
  p.l(38,84,46,84,_ink,1.6);
  p.l(50,84,58,84,_ink,1.6);
}

void _f_bd_murga(_Pen p) {
  p.e(46,58,22,19,_ink,2.4,_accent2);
  p.e(66,38,12,12,_ink,2.4,_accent2);
  p.a(60,24,4,5,180,180,_ink,2,_red,false);
  p.a(66,21,4,5,180,180,_ink,2,_red,false);
  p.a(72,24,4,5,180,180,_ink,2,_red,false);
  p.g(const [76,38,86,41,76,45],_ink,1.8,_shade2,true);
  p.a(70,50,4,5,0,180,_ink,1.8,_red,false);
  p.e(69,35,1.8,1.8,_ink,0,_ink);
  p.a(42,54,15,12,190,140,_ink,2,_shade2,false);
  p.a(24,46,18,22,200,70,_ink,2.2,null,false);
  p.a(24,46,18,22,215,70,_ink,2.2,null,false);
  p.a(24,46,18,22,230,70,_ink,2.2,null,false);
  p.l(44,76,42,88,_ink,2);
  p.l(54,76,56,88,_ink,2);
}

void _f_bd_batakh(_Pen p) {
  p.l(8,78,92,78,_accent,1.6);
  p.a(8,78,84,10,180,180,_accent,1,null,false);
  p.e(44,64,26,16,_ink,2.4,_white);
  p.e(68,44,12,11,_ink,2.4,_white);
  p.g(const [78,44,92,42,92,48,78,49],_ink,2,_shade2,true);
  p.e(71,41,1.8,1.8,_ink,0,_ink);
  p.g(const [64,52,72,52,70,58],_ink,2,_white,true);
  p.a(42,60,16,11,190,140,_ink,1.8,_shade3,false);
  p.g(const [20,62,8,58,12,70],_ink,2.2,_white,true);
}

void _f_vh_naav(_Pen p) {
  p.l(6,76,94,76,_accent,1.6);
  p.a(6,76,88,8,180,180,_accent,1,null,false);
  p.g(const [14,60,86,60,74,78,26,78],_ink,2.6,_accent2,true);
  p.l(20,66,80,66,_ink,1.2);
  p.l(50,60,50,16,_ink,2.4);
  p.g(const [50,20,78,50,50,50],_ink,2.2,_white,true);
  p.l(26,64,10,54,_ink,2.2);
}

void _f_vh_railgadi(_Pen p) {
  p.l(4,86,96,86,_ink,2.4);
  p.l(12,86,12,90,_ink,1.4);
  p.l(28,86,28,90,_ink,1.4);
  p.l(44,86,44,90,_ink,1.4);
  p.l(60,86,60,90,_ink,1.4);
  p.l(76,86,76,90,_ink,1.4);
  p.l(92,86,92,90,_ink,1.4);
  p.g(const [52,38,88,38,88,76,52,76],_ink,2.4,_accent2,true);
  p.g(const [58,44,82,44,82,58,58,58],_ink,1.8,_shade,true);
  p.g(const [20,48,52,48,52,76,20,76],_ink,2.4,_shade3,true);
  p.e(20,62,8,14,_ink,2.2,_shade3);
  p.g(const [26,30,38,30,36,48,28,48],_ink,2.2,_accent2,true);
  p.e(30,24,5,4,_ink,1.2,null);
  p.e(26,19,6,4.8,_ink,1.2,null);
  p.e(22,14,7,5.6,_ink,1.2,null);
  p.e(18,9,8,6.4,_ink,1.2,null);
  p.e(30,78,8,8,_ink,2.2,_white);
  p.e(46,78,8,8,_ink,2.2,_white);
  p.e(66,78,8,8,_ink,2.2,_white);
  p.e(80,78,8,8,_ink,2.2,_white);
  p.e(30,78,2.5,2.5,_ink,1.4,_ink);
  p.e(46,78,2.5,2.5,_ink,1.4,_ink);
  p.e(66,78,2.5,2.5,_ink,1.4,_ink);
  p.e(80,78,2.5,2.5,_ink,1.4,_ink);
}

void _f_vh_bus(_Pen p) {
  p.g(const [8,30,92,30,92,74,8,74],_ink,2.6,_shade2,true);
  p.a(50,30,42,8,180,180,_ink,2.4,_shade2,false);
  p.g(const [16,38,30,38,30,54,16,54],_ink,1.8,_shade,true);
  p.g(const [34,38,48,38,48,54,34,54],_ink,1.8,_shade,true);
  p.g(const [52,38,66,38,66,54,52,54],_ink,1.8,_shade,true);
  p.g(const [70,38,84,38,84,54,70,54],_ink,1.8,_shade,true);
  p.g(const [8,60,92,60,92,64,8,64],_ink,0,_accent2,true);
  p.e(26,76,10,10,_ink,2.4,_white);
  p.e(74,76,10,10,_ink,2.4,_white);
  p.e(26,76,3,3,_ink,1.4,_ink);
  p.e(74,76,3,3,_ink,1.4,_ink);
  p.e(90,46,4,5,_ink,1.6,_white);
}

void _f_vh_riksha(_Pen p) {
  p.e(24,70,16,16,_ink,2.4,_white);
  p.e(76,70,16,16,_ink,2.4,_white);
  p.e(24,70,2.5,2.5,_ink,1.4,_ink);
  p.e(76,70,2.5,2.5,_ink,1.4,_ink);
  p.g(const [14,46,46,46,46,66,14,66],_ink,2.4,_shade,true);
  p.a(30,46,18,16,180,180,_ink,2.4,_shade2,false);
  p.l(46,56,66,66,_ink,2.2);
  p.l(66,66,76,70,_ink,2.2);
  p.l(62,44,70,66,_ink,2.2);
  p.l(56,42,70,42,_ink,2.4);
  p.g(const [58,48,68,48,66,54,60,54],_ink,1.8,_ink,true);
  p.e(52,70,4,4,_ink,1.6,_shade3);
}

void _f_hm_charpai(_Pen p) {
  p.g(const [8,34,92,34,92,42,8,42],_ink,2.6,_accent2,true);
  p.g(const [8,64,92,64,92,72,8,72],_ink,2.6,_accent2,true);
  p.g(const [8,34,16,34,16,72,8,72],_ink,2.6,_accent2,true);
  p.g(const [84,34,92,34,92,72,84,72],_ink,2.6,_accent2,true);
  p.l(20,42,20,64,_shade2,1.2);
  p.l(25,42,25,64,_shade2,1.2);
  p.l(30,42,30,64,_shade2,1.2);
  p.l(35,42,35,64,_shade2,1.2);
  p.l(40,42,40,64,_shade2,1.2);
  p.l(45,42,45,64,_shade2,1.2);
  p.l(50,42,50,64,_shade2,1.2);
  p.l(55,42,55,64,_shade2,1.2);
  p.l(60,42,60,64,_shade2,1.2);
  p.l(65,42,65,64,_shade2,1.2);
  p.l(70,42,70,64,_shade2,1.2);
  p.l(75,42,75,64,_shade2,1.2);
  p.l(80,42,80,64,_shade2,1.2);
  p.l(16,45,84,45,_shade2,1.2);
  p.l(16,50,84,50,_shade2,1.2);
  p.l(16,55,84,55,_shade2,1.2);
  p.l(16,60,84,60,_shade2,1.2);
  p.g(const [10,72,20,72,20,88,10,88],_ink,2.4,_accent2,true);
  p.g(const [80,72,90,72,90,88,80,88],_ink,2.4,_accent2,true);
  p.g(const [24,72,32,72,32,86,24,86],_ink,2,_accent2,true);
  p.g(const [68,72,76,72,76,86,68,86],_ink,2,_accent2,true);
}

void _f_hm_pankha(_Pen p) {
  p.a(50,62,36,34,180,180,_ink,2.4,_shade2,false);
  p.l(14,62,86,62,_ink,2.2);
  p.l(50,62,17.16,53.72,_ink,1);
  p.l(50,62,22.15,43.65,_ink,1);
  p.l(50,62,30.5,35.79,_ink,1);
  p.l(50,62,41.2,31.09,_ink,1);
  p.l(50,62,52.96,30.12,_ink,1);
  p.l(50,62,64.37,33,_ink,1);
  p.l(50,62,74.04,39.37,_ink,1);
  p.l(50,62,80.81,48.48,_ink,1);
  p.l(50,62,83.87,59.21,_ink,1);
  p.a(50,62,22,20,180,180,_ink,1.2,null,false);
  p.g(const [46,62,54,62,53,86,47,86],_ink,2.4,_accent2,true);
  p.e(50,88,4,3,_ink,2,_accent2);
}

void _f_hm_kursi(_Pen p) {
  p.g(const [24,18,30,18,30,56,24,56],_ink,2.2,_accent2,true);
  p.g(const [62,18,68,18,68,56,62,56],_ink,2.2,_accent2,true);
  p.l(24,24,68,24,_accent2,2.2);
  p.l(24,34,68,34,_accent2,2.2);
  p.l(24,44,68,44,_accent2,2.2);
  p.g(const [18,56,74,56,74,64,18,64],_ink,2.4,_accent2,true);
  p.g(const [20,64,26,64,26,88,20,88],_ink,2.2,_accent2,true);
  p.g(const [66,64,72,64,72,88,66,88],_ink,2.2,_accent2,true);
  p.l(26,76,66,76,_accent2,1.8);
}

void _f_hm_sandook(_Pen p) {
  p.g(const [12,40,88,40,88,80,12,80],_ink,2.6,_shade3,true);
  p.g(const [12,40,88,40,84,30,16,30],_ink,2.4,_shade3,true);
  p.l(12,52,88,52,_ink,1.6);
  p.g(const [44,52,56,52,56,64,44,64],_ink,2.2,_shade2,true);
  p.a(50,52,6,6,180,180,_ink,2,null,false);
  p.e(50,58,2.5,2.5,_ink,1.4,_ink);
  p.e(20,62,4,6,_ink,1.8,_shade2);
  p.e(80,62,4,6,_ink,1.8,_shade2);
  p.l(12,80,88,80,_ink,2.4);
}


// --- the festivals, the garden, and what the money went into -----------------
//
// Twenty-one drawn, three thrown away. The buffalo was a grey blob whose
// horns read as a loop floating above it, and it was too near the cow this
// file already has -- गाय and भैंस offered against the same drawing is a
// question with two defensible answers. The goat kept its horns detached
// from its head however they were drawn. The purse came out as a box, which
// is what the tin trunk in this file already is.
//
// Four more were rebuilt: the rakhi's two curved threads closed into what
// looked like an eye, and the coconut palm's trunk read as a brick tower
// with green wires above it.

void _f_fs_rakhi(_Pen p) {
  p.g(const [4,44,36,48,36,56,4,52],_ink,2,_accent2,true);
  p.g(const [96,44,64,48,64,56,96,52],_ink,2,_accent2,true);
  p.l(10,46,10,54,_shade2,1.2);
  p.l(16,46,16,54,_shade2,1.2);
  p.l(22,46,22,54,_shade2,1.2);
  p.l(28,46,28,54,_shade2,1.2);
  p.l(68,46,68,54,_shade2,1.2);
  p.l(74,46,74,54,_shade2,1.2);
  p.l(80,46,80,54,_shade2,1.2);
  p.l(86,46,86,54,_shade2,1.2);
  p.e(61,48,6,6,_ink,1.6,_shade2);
  p.e(58.9,54.47,6,6,_ink,1.6,_shade2);
  p.e(53.4,58.46,6,6,_ink,1.6,_shade2);
  p.e(46.6,58.46,6,6,_ink,1.6,_shade2);
  p.e(41.1,54.47,6,6,_ink,1.6,_shade2);
  p.e(39,48,6,6,_ink,1.6,_shade2);
  p.e(41.1,41.53,6,6,_ink,1.6,_shade2);
  p.e(46.6,37.54,6,6,_ink,1.6,_shade2);
  p.e(53.4,37.54,6,6,_ink,1.6,_shade2);
  p.e(58.9,41.53,6,6,_ink,1.6,_shade2);
  p.e(50,48,12,12,_ink,2.2,_accent2);
  p.e(50,48,5,5,_ink,1.8,_shade2);
  p.l(5,54,2,74,_accent2,1.8);
  p.l(8,54,8,74,_accent2,1.8);
  p.l(11,54,14,74,_accent2,1.8);
  p.e(8,76,5,4,_ink,1.6,_shade2);
  p.l(89,54,86,74,_accent2,1.8);
  p.l(92,54,92,74,_accent2,1.8);
  p.l(95,54,98,74,_accent2,1.8);
  p.e(92,76,5,4,_ink,1.6,_shade2);
}

void _f_fs_pichkari(_Pen p) {
  p.g(const [18,44,66,44,66,62,18,62],_ink,2.6,_shade3,true);
  p.e(18,53,5,9,_ink,2.2,_shade3);
  p.g(const [66,48,80,50,80,56,66,58],_ink,2.4,_shade2,true);
  p.l(12,53,2,53,_ink,3);
  p.g(const [2,46,10,46,10,60,2,60],_ink,2.2,_accent2,true);
  p.a(80,53,10,6,320,80,_accent2,2,null,false);
  p.a(80,53,17,11,320,80,_shade2,2,null,false);
  p.a(80,53,24,16,320,80,_green,2,null,false);
  p.a(80,53,31,21,320,80,_accent,2,null,false);
}

void _f_fs_toran(_Pen p) {
  p.l(6,22,94,22,_accent2,3);
  p.g(const [14,24,19,40,14,52,9,40],_ink,1.8,_green,true);
  p.l(14,24,14,52,_ink,0.8);
  p.g(const [26,24,31,40,26,52,21,40],_ink,1.8,_green,true);
  p.l(26,24,26,52,_ink,0.8);
  p.g(const [38,24,43,40,38,52,33,40],_ink,1.8,_green,true);
  p.l(38,24,38,52,_ink,0.8);
  p.g(const [50,24,55,40,50,52,45,40],_ink,1.8,_green,true);
  p.l(50,24,50,52,_ink,0.8);
  p.g(const [62,24,67,40,62,52,57,40],_ink,1.8,_green,true);
  p.l(62,24,62,52,_ink,0.8);
  p.g(const [74,24,79,40,74,52,69,40],_ink,1.8,_green,true);
  p.l(74,24,74,52,_ink,0.8);
  p.g(const [86,24,91,40,86,52,81,40],_ink,1.8,_green,true);
  p.l(86,24,86,52,_ink,0.8);
  p.e(20,30,5,5,_ink,1.6,_shade2);
  p.e(32,30,5,5,_ink,1.6,_shade2);
  p.e(44,30,5,5,_ink,1.6,_shade2);
  p.e(56,30,5,5,_ink,1.6,_shade2);
  p.e(68,30,5,5,_ink,1.6,_shade2);
  p.e(80,30,5,5,_ink,1.6,_shade2);
  p.g(const [4,16,14,16,14,26,4,26],_ink,2,_accent2,true);
  p.g(const [86,16,96,16,96,26,86,26],_ink,2,_accent2,true);
}

void _f_fs_kalash(_Pen p) {
  p.e(50,66,22,20,_ink,2.6,_shade2);
  p.g(const [40,48,60,48,57,42,43,42],_ink,2.4,_shade2,true);
  p.e(50,41,12,4,_ink,2.2,_shade3);
  p.g(const [49,40,34.96,26.58,29.33,17.21,53,38],_ink,1.6,_green,true);
  p.g(const [50,40,44.53,20.6,42.48,8.84,54,38],_ink,1.6,_green,true);
  p.g(const [50,40,55.47,20.6,57.52,8.84,54,38],_ink,1.6,_green,true);
  p.g(const [51,40,65.04,26.58,70.67,17.21,55,38],_ink,1.6,_green,true);
  p.e(50,20,10,9,_ink,2.4,_accent2);
  p.g(const [46,12,54,12,50,6],_ink,1.8,_accent2,true);
  p.a(50,66,15,13,200,100,_accent2,1.2,null,false);
}

void _f_fs_pataka(_Pen p) {
  p.g(const [36,46,64,46,64,88,36,88],_ink,2.6,_accent2,true);
  p.g(const [36,54,64,54,64,60,36,60],_ink,0,_shade2,true);
  p.g(const [36,72,64,72,64,78,36,78],_ink,0,_shade2,true);
  p.a(50,46,10,12,200,80,_ink,2,null,false);
  p.l(69,28,76,28,_shade2,2);
  p.l(66.36,34.36,71.31,39.31,_shade2,2);
  p.l(60,37,60,44,_shade2,2);
  p.l(53.64,34.36,48.69,39.31,_shade2,2);
  p.l(51,28,44,28,_shade2,2);
  p.l(53.64,21.64,48.69,16.69,_shade2,2);
  p.l(60,19,60,12,_shade2,2);
  p.l(66.36,21.64,71.31,16.69,_shade2,2);
  p.e(60,28,6,6,_ink,1.6,_accent2);
}

void _f_an_kauwa(_Pen p) {
  p.e(46,56,24,17,_ink,2.4,_ink);
  p.e(70,42,12,11,_ink,2.4,_ink);
  p.g(const [80,42,92,45,80,48],_ink,2,_shade3,true);
  p.e(73,39,2,2,_ink,1.2,_white);
  p.a(44,52,16,11,190,140,_ink,1.6,_shade3,false);
  p.g(const [22,56,6,50,10,64],_ink,2.2,_ink,true);
  p.l(44,72,42,84,_ink,1.8);
  p.l(52,72,54,84,_ink,1.8);
  p.l(10,86,90,86,_ink,2);
}

void _f_an_khargosh(_Pen p) {
  p.e(46,64,24,17,_ink,2.4,_white);
  p.e(68,52,14,13,_ink,2.4,_white);
  p.e(64,30,5,16,_ink,2.4,_white);
  p.e(75,31,5,16,_ink,2.4,_white);
  p.e(64,31,2.4,11,_ink,0,_shade2);
  p.e(75,32,2.4,11,_ink,0,_shade2);
  p.e(73,50,2,2,_ink,0,_ink);
  p.e(80,56,3,2.4,_ink,1.6,_shade2);
  p.l(80,56,92,52,_ink,0.9);
  p.l(80,57,92,60,_ink,0.9);
  p.e(24,62,8,8,_ink,2.2,_white);
  p.a(40,80,10,6,0,180,_ink,2,_white,false);
  p.a(62,80,10,6,0,180,_ink,2,_white,false);
}

void _f_an_billi(_Pen p) {
  p.e(44,62,24,17,_ink,2.4,_shade2);
  p.e(70,48,14,13,_ink,2.4,_shade2);
  p.g(const [60,38,64,24,70,38],_ink,2.2,_shade2,true);
  p.g(const [78,38,74,24,68,38],_ink,2.2,_shade2,true);
  p.e(66,46,2,2.4,_ink,0,_ink);
  p.e(76,46,2,2.4,_ink,0,_ink);
  p.g(const [69,53,75,53,72,57],_ink,1.6,_accent2,true);
  p.l(72,57,72,60,_ink,1);
  p.l(62,54,50,50,_ink,0.9);
  p.l(62,56,50,58,_ink,0.9);
  p.l(82,54,94,50,_ink,0.9);
  p.l(82,56,94,58,_ink,0.9);
  p.a(26,56,16,18,100,160,_ink,2.4,null,false);
  p.l(38,78,38,86,_ink,2);
  p.l(56,78,56,86,_ink,2);
  p.l(34,56,46,56,_accent2,1.2);
  p.l(34,62,46,62,_accent2,1.2);
  p.l(34,68,46,68,_accent2,1.2);
}

void _f_an_titli(_Pen p) {
  p.e(50,52,4,22,_ink,2.2,_ink);
  p.e(50,30,4,5,_ink,2,_ink);
  p.a(44,26,8,10,200,80,_ink,1.6,null,false);
  p.a(56,26,8,10,260,80,_ink,1.6,null,false);
  p.e(28,40,20,16,_ink,2.4,_accent2);
  p.e(72,40,20,16,_ink,2.4,_accent2);
  p.e(32,66,15,13,_ink,2.4,_shade2);
  p.e(68,66,15,13,_ink,2.4,_shade2);
  p.e(28,40,6,4.8,_ink,1.4,_white);
  p.e(72,40,6,4.8,_ink,1.4,_white);
  p.e(32,66,4.5,3.6,_ink,1.4,_white);
  p.e(68,66,4.5,3.6,_ink,1.4,_white);
}

void _f_mn_gullak(_Pen p) {
  p.e(50,62,28,24,_ink,2.6,_accent2);
  p.g(const [40,40,60,40,57,34,43,34],_ink,2.4,_accent2,true);
  p.e(50,33,10,4,_ink,2.2,_accent2);
  p.g(const [42,52,58,52,58,56,42,56],_ink,2.4,_ink,true);
  p.a(50,62,20,17,200,100,_shade2,1.4,null,false);
  p.e(50,88,16,4,_ink,1.4,_shade3);
  p.e(78,34,7,7,_ink,2,_shade2);
  p.l(75,34,81,34,_ink,1);
}

void _f_mn_note(_Pen p) {
  p.g(const [8,32,92,32,92,72,8,72],_ink,2.6,_green,true);
  p.g(const [14,38,86,38,86,66,14,66],_ink,1.4,null,true);
  p.e(28,52,11,13,_ink,1.8,_white);
  p.g(const [60,44,82,44,82,50,60,50],_ink,0,_white,true);
  p.g(const [60,56,74,56,74,60,60,60],_ink,0,_white,true);
  p.l(46,38,46,66,_ink,0.8);
  p.l(50,38,50,66,_ink,0.8);
  p.e(50,52,0,0,_ink,0,null);
}

void _f_fl_gulab(_Pen p) {
  p.e(62.1,38,11.44,11.44,_ink,1.6,_accent2);
  p.e(56.05,48.48,11.44,11.44,_ink,1.6,_accent2);
  p.e(43.95,48.48,11.44,11.44,_ink,1.6,_accent2);
  p.e(37.9,38,11.44,11.44,_ink,1.6,_accent2);
  p.e(43.95,27.52,11.44,11.44,_ink,1.6,_accent2);
  p.e(56.05,27.52,11.44,11.44,_ink,1.6,_accent2);
  p.e(57.62,42.4,8.32,8.32,_ink,1.6,_accent2);
  p.e(50,46.8,8.32,8.32,_ink,1.6,_accent2);
  p.e(42.38,42.4,8.32,8.32,_ink,1.6,_accent2);
  p.e(42.38,33.6,8.32,8.32,_ink,1.6,_accent2);
  p.e(50,29.2,8.32,8.32,_ink,1.6,_accent2);
  p.e(57.62,33.6,8.32,8.32,_ink,1.6,_accent2);
  p.e(54.76,40.75,5.2,5.2,_ink,1.6,_accent2);
  p.e(50,43.5,5.2,5.2,_ink,1.6,_accent2);
  p.e(45.24,40.75,5.2,5.2,_ink,1.6,_accent2);
  p.e(45.24,35.25,5.2,5.2,_ink,1.6,_accent2);
  p.e(50,32.5,5.2,5.2,_ink,1.6,_accent2);
  p.e(54.76,35.25,5.2,5.2,_ink,1.6,_accent2);
  p.e(50,38,7,7,_ink,1.6,_shade2);
  p.l(50,60,50,90,_green,2.6);
  p.a(36,70,14,9,300,70,_ink,2,_green,false);
  p.a(64,78,14,9,150,70,_ink,2,_green,false);
  p.l(46,68,42,64,_ink,1.4);
  p.l(54,76,58,72,_ink,1.4);
}

void _f_fl_genda(_Pen p) {
  p.e(68.6,40,9,9,_ink,1.2,_shade2);
  p.e(67.18,47.12,9,9,_ink,1.2,_shade2);
  p.e(63.15,53.15,9,9,_ink,1.2,_shade2);
  p.e(57.12,57.18,9,9,_ink,1.2,_shade2);
  p.e(50,58.6,9,9,_ink,1.2,_shade2);
  p.e(42.88,57.18,9,9,_ink,1.2,_shade2);
  p.e(36.85,53.15,9,9,_ink,1.2,_shade2);
  p.e(32.82,47.12,9,9,_ink,1.2,_shade2);
  p.e(31.4,40,9,9,_ink,1.2,_shade2);
  p.e(32.82,32.88,9,9,_ink,1.2,_shade2);
  p.e(36.85,26.85,9,9,_ink,1.2,_shade2);
  p.e(42.88,22.82,9,9,_ink,1.2,_shade2);
  p.e(50,21.4,9,9,_ink,1.2,_shade2);
  p.e(57.12,22.82,9,9,_ink,1.2,_shade2);
  p.e(63.15,26.85,9,9,_ink,1.2,_shade2);
  p.e(67.18,32.88,9,9,_ink,1.2,_shade2);
  p.e(64.88,40,7.2,7.2,_ink,1.2,_shade2);
  p.e(62.52,48.04,7.2,7.2,_ink,1.2,_shade2);
  p.e(56.18,53.54,7.2,7.2,_ink,1.2,_shade2);
  p.e(47.88,54.73,7.2,7.2,_ink,1.2,_shade2);
  p.e(40.26,51.25,7.2,7.2,_ink,1.2,_shade2);
  p.e(35.72,44.19,7.2,7.2,_ink,1.2,_shade2);
  p.e(35.72,35.81,7.2,7.2,_ink,1.2,_shade2);
  p.e(40.26,28.75,7.2,7.2,_ink,1.2,_shade2);
  p.e(47.88,25.27,7.2,7.2,_ink,1.2,_shade2);
  p.e(56.18,26.46,7.2,7.2,_ink,1.2,_shade2);
  p.e(62.52,31.96,7.2,7.2,_ink,1.2,_shade2);
  p.e(60.54,40,5.1,5.1,_ink,1.2,_shade2);
  p.e(56.57,48.24,5.1,5.1,_ink,1.2,_shade2);
  p.e(47.65,50.28,5.1,5.1,_ink,1.2,_shade2);
  p.e(40.5,44.57,5.1,5.1,_ink,1.2,_shade2);
  p.e(40.5,35.43,5.1,5.1,_ink,1.2,_shade2);
  p.e(47.65,29.72,5.1,5.1,_ink,1.2,_shade2);
  p.e(56.57,31.76,5.1,5.1,_ink,1.2,_shade2);
  p.e(50,40,7,7,_ink,1.4,_accent2);
  p.l(50,62,50,90,_green,2.6);
  p.a(36,72,13,8,300,70,_ink,1.8,_green,false);
  p.a(64,80,13,8,150,70,_ink,1.8,_green,false);
}

void _f_fl_kamal(_Pen p) {
  p.l(4,80,96,80,_accent,1.6);
  p.a(4,80,92,7,180,180,_accent,1,null,false);
  p.e(22,76,20,6,_ink,2,_green);
  p.g(const [26,36,36,52,26,58,16,52],_ink,2,_shade,true);
  p.g(const [37,25,47,44,37,50,27,44],_ink,2,_shade,true);
  p.g(const [50,19,60,40,50,46,40,40],_ink,2,_shade,true);
  p.g(const [63,25,73,44,63,50,53,44],_ink,2,_shade,true);
  p.g(const [74,36,84,52,74,58,64,52],_ink,2,_shade,true);
  p.e(50,50,13,8,_ink,2,_accent2);
  p.l(50,58,52,80,_green,2.2);
}

void _f_fl_surajmukhi(_Pen p) {
  p.g(const [60,38,79.78,34.41,84,38,79.78,41.59],_ink,1.4,_shade2,true);
  p.g(const [59.24,41.83,78.89,46.08,81.41,51.01,76.14,52.72],_ink,1.4,_shade2,true);
  p.g(const [57.07,45.07,73.6,56.52,74.04,62.04,68.52,61.6],_ink,1.4,_shade2,true);
  p.g(const [53.83,47.24,64.72,64.14,63.01,69.41,58.08,66.89],_ink,1.4,_shade2,true);
  p.g(const [50,48,53.59,67.78,50,72,46.41,67.78],_ink,1.4,_shade2,true);
  p.g(const [46.17,47.24,41.92,66.89,36.99,69.41,35.28,64.14],_ink,1.4,_shade2,true);
  p.g(const [42.93,45.07,31.48,61.6,25.96,62.04,26.4,56.52],_ink,1.4,_shade2,true);
  p.g(const [40.76,41.83,23.86,52.72,18.59,51.01,21.11,46.08],_ink,1.4,_shade2,true);
  p.g(const [40,38,20.22,41.59,16,38,20.22,34.41],_ink,1.4,_shade2,true);
  p.g(const [40.76,34.17,21.11,29.92,18.59,24.99,23.86,23.28],_ink,1.4,_shade2,true);
  p.g(const [42.93,30.93,26.4,19.48,25.96,13.96,31.48,14.4],_ink,1.4,_shade2,true);
  p.g(const [46.17,28.76,35.28,11.86,36.99,6.59,41.92,9.11],_ink,1.4,_shade2,true);
  p.g(const [50,28,46.41,8.22,50,4,53.59,8.22],_ink,1.4,_shade2,true);
  p.g(const [53.83,28.76,58.08,9.11,63.01,6.59,64.72,11.86],_ink,1.4,_shade2,true);
  p.g(const [57.07,30.93,68.52,14.4,74.04,13.96,73.6,19.48],_ink,1.4,_shade2,true);
  p.g(const [59.24,34.17,76.14,23.28,81.41,24.99,78.89,29.92],_ink,1.4,_shade2,true);
  p.e(50,38,15,15,_ink,2.4,_accent2);
  p.e(57,38,2.2,2.2,_ink,0.9,_ink);
  p.e(54.41,43.44,2.2,2.2,_ink,0.9,_ink);
  p.e(48.54,44.85,2.2,2.2,_ink,0.9,_ink);
  p.e(43.76,41.18,2.2,2.2,_ink,0.9,_ink);
  p.e(43.61,35.15,2.2,2.2,_ink,0.9,_ink);
  p.e(48.19,31.24,2.2,2.2,_ink,0.9,_ink);
  p.e(54.11,32.34,2.2,2.2,_ink,0.9,_ink);
  p.l(50,54,50,92,_green,2.8);
  p.a(34,70,15,9,300,70,_ink,2,_green,false);
  p.a(66,80,15,9,150,70,_ink,2,_green,false);
}

void _f_tr_nariyal(_Pen p) {
  p.l(6,88,94,88,_ink,2.2);
  p.g(const [40,36,50,34,62,88,48,88],_ink,2.6,_accent2,true);
  p.l(41,44,52,42,_ink,1);
  p.l(41.9,50,53.3,48,_ink,1);
  p.l(42.8,56,54.6,54,_ink,1);
  p.l(43.7,62,55.9,60,_ink,1);
  p.l(44.6,68,57.2,66,_ink,1);
  p.l(45.5,74,58.5,72,_ink,1);
  p.l(46.4,80,59.8,78,_ink,1);
  p.g(const [45,30,31.33,27.76,14.93,37.52],_green,2.6,null,false);
  p.l(34.48,32.63,33.45,39.63,_green,1.2);
  p.l(34.48,32.63,35.5,25.63,_green,1.2);
  p.l(26.96,34.51,25.93,41.51,_green,1.2);
  p.l(26.96,34.51,27.98,27.51,_green,1.2);
  p.l(19.44,36.4,18.41,43.4,_green,1.2);
  p.l(19.44,36.4,20.47,29.4,_green,1.2);
  p.g(const [45,30,28.51,21.15,14.09,24.31],_green,2.6,null,false);
  p.l(34.18,28.01,34.96,35.01,_green,1.2);
  p.l(34.18,28.01,33.41,21.01,_green,1.2);
  p.l(26.45,26.58,27.23,33.58,_green,1.2);
  p.l(26.45,26.58,25.68,19.58,_green,1.2);
  p.l(18.73,25.16,19.5,32.16,_green,1.2);
  p.l(18.73,25.16,17.95,18.16,_green,1.2);
  p.g(const [45,30,31.65,15.57,24.43,13.15],_green,2.6,null,false);
  p.l(37.8,24.1,40.1,31.1,_green,1.2);
  p.l(37.8,24.1,35.5,17.1,_green,1.2);
  p.l(32.66,19.89,34.96,26.89,_green,1.2);
  p.l(32.66,19.89,30.36,12.89,_green,1.2);
  p.l(27.52,15.67,29.81,22.67,_green,1.2);
  p.l(27.52,15.67,25.22,8.67,_green,1.2);
  p.g(const [45,30,52.22,15.57,65.57,13.15],_green,2.6,null,false);
  p.l(52.2,24.1,54.5,31.1,_green,1.2);
  p.l(52.2,24.1,49.9,17.1,_green,1.2);
  p.l(57.34,19.89,59.64,26.89,_green,1.2);
  p.l(57.34,19.89,55.04,12.89,_green,1.2);
  p.l(62.48,15.67,64.78,22.67,_green,1.2);
  p.l(62.48,15.67,60.19,8.67,_green,1.2);
  p.g(const [45,30,59.42,21.15,75.91,24.31],_green,2.6,null,false);
  p.l(55.82,28.01,56.59,35.01,_green,1.2);
  p.l(55.82,28.01,55.04,21.01,_green,1.2);
  p.l(63.55,26.58,64.32,33.58,_green,1.2);
  p.l(63.55,26.58,62.77,19.58,_green,1.2);
  p.l(71.27,25.16,72.05,32.16,_green,1.2);
  p.l(71.27,25.16,70.5,18.16,_green,1.2);
  p.g(const [45,30,61.4,27.76,75.07,37.52],_green,2.6,null,false);
  p.l(55.52,32.63,54.5,39.63,_green,1.2);
  p.l(55.52,32.63,56.55,25.63,_green,1.2);
  p.l(63.04,34.51,62.02,41.51,_green,1.2);
  p.l(63.04,34.51,64.07,27.51,_green,1.2);
  p.l(70.56,36.4,69.53,43.4,_green,1.2);
  p.l(70.56,36.4,71.59,29.4,_green,1.2);
  p.e(38,34,5,5,_ink,1.8,_accent2);
  p.e(45,31,5,5,_ink,1.8,_accent2);
  p.e(52,34,5,5,_ink,1.8,_accent2);
}

void _f_tr_bargad(_Pen p) {
  p.l(6,88,94,88,_ink,2.2);
  p.a(50,44,40,26,180,180,_ink,2.6,_green,false);
  p.a(30,40,18,14,180,180,_ink,1.6,null,false);
  p.a(70,40,18,14,180,180,_ink,1.6,null,false);
  p.g(const [42,44,58,44,62,88,38,88],_ink,2.6,_accent2,true);
  p.l(16,44,16,80,_accent2,1.8);
  p.e(16,81,2,3,_ink,1.2,_accent2);
  p.l(26,44,26,80,_accent2,1.8);
  p.e(26,81,2,3,_ink,1.2,_accent2);
  p.l(74,44,74,80,_accent2,1.8);
  p.e(74,81,2,3,_ink,1.2,_accent2);
  p.l(84,44,84,80,_accent2,1.8);
  p.e(84,81,2,3,_ink,1.2,_accent2);
  p.l(34,46,34,70,_accent2,1.4);
  p.l(66,46,66,70,_accent2,1.4);
  p.l(44,56,56,56,_ink,1);
}

void _f_tr_tulsi(_Pen p) {
  p.g(const [30,62,70,62,64,88,36,88],_ink,2.6,_accent2,true);
  p.g(const [26,56,74,56,74,64,26,64],_ink,2.4,_accent2,true);
  p.l(50,34,50,56,_green,2.4);
  p.a(42,38,16,7,180,160,_ink,1.8,_green,false);
  p.a(58,38,16,7,200,160,_ink,1.8,_green,false);
  p.a(43.5,44,13,7,180,160,_ink,1.8,_green,false);
  p.a(56.5,44,13,7,200,160,_ink,1.8,_green,false);
  p.a(45,50,10,7,180,160,_ink,1.8,_green,false);
  p.a(55,50,10,7,200,160,_ink,1.8,_green,false);
  p.e(50,30,4,5,_ink,1.8,_green);
  p.l(34,88,66,88,_ink,2);
}
