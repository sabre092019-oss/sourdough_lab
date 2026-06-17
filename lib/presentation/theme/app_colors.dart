import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  /// Primary Color - Premium brown artisan
  static const Color primary = Color(0xFF8B5E3C);

  /// Secondary Color - Warm gold
  static const Color secondary = Color(0xFFD9A066);

  /// Accent Color - Cream
  static const Color accent = Color(0xFFF5E6CC);

  /// Background Color - Off-white
  static const Color background = Color(0xFFFFFDF9);

  /// Text Color - Dark gray
  static const Color textPrimary = Color(0xFF2E2E2E);

  /// Secondary text
  static const Color textSecondary = Color(0xFF666666);

  /// Tertiary text
  static const Color textTertiary = Color(0xFF999999);

  /// Border color
  static const Color border = Color(0xFFDDD7CC);

  /// Light background variant
  static const Color lightBg = Color(0xFFFAF7F2);

  /// Success
  static const Color success = Color(0xFF4CAF50);

  /// Error
  static const Color error = Color(0xFFE53935);

  /// Warning
  static const Color warning = Color(0xFFFFC107);

  /// Info
  static const Color info = Color(0xFF2196F3);

  /// Disabled
  static const Color disabled = Color(0xFFBDBDBD);

  // Shadows
  static const Color shadowColor = Color(0x1A000000);

  // Opacity variants
  static Color primaryWithOpacity(double opacity) =>
      primary.withOpacity(opacity);
  static Color secondaryWithOpacity(double opacity) =>
      secondary.withOpacity(opacity);
  static Color accentWithOpacity(double opacity) =>
      accent.withOpacity(opacity);
  static Color textPrimaryWithOpacity(double opacity) =>
      textPrimary.withOpacity(opacity);
}
