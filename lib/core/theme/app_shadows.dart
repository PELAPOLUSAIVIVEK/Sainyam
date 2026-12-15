import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Centralized elevation shadows. Kept subtle — SAINYAM avoids
/// "excessive shadows" per the visual style guidelines.
class AppShadows {
  AppShadows._();

  static List<BoxShadow> get card => [
        BoxShadow(
          color: AppColors.textPrimary.withOpacity(0.06),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];

  static List<BoxShadow> get raised => [
        BoxShadow(
          color: AppColors.textPrimary.withOpacity(0.10),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ];
}
