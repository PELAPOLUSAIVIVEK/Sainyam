import 'package:flutter/material.dart';
import '../../theme/app_button_styles.dart';

/// Standard primary CTA (e.g. "SEND ENQUIRY", "LOGIN").
/// `isLoading` disables the button and swaps the label for a spinner
/// so duplicate submission is impossible (Section 58).
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = isLoading || onPressed == null;
    return ElevatedButton(
      style: AppButtonStyles.primary,
      onPressed: disabled ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
            )
          : Text(label),
    );
  }
}
