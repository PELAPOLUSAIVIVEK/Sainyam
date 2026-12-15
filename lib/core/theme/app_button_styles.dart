import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_text_styles.dart';

/// Centralized ButtonStyle objects. Buttons in core/widgets/buttons/
/// consume these rather than building their own styling inline.
class AppButtonStyles {
  AppButtonStyles._();

  static const Size _minSize = Size(double.infinity, 48);
  static final _padding = const EdgeInsets.symmetric(horizontal: AppSpacing.lg);

  static ButtonStyle primary = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primary,
    disabledBackgroundColor: AppColors.textDisabled,
    foregroundColor: Colors.white,
    textStyle: AppTextStyles.button,
    minimumSize: _minSize,
    padding: _padding,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
  );

  static ButtonStyle secondary = ElevatedButton.styleFrom(
    backgroundColor: AppColors.secondary,
    disabledBackgroundColor: AppColors.textDisabled,
    foregroundColor: Colors.white,
    textStyle: AppTextStyles.button,
    minimumSize: _minSize,
    padding: _padding,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
  );

  static ButtonStyle outlined = OutlinedButton.styleFrom(
    foregroundColor: AppColors.primary,
    disabledForegroundColor: AppColors.textDisabled,
    textStyle: AppTextStyles.button,
    minimumSize: _minSize,
    padding: _padding,
    side: const BorderSide(color: AppColors.primary),
    shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
  );

  static ButtonStyle text = TextButton.styleFrom(
    foregroundColor: AppColors.primary,
    disabledForegroundColor: AppColors.textDisabled,
    textStyle: AppTextStyles.button,
    padding: _padding,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
  );

  static ButtonStyle danger = ElevatedButton.styleFrom(
    backgroundColor: AppColors.error,
    disabledBackgroundColor: AppColors.textDisabled,
    foregroundColor: Colors.white,
    textStyle: AppTextStyles.button,
    minimumSize: _minSize,
    padding: _padding,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
  );
}
