import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/map/ride_map.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/bottom_panel.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/status_banner.dart';
import '../booking_providers.dart';
import '../booking_state.dart';

/// Booking confirmation. The Book button is locked while a request is in
/// flight; the notifier also guards against duplicates.
class ConfirmScreen extends ConsumerWidget {
  const ConfirmScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(bookingProvider);
    final notifier = ref.read(bookingProvider.notifier);
    final estimate = s.selectedEstimate;

    if (s.destination == null || estimate == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Confirm ride')),
        body: const EmptyView(
            message: 'Nothing to confirm yet. Pick a destination and a ride.',
            icon: Icons.receipt_long_outlined),
      );
    }

    final failed = s.submission == SubmissionStatus.failed;
    return Scaffold(
      body: Stack(children: [
        Positioned.fill(
          child: RideMap(
            markers: MapMarkers(
                pickup: s.pickup.location,
                destination: s.destination!.location),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Material(
              color: Colors.white,
              shape: const CircleBorder(),
              elevation: 2,
              child: IconButton(
                tooltip: 'Back',
                icon: const Icon(Icons.arrow_back),
                // Can't leave mid-request: the outcome would be unknown.
                onPressed: s.isSubmitting ? null : () => context.pop(),
              ),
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
                  const Text('Confirm your ride', style: AppTypography.title),
                  const SizedBox(height: AppSpacing.md),
                  AppCard(
                    child: Column(children: [
                      _row(Icons.my_location, AppColors.success, s.pickup.name),
                      const Divider(),
                      _row(Icons.place, AppColors.error, s.destination!.name),
                      const Divider(),
                      _kv('Ride', s.category!.label),
                      _kv('Pickup ETA', '${estimate.pickupEtaMinutes} min'),
                      _kv('Trip', '${estimate.distanceKm} km · '
                          '${estimate.tripMinutes} min'),
                      _kv('Payment', 'Cash'),
                      const Divider(),
                      _kv('Estimated fare',
                          '${estimate.currency} ${estimate.fare.toStringAsFixed(2)}',
                          bold: true),
                    ]),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (failed) ...[
                    StatusBanner(
                      type: BannerType.error,
                      message: s.submitFailure!.isRetryable
                          ? '${s.submitFailure!.message} Your booking is safe '
                              'to retry — you will not be charged twice.'
                          : s.submitFailure!.message,
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  if (s.submission == SubmissionStatus.success)
                    const StatusBanner(
                        type: BannerType.success, message: 'Ride requested!')
                  else
                    AppButton(
                      key: const Key('book_button'),
                      label: failed ? 'Retry booking' : 'Book ride',
                      isLoading: s.isSubmitting,
                      onPressed: notifier.book,
                    ),
                ],
              ),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _row(IconData icon, Color color, String text) => Row(children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(text, style: AppTypography.body)),
      ]);

  Widget _kv(String k, String v, {bool bold = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(k, style: AppTypography.caption),
          Text(v, style: bold ? AppTypography.price : AppTypography.body),
        ]),
      );
}
