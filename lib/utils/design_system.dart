import 'package:flutter/material.dart';

import '../config/senior_mode.dart';

class DesignSystem {
  /// Senior build: every size in the type scale is multiplied by this.
  /// 1.0 restores the stock scale.
  static const double _typeScale =
      SeniorMode.enabled ? SeniorMode.fontScale : 1.0;

  /// What to draw a glyph with when the named family has not got it.
  ///
  /// Geist and Bebas Neue are Latin-only. Every Devanagari character in the
  /// app -- the board games, the Hindi locale, the player's own name --
  /// therefore falls out of the named family and has to be found somewhere
  /// else. Left to the host, that somewhere is a different face on a stock
  /// Android, on MIUI, on One UI and on iOS; and on the web it is nowhere at
  /// all, because a browser gives CanvasKit no system fonts. There the
  /// engine draws boxes, fetches a face from fonts.gstatic.com and
  /// re-renders, and any paragraph already laid out keeps its boxes.
  ///
  /// Naming the bundled face here settles it: one typeface, offline, the
  /// same on every device. Every TextStyle in the app that names a family
  /// also names this, because a fallback list is per-style: a style that
  /// sets [TextStyle.fontFamily] and not this gets no fallback but the
  /// host's.
  ///
  /// It covers Devanagari, so Hindi and Marathi. The other non-Latin locales
  /// upstream ships -- Bengali, Tamil, Telugu, Arabic, Urdu, Persian, Thai,
  /// Chinese, Japanese, Korean -- still fall through to the host, which is
  /// the behaviour they have always had.
  static const List<String> devanagariFallback = <String>[
    'Noto Sans Devanagari UI',
  ];

  // --- Elegant Typographic System (Scale) ---
  static const double fontSizeHero = 36.0 * _typeScale;
  static const double fontSize3XL  = 28.0 * _typeScale;
  static const double fontSize2XL  = 24.0 * _typeScale;
  static const double fontSizeXL   = 20.0 * _typeScale;
  static const double fontSizeLG   = 18.0 * _typeScale;
  static const double fontSizeMD   = 16.0 * _typeScale;
  static const double fontSizeSM   = 14.0 * _typeScale;
  static const double fontSizeXS   = 13.0 * _typeScale;
  static const double fontSize2XS  = 12.0 * _typeScale;

  // --- Strict Spacing Grid ---
  static const double spaceXS = 6.0;
  static const double spaceSM = 10.0;
  static const double spaceMD = 16.0;
  static const double spaceLG = 20.0;
  static const double spaceXL = 28.0;
  static const double space2XL = 32.0;
  static const double space3XL = 48.0;

  static const double radiusXS = 8.0;
  static const double radiusSM = 12.0;
  static const double radiusMD = 16.0;
  static const double radiusLG = 24.0;
  static const double radiusXL = 32.0;
  static const double radius2XL = 40.0;
  static const double radiusFull = 999.0;

  // --- Universal Minimalist Colors (Shared) ---
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryShadow = Color(0xFF4F46E5);
  static const Color accentBerry = Color(0xFFEC4899);
  static const Color accentEmerald = Color(0xFF10B981);
  static const Color accentAmber = Color(0xFFF59E0B);
  static const Color accentTeal = Color(0xFF0D9488);
  static const Color success = Color(0xFF10B981);

