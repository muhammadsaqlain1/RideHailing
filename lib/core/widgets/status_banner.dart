import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum BannerType { info, success, warning, error }

/// Inline banner used for offline, reconnecting, stale-location and error
/// messages.
class StatusBanner extends StatelessWidget {
  const StatusBanner({
    super.key,
    required this.message,
    this.type = BannerType.info,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final BannerType type;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final (color, icon) = switch (type) {
      BannerType.info => (AppColors.info, Icons.info_outline),
      BannerType.success => (AppColors.success, Icons.check_circle_outline),
      BannerType.warning => (AppColors.warning, Icons.warning_amber_rounded),
      BannerType.error => (AppColors.error, Icons.error_outline),
    };
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md, vertical: AppSpacing.sm + 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(message, style: AppTypography.body)),
          if (actionLabel != null && onAction != null)
            TextButton(onPressed: onAction, child: Text(actionLabel!)),
        ],
      ),
    );
  }
}
