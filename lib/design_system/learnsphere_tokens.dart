import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// LearnSphere Design System — Color Tokens
abstract class LSColors {
  // ─── Brand ────────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF4F6EF7);
  static const Color primaryLight = Color(0xFFEEF1FF);
  static const Color primaryDark = Color(0xFF2A47D6);

  static const Color secondary = Color(0xFF7C5CFC);
  static const Color secondaryLight = Color(0xFFF0ECFF);

  static const Color accent = Color(0xFF00C2B8);

  // ─── Neutral ──────────────────────────────────────────────────────────────
  static const Color neutral900 = Color(0xFF0F1117);
  static const Color neutral800 = Color(0xFF1E2230);
  static const Color neutral700 = Color(0xFF2F3545);
  static const Color neutral600 = Color(0xFF4B5263);
  static const Color neutral500 = Color(0xFF6B7280);
  static const Color neutral400 = Color(0xFF9CA3AF);
  static const Color neutral300 = Color(0xFFD1D5DB);
  static const Color neutral200 = Color(0xFFE5E7EB);
  static const Color neutral100 = Color(0xFFF3F4F6);
  static const Color neutral50  = Color(0xFFF9FAFB);

  // ─── Semantic ─────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error   = Color(0xFFDC2626);
  static const Color info    = Color(0xFF0EA5E9);

  // ─── Background / Surface ─────────────────────────────────────────────────
  static const Color background  = Color(0xFFF5F7FF);
  static const Color surface     = Color(0xFFFFFFFF);
  static const Color surfaceElevated = Color(0xFFFAFBFF);

  // ─── Text ─────────────────────────────────────────────────────────────────
  static const Color textPrimary   = Color(0xFF0F1117);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textDisabled  = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ─── Border ───────────────────────────────────────────────────────────────
  static const Color borderDefault = Color(0xFFE5E7EB);
  static const Color borderFocused = Color(0xFF4F6EF7);

  // ─── Gradient ─────────────────────────────────────────────────────────────
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4F6EF7), Color(0xFF7C5CFC)],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFEEF1FF), Color(0xFFF5F7FF)],
  );
}

/// LearnSphere Design System — Typography Tokens
abstract class LSTypography {
  static const String fontFamily = 'Inter';

  /// Trả về TextStyle với Google Fonts Inter
  static TextStyle inter({
    double? fontSize,
    FontWeight? fontWeight,
    double? height,
    double? letterSpacing,
    Color? color,
  }) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        letterSpacing: letterSpacing,
        color: color,
      );

  // ─── Display ──────────────────────────────────────────────────────────────
  static const TextStyle displayLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.5,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 1.3,
    letterSpacing: -0.3,
  );

  // ─── Heading ──────────────────────────────────────────────────────────────
  static const TextStyle headingLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static const TextStyle headingMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static const TextStyle headingSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.5,
  );

  // ─── Body ─────────────────────────────────────────────────────────────────
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.57,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.67,
  );

  // ─── Label ────────────────────────────────────────────────────────────────
  static const TextStyle labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 1.43,
    letterSpacing: 0.1,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.33,
    letterSpacing: 0.5,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 1.45,
    letterSpacing: 0.5,
  );
}

/// LearnSphere Design System — Spacing Tokens
abstract class LSSpacing {
  static const double xs  = 4;
  static const double sm  = 8;
  static const double md  = 12;
  static const double lg  = 16;
  static const double xl  = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 40;
  static const double gigantic = 48;
}

/// LearnSphere Design System — Border Radius Tokens
abstract class LSRadius {
  static const double none   = 0;
  static const double sm     = 4;
  static const double md     = 8;
  static const double lg     = 12;
  static const double xl     = 16;
  static const double xxl    = 20;
  static const double full   = 999;

  static BorderRadius get smAll     => BorderRadius.circular(sm);
  static BorderRadius get mdAll     => BorderRadius.circular(md);
  static BorderRadius get lgAll     => BorderRadius.circular(lg);
  static BorderRadius get xlAll     => BorderRadius.circular(xl);
  static BorderRadius get xxlAll    => BorderRadius.circular(xxl);
  static BorderRadius get fullAll   => BorderRadius.circular(full);
}

/// LearnSphere Design System — Shadow Tokens
abstract class LSShadows {
  static const List<BoxShadow> sm = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(
      color: Color(0x12000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
    BoxShadow(
      color: Color(0x08000000),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> lg = [
    BoxShadow(
      color: Color(0x18000000),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> primaryGlow = [
    BoxShadow(
      color: Color(0x334F6EF7),
      blurRadius: 20,
      offset: Offset(0, 6),
    ),
  ];
}
