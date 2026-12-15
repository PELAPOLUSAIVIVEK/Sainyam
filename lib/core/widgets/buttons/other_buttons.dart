import 'package:flutter/material.dart';
import '../../theme/app_button_styles.dart';
import '../../theme/app_colors.dart';

/// Shared loading/disabled behavior for the button variants below.
/// Kept as a mixin-style base rather than duplicating the same
/// isLoading ? spinner : label logic four times.
Widget _buttonChild(String label, bool isLoading, Color spinnerColor) {
  if (!isLoading) return Text(label);
  return SizedBox(
    width: 20,
    height: 20,
    child: CircularProgressIndicator(strokeWidth: 2.2, color: spinnerColor),
  );
}

class SecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = isLoading || onPressed == null;
    return ElevatedButton(
      style: AppButtonStyles.secondary,
      onPressed: disabled ? null : onPressed,
      child: _buttonChild(label, isLoading, Colors.white),
    );
  }
}

class OutlinedAppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const OutlinedAppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = isLoading || onPressed == null;
    return OutlinedButton(
      style: AppButtonStyles.outlined,
      onPressed: disabled ? null : onPressed,
      child: _buttonChild(label, isLoading, AppColors.primary),
    );
  }
}

class TextAppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;

  const TextAppButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: AppButtonStyles.text,
      onPressed: onPressed,
      child: Text(label),
    );
  }
}

class DangerButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const DangerButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = isLoading || onPressed == null;
    return ElevatedButton(
      style: AppButtonStyles.danger,
      onPressed: disabled ? null : onPressed,
      child: _buttonChild(label, isLoading, Colors.white),
    );
  }
}
