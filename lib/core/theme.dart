import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFFE0E5EC);
  static const Color text = Color(0xFF3D4852);
  static const Color accent = Color(0xFF6C63FF);
  
  static const Color lightShadow = Colors.white;
  static Color darkShadow = const Color(0xFFA3B1C6).withOpacity(0.7);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.accent,
        background: AppColors.background,
        onBackground: AppColors.text,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.plusJakartaSans(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: AppColors.text,
        ),
        displayMedium: GoogleFonts.plusJakartaSans(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.text,
        ),
        bodyLarge: GoogleFonts.dmSans(
          fontSize: 16,
          color: AppColors.text,
        ),
        bodyMedium: GoogleFonts.dmSans(
          fontSize: 14,
          color: AppColors.text,
        ),
      ),
    );
  }

  static List<BoxShadow> get neumorphicShadows => [
        BoxShadow(
          color: AppColors.lightShadow,
          offset: const Offset(-5, -5),
          blurRadius: 10,
        ),
        BoxShadow(
          color: AppColors.darkShadow,
          offset: const Offset(5, 5),
          blurRadius: 10,
        ),
      ];

  static List<BoxShadow> get neumorphicShadowsInset => [
        BoxShadow(
          color: AppColors.lightShadow,
          offset: const Offset(2, 2),
          blurRadius: 5,
        ),
        BoxShadow(
          color: AppColors.darkShadow,
          offset: const Offset(-2, -2),
          blurRadius: 5,
        ),
      ];
}
