import 'package:flutter/material.dart';
import '../../theme/app_input_styles.dart';

/// Base reusable text field. AppPasswordField/AppSearchField/etc.
/// (built in later phases as each screen needs them) wrap this same
/// decoration builder rather than each rolling their own.
class AppTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final bool required;
  final bool enabled;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const AppTextField({
    super.key,
    required this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.required = false,
    this.enabled = true,
    this.controller,
    this.onChanged,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      enabled: enabled,
      keyboardType: keyboardType,
      decoration: AppInputStyles.decoration(
        label: label,
        hint: hint,
        helperText: helperText,
        errorText: errorText,
        required: required,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
