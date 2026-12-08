import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/map/ride_map.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/bottom_panel.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../../core/widgets/state_views.dart';
import '../ride_providers.dart';
import '../widgets/ride_widgets.dart';

/// "Looking for a driver…" with a pulsing radar.
class SearchingScreen extends ConsumerWidget {
  const SearchingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ride = ref.watch(activeRideProvider.select((s) => s.ride));
    if (ride == null) {
      return const Scaffold(body: LoadingView(message: 'Loading your ride…'));
    }
    return RideBackGuard(
      child: Scaffold(
        body: Stack(children: [
          Positioned.fill(
            child: RideMap(
              markers: MapMarkers(
                  pickup: ride.pickup.location,
                  destination: ride.destination.location),
            ),
          ),
          const SafeArea(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: ResponsiveBody(child: RideBanners()),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ResponsiveBody(
              child: BottomPanel(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _Radar(),
                    const SizedBox(height: AppSpacing.md),
                    const Text('Finding your driver…',
                        textAlign: TextAlign.center, style: AppTypography.title),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                        '${ride.category.label} · '
                        '${ride.currency} ${ride.estimatedFare.toStringAsFixed(2)} est.',
                        textAlign: TextAlign.center,
                        style: AppTypography.caption),
                    const SizedBox(height: AppSpacing.md),
                    RouteSummary(ride: ride),
                    const SizedBox(height: AppSpacing.md),
                    const CancelRideButton(),
                  ],
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _Radar extends StatefulWidget {
  const _Radar();
  @override
  State<_Radar> createState() => _RadarState();
}

class _RadarState extends State<_Radar> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 2))
        ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 90,
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, _) => Stack(alignment: Alignment.center, children: [
            for (final phase in const [0.0, 0.5])
              Opacity(
                opacity: 1 - ((_c.value + phase) % 1),
                child: Container(
                  width: 30 + 60 * ((_c.value + phase) % 1),
                  height: 30 + 60 * ((_c.value + phase) % 1),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: 0.25),
                  ),
                ),
              ),
            const Icon(Icons.local_taxi, color: AppColors.primary, size: 32),
          ]),
        ),
      );
}
