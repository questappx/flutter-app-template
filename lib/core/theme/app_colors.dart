import 'package:flutter/material.dart';

/// Central palette and semantic surface colors for the app.
abstract final class AppColors {
  AppColors._();

  static const Color textPrimary = Color(0xFF111827);
  static const Color textMuted = Color(0xFF666D80);
  static const Color borderSubtle = Color(0xFFE2E5EA);
  static const Color scaffoldSurfaceMuted = Color(0xFFECEFF3);
  static const Color surface = Color(0xFFFFFFFF);

  /// Filled text fields (auth screens).
  static const Color inputFill = Color(0xFFF3F4F6);

  /// Primary actions (checkbox, links); matches [AppTheme] seed.
  static const Color primary = Color(0xFF1861F2);
  static const Color secondary = Color(0xFF288BD1);

  /// Bottom navigation (and similar tabs): inactive glyph tint (Figma neutral).
  static const Color navInactiveIcon = Color(0xFFB1B1B1);

  /// Soft shadow under elevated cards (e.g. auth get-started sheet).
  static final Color cardShadow = Colors.black.withValues(alpha: 0.06);

  /// Auth inline warning banner (soft pink pill behind message).
  static const Color authWarningBannerBackground = Color(0xFFFFE8EC);

  /// Auth field error border and icon emphasis (rose).
  static const Color authErrorBorder = Color(0xFFF43F5E);

  /// Solid badge behind “!” on the auth warning banner.
  static const Color authErrorBadge = Color(0xFFE11D48);
}
