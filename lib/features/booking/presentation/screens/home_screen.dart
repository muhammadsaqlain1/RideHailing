import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/env.dart';
import '../../../../core/map/ride_map.dart';
import '../../../../core/providers.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/bottom_panel.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../auth/presentation/auth_providers.dart';
import '../../../../mock/demo_controls_sheet.dart';
import '../booking_providers.dart';

/// Home: map with nearby drivers and the "Where to?" entry point.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booking = ref.watch(bookingProvider);
    final nearby = ref.watch(nearbyDriversProvider).value ?? const [];
    final Env env = ref.watch(envProvider);
    final name = ref.watch(authProvider).session?.name ?? '';

    return Scaffold(
      body: Stack(children: [
        Positioned.fill(
          child: RideMap(
            markers: MapMarkers(
              pickup: booking.pickup.location,
              destination: booking.destination?.location,
              nearbyDrivers: [for (final d in nearby) d.location],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Row(children: [
              _RoundButton(
                icon: Icons.logout,
                tooltip: 'Log out',
                onTap: () => ref.read(authProvider.notifier).logout(),
              ),
              const Spacer(),
              if (env.useMock)
                _RoundButton(
                  icon: Icons.science_outlined,
                  tooltip: 'Demo controls',
                  onTap: () => showDemoControls(context),
                ),
            ]),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: ResponsiveBody(
            child: BottomPanel(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('Hi $name, where to?', style: AppTypography.title),
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  onTap: () => context.push('${Routes.locations}/pickup'),
                  child: _PlaceRow(
                    icon: Icons.my_location,
                    color: AppColors.success,
                    label: 'Pickup',
                    value: booking.pickup.name,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppCard(
                  key: const Key('where_to'),
                  onTap: () => context.push('${Routes.locations}/destination'),
                  child: _PlaceRow(
                    icon: Icons.place,
                    color: AppColors.error,
                    label: 'Destination',
                    value: booking.destination?.name ?? 'Where to?',
                  ),
                ),
                if (booking.destination != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    label: 'See ride options',
                    onPressed: () => context.push(Routes.categories),
                  ),
                ],
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}

class _PlaceRow extends StatelessWidget {
  const _PlaceRow({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(children: [
        Icon(icon, color: color),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: AppTypography.caption),
            Text(value, style: AppTypography.body),
          ]),
        ),
        const Icon(Icons.chevron_right, color: AppColors.inkMuted),
      ]);
}

class _RoundButton extends StatelessWidget {
  const _RoundButton(
      {required this.icon, required this.tooltip, required this.onTap});
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.white,
        shape: const CircleBorder(),
        elevation: 2,
        child: IconButton(icon: Icon(icon), tooltip: tooltip, onPressed: onTap),
      );
}
