import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: GoogleFonts.inter().fontFamily,
      scaffoldBackgroundColor: AppColors.canvas,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        outline: AppColors.outline,
      ),
      textTheme: TextTheme(
        headlineLarge: GoogleFonts.inter(
          fontSize: 24,
          height: 30 / 24,
          letterSpacing: -0.3,
          fontWeight: FontWeight.w700,
          color: AppColors.onSurface,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 20,
          height: 26 / 20,
          letterSpacing: -0.2,
          fontWeight: FontWeight.w700,
          color: AppColors.onSurface,
        ),
        titleLarge: GoogleFonts.inter(
          fontSize: 17,
          height: 22 / 17,
          letterSpacing: -0.1,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        titleMedium: GoogleFonts.inter(
          fontSize: 15,
          height: 20 / 15,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          height: 21 / 14,
          fontWeight: FontWeight.w400,
          color: AppColors.onSurface,
        ),
        bodySmall: GoogleFonts.inter(
          fontSize: 13,
          height: 18 / 13,
          fontWeight: FontWeight.w400,
          color: AppColors.onSurfaceMuted,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 14,
          height: 18 / 14,
          letterSpacing: 0.1,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: GoogleFonts.inter(
          fontSize: 12,
          height: 16 / 12,
          letterSpacing: 0.2,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 11,
          height: 14 / 11,
          letterSpacing: 0.3,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static TextStyle get monoMedium => GoogleFonts.inter(
        fontSize: 13,
        height: 18 / 13,
        letterSpacing: 0.2,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      );

  static TextStyle get monoSmall => GoogleFonts.inter(
        fontSize: 11,
        height: 14 / 11,
        letterSpacing: 0.2,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurfaceMuted,
      );
}
