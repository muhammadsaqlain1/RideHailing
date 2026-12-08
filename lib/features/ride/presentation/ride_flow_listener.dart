import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/router/app_router.dart';
import '../../booking/presentation/booking_providers.dart';
import '../domain/ride_status.dart';
import 'ride_providers.dart';

final rootMessengerKey = GlobalKey<ScaffoldMessengerState>();

/// Moves the user to the right screen whenever the ride status changes, no
/// matter which screen they are on (WebSocket event, REST re-sync, restore).
class RideFlowListener extends ConsumerWidget {
  const RideFlowListener({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(activeRideProvider.select((s) => s.ride), (prev, next) {
      if (next == null) return;
      if (prev?.id == next.id && prev?.status == next.status) return;
      final router = ref.read(routerProvider);
      switch (next.status) {
        case RideStatus.requested:
        case RideStatus.searching:
          router.go(Routes.searching);
        case RideStatus.driverAssigned:
          router.go(Routes.assigned);
        case RideStatus.driverArriving:
        case RideStatus.inProgress:
          router.go(Routes.tracking);
        case RideStatus.completed:
          router.go(Routes.summary);
        case RideStatus.driverCancelled:
          router.go(Routes.driverCancelled);
        case RideStatus.cancelled:
        case RideStatus.failed:
          final failed = next.status == RideStatus.failed;
          router.go(Routes.home);
          rootMessengerKey.currentState?.showSnackBar(SnackBar(
              content: Text(failed
                  ? 'Something went wrong with your ride. Please try again.'
                  : 'Your ride was cancelled.')));
          ref.read(bookingProvider.notifier).reset();
          ref.read(activeRideProvider.notifier).clear();
      }
    });
    return child;
  }
}
