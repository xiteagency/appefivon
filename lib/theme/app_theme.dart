import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static bool isMinimalTheme = false;

  // Primary colors
  static Color primary = const Color(0xFF7C3AED);
  static Color primaryLight = const Color(0xFFA78BFA);
  static Color primaryDark = const Color(0xFF5B21B6);

  // Accent colors
  static Color accent = const Color(0xFFF472B6);
  static Color accentLight = const Color(0xFFFBCFE8);

  // Warm tones
  static Color warmOrange = const Color(0xFFFB923C);
  static Color warmYellow = const Color(0xFFFBBF24);

  // Calming teals
  static Color teal = const Color(0xFF2DD4BF);
  static Color tealLight = const Color(0xFF99F6E4);

  // Background
  static Color background = const Color(0xFF0F0A1A);
  static Color surface = const Color(0xFF1A1128);
  static Color surfaceLight = const Color(0xFF251B3A);
  static Color surfaceCard = const Color(0xFF2D1F47);

  // Text
  static Color textPrimary = const Color(0xFFF8FAFC);
  static Color textSecondary = const Color(0xFFCBD5E1);
  static Color textMuted = const Color(0xFF94A3B8);

  // Semantic
  static Color success = const Color(0xFF34D399);
  static Color warning = const Color(0xFFFBBF24);
  static Color error = const Color(0xFFF87171);
  static Color info = const Color(0xFF60A5FA);

  // Gradients
  static LinearGradient primaryGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient warmGradient = LinearGradient(
    colors: [warmOrange, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient coolGradient = LinearGradient(
    colors: [primary, teal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient backgroundGradient = LinearGradient(
    colors: [background, const Color(0xFF1A0F2E)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static void setDarkTheme() {
    isMinimalTheme = false;
    primary = const Color(0xFF7C3AED);
    primaryLight = const Color(0xFFA78BFA);
    primaryDark = const Color(0xFF5B21B6);
    accent = const Color(0xFFF472B6);
    accentLight = const Color(0xFFFBCFE8);
    warmOrange = const Color(0xFFFB923C);
    warmYellow = const Color(0xFFFBBF24);
    teal = const Color(0xFF2DD4BF);
    tealLight = const Color(0xFF99F6E4);
    background = const Color(0xFF0F0A1A);
    surface = const Color(0xFF1A1128);
    surfaceLight = const Color(0xFF251B3A);
    surfaceCard = const Color(0xFF2D1F47);
    textPrimary = const Color(0xFFF8FAFC);
    textSecondary = const Color(0xFFCBD5E1);
    textMuted = const Color(0xFF94A3B8);
    _updateGradients(const Color(0xFF1A0F2E));
  }

  static void setMinimalTheme() {
    isMinimalTheme = true;
    primary = const Color(0xFF111111);
    primaryLight = const Color(0xFF333333);
    primaryDark = const Color(0xFF000000);
    accent = const Color(0xFF666666);
    accentLight = const Color(0xFFEEEEEE);
    warmOrange = const Color(0xFFF97316);
    warmYellow = const Color(0xFFEAB308);
    teal = const Color(0xFF14B8A6);
    tealLight = const Color(0xFFCCFBF1);
    background = const Color(0xFFF9FAFB);
    surface = const Color(0xFFFFFFFF);
    surfaceLight = const Color(0xFFF3F4F6);
    surfaceCard = const Color(0xFFFFFFFF);
    textPrimary = const Color(0xFF111827);
    textSecondary = const Color(0xFF4B5563);
    textMuted = const Color(0xFF9CA3AF);
    _updateGradients(background);
  }

  static void _updateGradients(Color bgEnd) {
    primaryGradient = LinearGradient(colors: [primary, accent], begin: Alignment.topLeft, end: Alignment.bottomRight);
    warmGradient = LinearGradient(colors: [warmOrange, accent], begin: Alignment.topLeft, end: Alignment.bottomRight);
    coolGradient = LinearGradient(colors: [primary, teal], begin: Alignment.topLeft, end: Alignment.bottomRight);
    backgroundGradient = LinearGradient(colors: [background, bgEnd], begin: Alignment.topCenter, end: Alignment.bottomCenter);
  }
}

class AppTheme {
  static ThemeData get currentTheme {
    return ThemeData(
      brightness: AppColors.isMinimalTheme ? Brightness.light : Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme(
        brightness: AppColors.isMinimalTheme ? Brightness.light : Brightness.dark,
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.accent,
        onSecondary: Colors.white,
        error: AppColors.error,
        onError: Colors.white,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: GoogleFonts.interTextTheme(
        ThemeData.dark().textTheme,
      ).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppColors.isMinimalTheme ? 16 : 20),
          side: AppColors.isMinimalTheme ? BorderSide(color: AppColors.surfaceLight, width: 1) : BorderSide.none,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppColors.isMinimalTheme ? 12 : 16),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.isMinimalTheme ? 12 : 16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.isMinimalTheme ? 12 : 16),
          borderSide: BorderSide(color: AppColors.primary, width: AppColors.isMinimalTheme ? 1.5 : 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        hintStyle: const TextStyle(color: AppColors.textMuted),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: AppColors.isMinimalTheme ? const TextStyle(fontWeight: FontWeight.w600) : null,
      ),
    );
  }
}