  /// A green dark enough to carry white text.
  ///
  /// [success] is a bright mint: white on it measures about 2.5:1, which is
  /// below the 3:1 floor even for large bold type and simply hard to read.
  /// This one measures about 5.5:1 — better than the indigo used for the
  /// primary buttons — while still reading unmistakably as green.
  static const Color successDeep = Color(0xFF047857);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // --- Light Theme Colors ---
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFCFBF4);
  static const Color ink = Color(0xFF0F172A);
  // Senior build darkens secondary text so body copy keeps near-primary
  // contrast against the light surface rather than sitting at mid-slate.
  static const Color inkSlate =
      SeniorMode.enabled ? Color(0xFF1E293B) : Color(0xFF334155);
  static const Color outline = Color(0xFFE2E8F0);
  static const Color outlineVariant = Color(0xFFCBD5E1);

  // --- Dark Theme Colors (AMOLED Optimized) ---
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkInk = Color(0xFFF8FAFC);
  static const Color darkInkSlate = Color(0xFF94A3B8);
  static const Color darkOutline = Color(0xFF2D2D2D);
  static const Color darkOutlineVariant = Color(0xFF3A3A3A);

  // --- Responsive Breakpoints ---
  static const double mobileMax = 600;
  static const double tabletMax = 1024;
  static const double desktopMax = 1440;

  static bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < mobileMax;
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= mobileMax && width < tabletMax;
  }
  static bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= tabletMax;

  static double responsiveWidth(BuildContext context, {double mobile = 1.0, double tablet = 0.8, double desktop = 0.6}) {
    final width = MediaQuery.of(context).size.width;
    final factor = width >= tabletMax ? desktop : width >= mobileMax ? tablet : mobile;
    return width * factor;
  }

  // --- Animation Durations ---
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationNormal = Duration(milliseconds: 250);
  static const Duration durationSlow = Duration(milliseconds: 400);
  static const Duration durationVerySlow = Duration(milliseconds: 600);

  // --- Animation Curves ---
  static const Curve curveFast = Curves.easeOut;
  static const Curve curveNormal = Curves.easeOutCubic;
  static const Curve curveSlow = Curves.easeOutExpo;
  static const Curve curveBounce = Curves.elasticOut;

  // --- Touch Targets (Accessibility) ---
  // Material's 48dp minimum assumes a steady hand; the senior build raises it.
  static const double minTouchTarget =
      SeniorMode.enabled ? SeniorMode.minTapTarget : 48.0;
  static const double recommendedTouchTarget =
      SeniorMode.enabled ? SeniorMode.minTapTarget : 56.0;

  // --- Theme Building (cached) ---
  static final ThemeData lightTheme = _buildTheme(Brightness.light);
  static final ThemeData darkTheme = _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final Color bgColor = isDark ? darkBackground : background;
    final Color surfColor = isDark ? darkSurface : surface;
    final Color mainInk = isDark ? darkInk : ink;
    final Color subInk = isDark ? darkInkSlate : inkSlate;
    final Color outColor = isDark ? darkOutline : outline;
    final Color outVarColor = isDark ? darkOutlineVariant : outlineVariant;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: 'Geist',
      fontFamilyFallback: devanagariFallback,
      scaffoldBackgroundColor: bgColor,
      colorScheme: isDark
          ? ColorScheme.dark(
              primary: primary,
              onPrimary: Colors.white,
              secondary: accentBerry,
              onSecondary: Colors.white,
              surface: surfColor,
              onSurface: mainInk,
              error: error,
              onError: Colors.white,
              outline: outColor,
              outlineVariant: outVarColor,
            )
          : ColorScheme.light(
              primary: primary,
              onPrimary: Colors.white,
              secondary: accentBerry,
              onSecondary: Colors.white,
              surface: surfColor,
              onSurface: mainInk,
              error: error,
              onError: Colors.white,
              outline: outColor,
              outlineVariant: outVarColor,
            ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: mainInk,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          fontFamily: 'Bebas Neue',
          fontFamilyFallback: devanagariFallback,
          color: mainInk,
          fontSize: fontSizeXL,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
      textTheme: TextTheme(
        displayLarge: TextStyle(fontFamily: 'Bebas Neue', fontFamilyFallback: devanagariFallback, fontSize: fontSizeHero, fontWeight: FontWeight.w700, letterSpacing: 1.0, color: mainInk, height: 1.15),
        displayMedium: TextStyle(fontFamily: 'Bebas Neue', fontFamilyFallback: devanagariFallback, fontSize: fontSize3XL, fontWeight: FontWeight.w700, letterSpacing: 0.8, color: mainInk, height: 1.15),
        displaySmall: TextStyle(fontFamily: 'Bebas Neue', fontFamilyFallback: devanagariFallback, fontSize: fontSize2XL, fontWeight: FontWeight.w700, letterSpacing: 0.6, color: mainInk, height: 1.2),
        headlineLarge: TextStyle(fontFamily: 'Bebas Neue', fontFamilyFallback: devanagariFallback, fontSize: fontSize3XL, fontWeight: FontWeight.w700, letterSpacing: 0.8, color: mainInk, height: 1.2),
        headlineMedium: TextStyle(fontFamily: 'Bebas Neue', fontFamilyFallback: devanagariFallback, fontSize: fontSize2XL, fontWeight: FontWeight.w700, letterSpacing: 0.6, color: mainInk, height: 1.25),
        headlineSmall: TextStyle(fontFamily: 'Bebas Neue', fontFamilyFallback: devanagariFallback, fontSize: fontSizeXL, fontWeight: FontWeight.w700, letterSpacing: 0.6, color: mainInk, height: 1.25),
        titleLarge: TextStyle(fontFamily: 'Geist', fontFamilyFallback: devanagariFallback, fontSize: fontSizeXL, fontWeight: FontWeight.w700, letterSpacing: 0.2, color: mainInk, height: 1.25),
        titleMedium: TextStyle(fontFamily: 'Geist', fontFamilyFallback: devanagariFallback, fontSize: fontSizeLG, fontWeight: FontWeight.w600, letterSpacing: 0.15, color: mainInk, height: 1.3),
        titleSmall: TextStyle(fontFamily: 'Geist', fontFamilyFallback: devanagariFallback, fontSize: fontSizeMD, fontWeight: FontWeight.w600, letterSpacing: 0.15, color: mainInk, height: 1.3),
        bodyLarge: TextStyle(fontFamily: 'Geist', fontFamilyFallback: devanagariFallback, fontSize: fontSizeLG, fontWeight: FontWeight.w500, color: subInk, letterSpacing: 0.15, height: 1.55),
        bodyMedium: TextStyle(fontFamily: 'Geist', fontFamilyFallback: devanagariFallback, fontSize: fontSizeMD, fontWeight: FontWeight.w500, color: subInk, letterSpacing: 0.15, height: 1.6),
        bodySmall: TextStyle(fontFamily: 'Geist', fontFamilyFallback: devanagariFallback, fontSize: fontSizeSM, fontWeight: FontWeight.w400, color: subInk, letterSpacing: 0.15, height: 1.6),
        labelLarge: TextStyle(fontFamily: 'Geist', fontFamilyFallback: devanagariFallback, fontSize: fontSizeSM, fontWeight: FontWeight.w700, letterSpacing: 0.5, color: mainInk, height: 1.2),
        labelMedium: TextStyle(fontFamily: 'Geist', fontFamilyFallback: devanagariFallback, fontSize: fontSizeXS, fontWeight: FontWeight.w700, letterSpacing: 0.3, color: mainInk, height: 1.2),
        labelSmall: TextStyle(fontFamily: 'Geist', fontFamilyFallback: devanagariFallback, fontSize: fontSize2XS, fontWeight: FontWeight.w600, letterSpacing: 0.2, color: mainInk, height: 1.2),
      ),
      iconTheme: IconThemeData(color: mainInk, size: 24),
    );
  }

  // --- Theme Building (Compatibility) ---
  static ThemeData get theme => lightTheme;

  // --- Helper Methods ---
  static EdgeInsets get screenPadding => const EdgeInsets.all(spaceLG);

  static const EdgeInsets paddingXS = EdgeInsets.all(spaceXS);
  static const EdgeInsets paddingSM = EdgeInsets.all(spaceSM);
  static const EdgeInsets paddingMD = EdgeInsets.all(spaceMD);
  static const EdgeInsets paddingLG = EdgeInsets.all(spaceLG);
  static const EdgeInsets paddingXL = EdgeInsets.all(spaceXL);
  static const EdgeInsets padding2XL = EdgeInsets.all(32.0);

  // --- Game Accents ---
  static const Color gameRed = Color(0xFFEF4444);
  static const Color gameBlue = Color(0xFF3B82F6);
  static const Color gameGreen = Color(0xFF22C55E);
  static const Color gamePurple = Color(0xFFA855F7);
  static const Color gameOrange = Color(0xFFF97316);
  static const Color gamePink = Color(0xFFEC4899);
  static const Color gameTeal = Color(0xFF14B8A6);
  static const Color gameIndigo = Color(0xFF6366F1);
  static const Color gameAmber = Color(0xFFEAB308);
  static const Color gameRose = Color(0xFFF43F5E);
  static const Color gameViolet = Color(0xFF8B5CF6);
  static const Color gameCyan = Color(0xFF06B6D4);
  static const Color gameEmerald = Color(0xFF10B981);

  // --- Accessibility Helpers ---
  static String semanticLabel(String text, {String? hint, bool? isButton}) {
    final parts = <String>[text];
    if (isButton == true) parts.add('button');
    if (hint != null) parts.add(hint);
    return parts.join(', ');
  }

  // --- Compatibility Aliases ---
  static const Color lightError = error;
  static const Color lightSurface = surface;
  static const Color darkSurfaceElevated = darkSurface;
  static const Color lightSurfaceElevated = surface;
  static const Color lightOutline = outline;
  static const Color lightOutlineVariant = outlineVariant;
  static const Color lightOnSurfaceMuted = inkSlate;

  static const Color accentIndigo = primary;
  static const Color accentOrange = accentAmber;
  static const Color accentGreen = accentEmerald;
  static const Color accentBlue = gameBlue;
  static const Color accentPurple = gamePurple;
  static const Color accentRed = error;
  static const Color secondary = accentBerry;
}
