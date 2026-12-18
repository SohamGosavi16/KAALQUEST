// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ANVESHAN Apple Maps-inspired Dark Ocean Blue design system.
class AnveshanTheme {
  // Primary Dark Ocean Blue palette
  static const Color bgMain = Color(0xFF050A12);
  static const Color bgSecondary = Color(0xFF0B1220);
  static const Color cardBg = Color(0xFF101B2B);
  static const Color surfaceElevated = Color(0xFF142235);
  static const Color primaryBlue = Color(0xFF087EFF);
  static const Color secondaryBlue = Color(0xFF42B7FF);
  static const Color oceanDim = Color(0xFF1B4575);
  static const Color textPrimary = Color(0xFFF4F7FC);
  static const Color textSecondary = Color(0xFF9BAEC4);
  static const Color textMuted = Color(0xFF71849B);
  static const Color border = Color(0xFF233349);
  static const Color success = Color(0xFF34B374);
  static const Color danger = Color(0xFFE05A5A);

  // Semantic aliases preserved for existing callers (zero gold/amber hues)
  static const Color obsidian = bgMain;
  static const Color surface = cardBg;
  static const Color gold = primaryBlue;
  static const Color goldBright = secondaryBlue;
  static const Color goldDim = oceanDim;
  static const Color parchment = textPrimary;
  static const Color muted = textSecondary;
  static const Color info = secondaryBlue;

  static ThemeData buildDarkTheme() {
    const colorScheme = ColorScheme.dark(
      primary: primaryBlue,
      onPrimary: textPrimary,
      primaryContainer: Color(0xFF0F2D52),
      onPrimaryContainer: secondaryBlue,
      secondary: secondaryBlue,
      onSecondary: bgMain,
      surface: cardBg,
      onSurface: textPrimary,
      surfaceContainerHighest: surfaceElevated,
      onSurfaceVariant: textSecondary,
      error: danger,
      onError: textPrimary,
      errorContainer: Color(0xFF3A1A1E),
      onErrorContainer: Color(0xFFFFB8B8),
      outline: border,
    );

    final baseText = GoogleFonts.interTextTheme(ThemeData.dark().textTheme);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bgMain,
      textTheme: baseText.copyWith(
        displaySmall: baseText.displaySmall?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
        headlineSmall: baseText.headlineSmall?.copyWith(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleLarge: baseText.titleLarge?.copyWith(
          color: textPrimary,
          fontSize: 19,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
        ),
        titleMedium: baseText.titleMedium?.copyWith(
          color: textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: baseText.bodyMedium?.copyWith(
          color: textPrimary.withOpacity(0.92),
          fontSize: 14,
          height: 1.45,
        ),
        bodySmall: baseText.bodySmall?.copyWith(
          color: textSecondary,
          fontSize: 12.5,
          height: 1.35,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: bgMain,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: baseText.titleLarge?.copyWith(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: primaryBlue, width: 1.5),
        ),
        labelStyle: const TextStyle(color: textSecondary),
        hintStyle: const TextStyle(color: textMuted),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: textPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: secondaryBlue,
          side: const BorderSide(color: border),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: secondaryBlue),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: bgSecondary,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: bgSecondary,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: border),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surfaceElevated,
        contentTextStyle: const TextStyle(color: textPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: border),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      dividerTheme: const DividerThemeData(color: border, thickness: 1),
    );
  }
}
