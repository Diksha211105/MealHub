import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get light {
    final baseTextTheme = GoogleFonts.poppinsTextTheme();

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.cardColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.gradientStart,
        primary: AppColors.gradientStart,
        surface: AppColors.cardColor,
      ),
      textTheme: baseTextTheme,
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static TextStyle authHeader({
    Color color = AppColors.whiteTextColor,
    double size = 22,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle authTitle({
    Color color = AppColors.authTextPrimary,
    double size = 18,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle authLabel({
    Color color = AppColors.authTextPrimary,
    double size = 14,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle authBody({
    Color color = AppColors.authInputHint,
    double size = 14,
    FontWeight weight = FontWeight.w400,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: weight,
      color: color,
    );
  }

  static TextStyle authCaption({
    Color color = AppColors.authInputHint,
    FontWeight weight = FontWeight.w400,
  }) {
    return GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: weight,
      color: color,
    );
  }

  static TextStyle authButton({
    Color color = AppColors.whiteTextColor,
    double size = 18,
  }) {
    return GoogleFonts.poppins(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }

  static TextStyle authOtpDigit({
    Color color = AppColors.authTextPrimary,
  }) {
    return GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }
}
