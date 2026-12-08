import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../booking/presentation/booking_providers.dart';
import '../../domain/ride_status.dart';
import '../ride_providers.dart';
import '../widgets/ride_widgets.dart';

/// Final fare and trip summary.
class SummaryScreen extends ConsumerWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ride = ref.watch(activeRideProvider.select((s) => s.ride));
    if (ride == null || ride.status != RideStatus.completed) {
      return Scaffold(
        appBar: AppBar(title: const Text('Trip summary')),
        body: const EmptyView(
            message: 'No completed trip to show.', icon: Icons.receipt_long),
      );
    }
    final fare = ride.finalFare ?? ride.estimatedFare;

    Future<void> done() async {
      await ref.read(activeRideProvider.notifier).clear();
      ref.read(bookingProvider.notifier).reset();
      if (context.mounted) context.go(Routes.home);
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) done();
      },
      child: Scaffold(
        appBar: AppBar(
            title: const Text('Trip summary'), automaticallyImplyLeading: false),
        body: ResponsiveBody(
          child: ListView(padding: const EdgeInsets.all(AppSpacing.md), children: [
            const SizedBox(height: AppSpacing.md),
            const Icon(Icons.check_circle, size: 64, color: AppColors.success),
            const SizedBox(height: AppSpacing.sm),
            const Text('You have arrived',
                textAlign: TextAlign.center, style: AppTypography.headline),
            const SizedBox(height: AppSpacing.md),
            Text('${ride.currency} ${fare.toStringAsFixed(2)}',
                key: const Key('final_fare'),
                textAlign: TextAlign.center,
                style: AppTypography.headline.copyWith(fontSize: 36)),
            const Text('Total fare · Cash',
                textAlign: TextAlign.center, style: AppTypography.caption),
            const SizedBox(height: AppSpacing.lg),
            AppCard(
                child: Column(children: [
              RouteSummary(ride: ride),
              const Divider(height: AppSpacing.lg),
              _kv('Ride type', ride.category.label),
              _kv('Distance', '${ride.distanceKm?.toStringAsFixed(1) ?? '—'} km'),
              _kv('Duration', '${ride.durationMinutes ?? '—'} min'),
              _kv('Estimated fare',
                  '${ride.currency} ${ride.estimatedFare.toStringAsFixed(2)}'),
              _kv('Final fare', '${ride.currency} ${fare.toStringAsFixed(2)}',
                  bold: true),
            ])),
            if (ride.driver != null) ...[
              const SizedBox(height: AppSpacing.md),
              DriverCard(driver: ride.driver!, compact: true),
            ],
            const SizedBox(height: AppSpacing.lg),
            AppButton(key: const Key('done_button'), label: 'Done', onPressed: done),
          ]),
        ),
      ),
    );
  }

  Widget _kv(String k, String v, {bool bold = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(k, style: AppTypography.caption),
          Text(v, style: bold ? AppTypography.price : AppTypography.body),
        ]),
      );
}
