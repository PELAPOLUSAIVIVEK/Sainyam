import 'package:flutter/material.dart';

/// Centralized color palette for SAINYAM.
///
/// Never reference a raw Color/hex value anywhere outside this file.
/// If a screen needs a color that isn't here, add it here first.
class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF0F4C81); // deep trust-blue
  static const Color primaryDark = Color(0xFF0A3A63);
  static const Color secondary = Color(0xFFE8892C); // warm CTA accent

  // Surfaces
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE1E4E8);

  // Text
  static const Color textPrimary = Color(0xFF1A1D21);
  static const Color textSecondary = Color(0xFF5B6572);
  static const Color textDisabled = Color(0xFFA1A8B0);

  // Semantic
  static const Color success = Color(0xFF1E8E5A);
  static const Color warning = Color(0xFFB98900);
  static const Color error = Color(0xFFC53030);
  static const Color info = Color(0xFF2563A8);

  // Overlays / misc
  static const Color scrim = Color(0x66000000);
  static const Color skeletonBase = Color(0xFFE9EBEE);
  static const Color skeletonHighlight = Color(0xFFF5F6F8);
}
