import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../core/widgets/status_banner.dart';
import '../../../booking/presentation/booking_providers.dart';
import '../../../booking/presentation/booking_state.dart';
import '../ride_providers.dart';

/// The driver cancelled after accepting: tell the rider and offer to rebook.
class DriverCancelledScreen extends ConsumerWidget {
  const DriverCancelledScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ride = ref.watch(activeRideProvider.select((s) => s.ride));
    final booking = ref.watch(bookingProvider);
    if (ride == null) {
      return const Scaffold(body: EmptyView(message: 'Nothing to show.'));
    }

    Future<void> home() async {
      await ref.read(activeRideProvider.notifier).clear();
      ref.read(bookingProvider.notifier).reset();
      if (context.mounted) context.go(Routes.home);
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) home();
      },
      child: Scaffold(
        body: SafeArea(
          child: ResponsiveBody(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.person_off_outlined,
                      size: 64, color: AppColors.warning),
                  const SizedBox(height: AppSpacing.md),
                  const Text('Your driver cancelled',
                      textAlign: TextAlign.center, style: AppTypography.headline),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                      ride.cancelReason ??
                          'The driver can no longer take this ride.',
                      textAlign: TextAlign.center,
                      style: AppTypography.caption),
                  const SizedBox(height: AppSpacing.lg),
                  if (booking.submission == SubmissionStatus.failed &&
                      booking.submitFailure != null) ...[
                    StatusBanner(
                        type: BannerType.error,
                        message: booking.submitFailure!.message),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  AppButton(
                    key: const Key('rebook_button'),
                    label: 'Find another driver',
                    icon: Icons.refresh,
                    isLoading: booking.isSubmitting,
                    onPressed: () =>
                        ref.read(bookingProvider.notifier).rebookFrom(ride),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: 'Back to home',
                    variant: AppButtonVariant.secondary,
                    onPressed: booking.isSubmitting ? null : home,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
