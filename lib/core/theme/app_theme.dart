import 'package:flutter/material.dart';

class AppColors {
  static const Color beeYellow = Color(0xFFFFD54F);
  static const Color goldenHoney = Color(0xFFFFB300);
  static const Color darkBrown = Color(0xFF4E342E);
  static const Color softCream = Color(0xFFFFFDE7);
  static const Color mintFresh = Color(0xFF4DB6AC);
  static const Color coralAlert = Color(0xFFE57373);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.softCream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.goldenHoney,
        primary: AppColors.goldenHoney,
        secondary: AppColors.mintFresh,
        surface: AppColors.softCream,
      ),
      fontFamily: 'LouisGeorgeCafe',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.beeYellow,
        foregroundColor: AppColors.darkBrown,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'Heatwood',
          fontSize: 24,
          color: AppColors.darkBrown,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.goldenHoney,
          foregroundColor: AppColors.darkBrown,
          textStyle: const TextStyle(
            fontFamily: 'LouisGeorgeCafe',
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.goldenHoney),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.goldenHoney.withValues(alpha: 0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.darkBrown, width: 2),
        ),
      ),
    );
  }
}
