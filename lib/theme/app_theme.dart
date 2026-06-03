import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary
  static const Color primary = Color(0xFF006E1C);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF4CAF50);
  static const Color onPrimaryContainer = Color(0xFF003C0B);

  // Secondary
  static const Color secondary = Color(0xFF286B33);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFABF4AC);
  static const Color onSecondaryContainer = Color(0xFF2E7238);

  // Tertiary
  static const Color tertiary = Color(0xFFA63360);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFF26F9D);
  static const Color onTertiaryContainer = Color(0xFF690034);

  // Surface
  static const Color surface = Color(0xFFF5FBEF);
  static const Color onSurface = Color(0xFF171D16);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF0F6EA);
  static const Color surfaceContainer = Color(0xFFEAF0E4);
  static const Color surfaceContainerHigh = Color(0xFFE4EADE);
  static const Color surfaceContainerHighest = Color(0xFFDEE4D9);
  static const Color surfaceVariant = Color(0xFFDEE4D9);
  static const Color onSurfaceVariant = Color(0xFF3F4A3C);

  // Others
  static const Color outline = Color(0xFF6F7A6B);
  static const Color outlineVariant = Color(0xFFBECAB9);
  static const Color background = Color(0xFFF5FBEF);
  static const Color onBackground = Color(0xFF171D16);
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);

  // Accent
  static const Color accentYellow = Color(0xFFFFEB3B);
  static const Color accentYellowDark = Color(0xFFFBC02D);
  static const Color accentGreen = Color(0xFF81C784);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.onSecondaryContainer,
        tertiary: AppColors.tertiary,
        onTertiary: AppColors.onTertiary,
        tertiaryContainer: AppColors.tertiaryContainer,
        onTertiaryContainer: AppColors.onTertiaryContainer,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        error: AppColors.error,
        onError: AppColors.onError,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.plusJakartaSans(
          fontSize: 48,
          fontWeight: FontWeight.w800,
          height: 56 / 48,
          letterSpacing: -0.02 * 48,
          color: AppColors.onSurface,
        ),
        displayMedium: GoogleFonts.plusJakartaSans(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          height: 38 / 32,
          color: AppColors.onSurface,
        ),
        headlineLarge: GoogleFonts.plusJakartaSans(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          height: 40 / 32,
          color: AppColors.onSurface,
        ),
        headlineMedium: GoogleFonts.plusJakartaSans(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          height: 30 / 24,
          color: AppColors.onSurface,
        ),
        bodyLarge: GoogleFonts.quicksand(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          height: 32 / 22,
          color: AppColors.onSurface,
        ),
        bodyMedium: GoogleFonts.quicksand(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          height: 26 / 18,
          color: AppColors.onSurface,
        ),
        labelLarge: GoogleFonts.quicksand(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          height: 24 / 18,
          letterSpacing: 0.05 * 18,
          color: AppColors.onSurface,
        ),
        labelMedium: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          height: 24 / 20,
          color: AppColors.onSurface,
        ),
      ),
      scaffoldBackgroundColor: AppColors.background,
    );
  }
}
