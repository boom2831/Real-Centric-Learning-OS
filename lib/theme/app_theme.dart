import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Convenience helper — use AppTextStyles.heading() anywhere a heading is needed.
class AppTextStyles {
  static TextStyle heading({
    double fontSize = 16,
    Color color = AppColors.textDark,
  }) =>
      GoogleFonts.shantellSans(
        fontSize: fontSize,
        fontWeight: FontWeight.w600, // SemiBold
        color: color,
      );
}

class AppColors {
  static const skyBlue = Color(0xFFADD8F0);
  static const lightBlue = Color(0xFFBDE8F8);
  static const bgGradientTop = Color(0xFF9DD4EE);
  static const bgGradientBottom = Color(0xFFD6EFFC);
  static const white = Colors.white;
  static const cardWhite = Color(0xFFF5FBFF);
  static const purpleAccent = Color(0xFF7B5EA7);
  static const purpleBorder = Color(0xFF9B7FD4);
  static const navBg = Color(0xFFEAF6FD);
  static const textDark = Color(0xFF1A2340);
  static const textMid = Color(0xFF3A4A6B);
  static const progressPurple = Color(0xFF7B5EA7);
  static const progressBg = Color(0xFFE0D4F5);
  static const realityCardBg = Color(0xFFB8D8F0);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.purpleAccent,
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: AppColors.bgGradientTop,
      );
}
