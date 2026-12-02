import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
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
        headlineLarge: GoogleFonts.redHatText(
          fontSize: 24,
          height: 30 / 24,
          letterSpacing: -0.3,
          fontWeight: FontWeight.w700,
          color: AppColors.onSurface,
        ),
        headlineMedium: GoogleFonts.redHatText(
          fontSize: 20,
          height: 26 / 20,
          letterSpacing: -0.2,
          fontWeight: FontWeight.w700,
          color: AppColors.onSurface,
        ),
        titleLarge: GoogleFonts.redHatText(
          fontSize: 17,
          height: 22 / 17,
          letterSpacing: -0.1,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        titleMedium: GoogleFonts.redHatText(
          fontSize: 15,
          height: 20 / 15,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        bodyMedium: GoogleFonts.lato(
          fontSize: 14,
          height: 21 / 14,
          fontWeight: FontWeight.w400,
          color: AppColors.onSurface,
        ),
        bodySmall: GoogleFonts.lato(
          fontSize: 13,
          height: 18 / 13,
          fontWeight: FontWeight.w400,
          color: AppColors.onSurfaceMuted,
        ),
        labelLarge: GoogleFonts.lato(
          fontSize: 14,
          height: 18 / 14,
          letterSpacing: 0.1,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: GoogleFonts.lato(
          fontSize: 12,
          height: 16 / 12,
          letterSpacing: 0.2,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        labelSmall: GoogleFonts.lato(
          fontSize: 11,
          height: 14 / 11,
          letterSpacing: 0.3,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static TextStyle get monoMedium => GoogleFonts.redHatMono(
        fontSize: 13,
        height: 18 / 13,
        letterSpacing: 0.2,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      );

  static TextStyle get monoSmall => GoogleFonts.redHatMono(
        fontSize: 11,
        height: 14 / 11,
        letterSpacing: 0.2,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurfaceMuted,
      );
}