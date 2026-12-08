import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum AppButtonVariant { primary, secondary, danger }

/// Full-width button. While [isLoading] it is disabled (the UI "lock" that
/// prevents duplicate submissions) and shows a spinner.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.primary,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;
    final child = isLoading
        ? const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(strokeWidth: 2.5),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 20), const SizedBox(width: 8)],
              Text(label),
            ],
          );
    final shape = RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md));
    const padding = EdgeInsets.symmetric(vertical: 16);
    final action = enabled ? onPressed : null;

    final Widget button = switch (variant) {
      AppButtonVariant.primary => FilledButton(
          onPressed: action,
          style: FilledButton.styleFrom(shape: shape, padding: padding),
          child: child),
      AppButtonVariant.danger => FilledButton(
          onPressed: action,
          style: FilledButton.styleFrom(
              backgroundColor: AppColors.error, shape: shape, padding: padding),
          child: child),
      AppButtonVariant.secondary => OutlinedButton(
          onPressed: action,
          style: OutlinedButton.styleFrom(shape: shape, padding: padding),
          child: child),
    };
    return SizedBox(width: double.infinity, child: button);
  }
}
