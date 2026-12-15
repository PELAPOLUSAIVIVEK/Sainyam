import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_radius.dart';
import 'app_spacing.dart';
import 'app_text_styles.dart';

/// Centralized InputDecoration builder. AppTextField and friends
/// call AppInputStyles.decoration(...) instead of building their own.
class AppInputStyles {
  AppInputStyles._();

  static InputDecoration decoration({
    required String label,
    String? hint,
    String? helperText,
    String? errorText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    bool required = false,
  }) {
    return InputDecoration(
      label: RichText(
        text: TextSpan(
          text: label,
          style: AppTextStyles.label,
          children: required
              ? [
                  TextSpan(
                    text: ' *',
                    style: AppTextStyles.label.copyWith(color: AppColors.error),
                  ),
                ]
              : null,
        ),
      ),
      hintText: hint,
      hintStyle: AppTextStyles.body.copyWith(color: AppColors.textDisabled),
      helperText: helperText,
      helperMaxLines: 2,
      errorText: errorText,
      errorMaxLines: 2,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm + 4,
      ),
      border: OutlineInputBorder(
        borderRadius: AppRadius.mdRadius,
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.mdRadius,
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.mdRadius,
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: AppRadius.mdRadius,
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: AppRadius.mdRadius,
        borderSide: const BorderSide(color: AppColors.error, width: 1.5),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.mdRadius,
        borderSide: const BorderSide(color: AppColors.border),
      ),
    );
  }
}
