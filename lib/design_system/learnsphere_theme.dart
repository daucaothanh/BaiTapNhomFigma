import 'package:flutter/material.dart';
import 'learnsphere_tokens.dart';

// ─────────────────────────────────────────────────────────────────────────────
// LSTheme — provides ThemeData for the whole app
// ─────────────────────────────────────────────────────────────────────────────

class LSTheme {
  LSTheme._();

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        fontFamily: LSTypography.fontFamily,
        colorScheme: ColorScheme.fromSeed(
          seedColor: LSColors.primary,
          primary: LSColors.primary,
          secondary: LSColors.secondary,
          surface: LSColors.surface,
          background: LSColors.background,
          error: LSColors.error,
        ),
        scaffoldBackgroundColor: LSColors.background,
        inputDecorationTheme: _inputDecorationTheme,
        elevatedButtonTheme: _elevatedButtonTheme,
        textButtonTheme: _textButtonTheme,
        outlinedButtonTheme: _outlinedButtonTheme,
        appBarTheme: const AppBarTheme(
          backgroundColor: LSColors.surface,
          elevation: 0,
          scrolledUnderElevation: 0,
          iconTheme: IconThemeData(color: LSColors.neutral800),
          titleTextStyle: TextStyle(
            fontFamily: LSTypography.fontFamily,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: LSColors.textPrimary,
          ),
        ),
      );

  // ─── Input Decoration ───────────────────────────────────────────────────
  static InputDecorationTheme get _inputDecorationTheme => InputDecorationTheme(
        filled: true,
        fillColor: LSColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: LSSpacing.lg,
          vertical: LSSpacing.lg,
        ),
        border: OutlineInputBorder(
          borderRadius: LSRadius.lgAll,
          borderSide: const BorderSide(color: LSColors.borderDefault),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: LSRadius.lgAll,
          borderSide: const BorderSide(color: LSColors.borderDefault),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: LSRadius.lgAll,
          borderSide: const BorderSide(color: LSColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: LSRadius.lgAll,
          borderSide: const BorderSide(color: LSColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: LSRadius.lgAll,
          borderSide: const BorderSide(color: LSColors.error, width: 2),
        ),
        labelStyle: LSTypography.bodyMedium.copyWith(
          color: LSColors.textSecondary,
        ),
        hintStyle: LSTypography.bodyMedium.copyWith(
          color: LSColors.textDisabled,
        ),
        floatingLabelStyle: LSTypography.labelMedium.copyWith(
          color: LSColors.primary,
        ),
        prefixIconColor: LSColors.neutral400,
        suffixIconColor: LSColors.neutral400,
      );

  // ─── Elevated Button ────────────────────────────────────────────────────
  static ElevatedButtonThemeData get _elevatedButtonTheme =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: LSColors.primary,
          foregroundColor: LSColors.textOnPrimary,
          disabledBackgroundColor: LSColors.neutral300,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(
            horizontal: LSSpacing.xxl,
            vertical: LSSpacing.lg,
          ),
          shape: RoundedRectangleBorder(borderRadius: LSRadius.lgAll),
          textStyle: LSTypography.labelLarge,
          minimumSize: const Size(double.infinity, 52),
        ),
      );

  // ─── Text Button ────────────────────────────────────────────────────────
  static TextButtonThemeData get _textButtonTheme => TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: LSColors.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: LSSpacing.md,
            vertical: LSSpacing.sm,
          ),
          shape: RoundedRectangleBorder(borderRadius: LSRadius.mdAll),
          textStyle: LSTypography.labelLarge,
        ),
      );

  // ─── Outlined Button ────────────────────────────────────────────────────
  static OutlinedButtonThemeData get _outlinedButtonTheme =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: LSColors.primary,
          side: const BorderSide(color: LSColors.borderDefault),
          padding: const EdgeInsets.symmetric(
            horizontal: LSSpacing.xxl,
            vertical: LSSpacing.lg,
          ),
          shape: RoundedRectangleBorder(borderRadius: LSRadius.lgAll),
          textStyle: LSTypography.labelLarge,
          minimumSize: const Size(double.infinity, 52),
        ),
      );
}
