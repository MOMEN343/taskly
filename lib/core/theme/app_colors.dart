import 'package:flutter/material.dart';

/// Central color palette shared across the entire app.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF172554);
  static const Color secondary = Color(0xFF4568DC);

  static const Color background = Color(0xFFF4F6FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color white70 = Color(0xB3FFFFFF);
  static const Color transparent = Colors.transparent;
  static const Color shadow = Color(0xFF000000);

  static const Color textPrimary = Color(0xFF172554);
  static const Color textSecondary = Color(0xFF64748B);

  static const Color border = Color(0xFFE5EAF3);
  static const Color error = Color(0xFFDC2626);
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);

  // Common opacity values used with `.withValues(alpha: ...)`
  static const double alphaSubtle = 0.02;
  static const double alphaLight = 0.03;
  static const double alphaSoft = 0.06;
  static const double alphaTint = 0.08;
  static const double alphaBadge = 0.1;
  static const double alphaMedium = 0.12;
  static const double alphaOverlay = 0.2;
  static const double alphaShadow = 0.25;
  static const double alphaBorder = 0.35;
  static const double alphaMuted = 0.5;
  static const double alphaDim = 0.7;
  static const double alphaHigh = 0.8;
  static const double alphaStrong = 0.85;
}
