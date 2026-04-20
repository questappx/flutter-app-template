import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_text_styles.dart';

class AppTheme {
  static ThemeData lightTheme() {
    const seedColor = Color(0xFF1861F2);
    final colorScheme = ColorScheme.fromSeed(seedColor: seedColor);
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: GoogleFonts.inter().fontFamily,
      textTheme: AppTextStyles.textTheme(),
      scaffoldBackgroundColor: const Color(0xFFF7F9FC),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(),
      ),
      cardTheme: const CardThemeData(
        color: Colors.white,
        margin: EdgeInsets.zero,
      ),
    );
  }
}
