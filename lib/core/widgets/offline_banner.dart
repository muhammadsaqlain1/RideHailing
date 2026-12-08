import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Thin full-width bar shown at the top of the app while offline.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) => Material(
        color: AppColors.ink,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            child: Row(children: [
              const Icon(Icons.wifi_off, size: 18, color: Colors.white),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  'You’re offline. We’ll reconnect automatically.',
                  key: const Key('offline_banner'),
                  style: AppTypography.body.copyWith(color: Colors.white),
                ),
              ),
            ]),
          ),
        ),
      );
}
