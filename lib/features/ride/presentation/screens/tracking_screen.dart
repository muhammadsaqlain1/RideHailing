import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/map/ride_map.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/bottom_panel.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/status_banner.dart';
import '../../domain/ride_status.dart';
import '../ride_providers.dart';
import '../widgets/ride_widgets.dart';

/// Live tracking: moving marker, status banner, ETA countdown.
class TrackingScreen extends ConsumerWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ride = ref.watch(activeRideProvider.select((s) => s.ride));
    if (ride == null) {
      return const Scaffold(body: LoadingView(message: 'Loading your ride…'));
    }
    final inProgress = ride.status == RideStatus.inProgress;

    return RideBackGuard(
      child: Scaffold(
        body: Stack(children: [
          Positioned.fill(
            child: RideMap(
              markers: MapMarkers(
                pickup: ride.pickup.location,
                destination: ride.destination.location,
                driver: ride.driverLocation,
                driverTarget:
                    inProgress ? ride.destination.location : ride.pickup.location,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: ResponsiveBody(
                child: Column(children: [
                  StatusBanner(
                    key: const Key('status_banner'),
                    type: inProgress ? BannerType.success : BannerType.info,
                    message: inProgress
                        ? 'On your way to ${ride.destination.name}'
                        : 'Your driver is on the way',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const RideBanners(),
                ]),
              ),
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
                    if (ride.driver != null) ...[
                      DriverCard(driver: ride.driver!, compact: true),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    EtaCountdown(
                        label: inProgress
                            ? 'Arriving at destination in'
                            : 'Driver arrives in'),
                    const SizedBox(height: AppSpacing.md),
                    RouteSummary(ride: ride),
                    if (!inProgress) ...[
                      const SizedBox(height: AppSpacing.md),
                      const CancelRideButton(),
                    ],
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
