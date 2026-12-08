import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/map/ride_map.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/bottom_panel.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/status_banner.dart';
import '../ride_providers.dart';
import '../widgets/ride_widgets.dart';

/// Shown right after a driver accepts: who is coming and how far away.
class DriverAssignedScreen extends ConsumerWidget {
  const DriverAssignedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ride = ref.watch(activeRideProvider.select((s) => s.ride));
    if (ride == null || ride.driver == null) {
      return const Scaffold(body: LoadingView(message: 'Loading driver…'));
    }
    return RideBackGuard(
      child: Scaffold(
        body: Stack(children: [
          Positioned.fill(
            child: RideMap(
              markers: MapMarkers(
                pickup: ride.pickup.location,
                destination: ride.destination.location,
                driver: ride.driverLocation,
                driverTarget: ride.pickup.location,
              ),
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
                    const StatusBanner(
                        type: BannerType.success,
                        message: 'Driver found! They are heading to you.'),
                    const SizedBox(height: AppSpacing.md),
                    DriverCard(driver: ride.driver!),
                    const SizedBox(height: AppSpacing.md),
                    const EtaCountdown(label: 'Arrives in'),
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
