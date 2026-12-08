import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/status_banner.dart';
import '../../../../services/websocket_service.dart';
import '../../domain/driver.dart';
import '../../domain/ride.dart';
import '../../domain/ride_status.dart';
import '../ride_providers.dart';

/// Driver details card (name, rating, vehicle, plate).
class DriverCard extends StatelessWidget {
  const DriverCard({super.key, required this.driver, this.compact = false});
  final Driver driver;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(children: [
        CircleAvatar(
          radius: compact ? 22 : 28,
          backgroundColor: AppColors.primary.withValues(alpha: 0.12),
          child: Text(driver.name.substring(0, 1),
              style: AppTypography.title.copyWith(color: AppColors.primary)),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(driver.name, style: AppTypography.title),
            Row(children: [
              const Icon(Icons.star, size: 16, color: AppColors.warning),
              const SizedBox(width: 4),
              Text(driver.rating.toStringAsFixed(1), style: AppTypography.caption),
            ]),
            Text(driver.vehicleModel, style: AppTypography.caption),
          ]),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          child: Text(driver.plate,
              key: const Key('driver_plate'),
              style: AppTypography.body.copyWith(fontWeight: FontWeight.w700)),
        ),
      ]),
    );
  }
}

/// Pickup → destination summary rows.
class RouteSummary extends StatelessWidget {
  const RouteSummary({super.key, required this.ride});
  final Ride ride;

  @override
  Widget build(BuildContext context) => Column(children: [
        Row(children: [
          const Icon(Icons.my_location, size: 18, color: AppColors.success),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(ride.pickup.name, style: AppTypography.body)),
        ]),
        const SizedBox(height: AppSpacing.sm),
        Row(children: [
          const Icon(Icons.place, size: 18, color: AppColors.error),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(ride.destination.name, style: AppTypography.body)),
        ]),
      ]);
}

/// Counts down locally between server ETA updates.
class EtaCountdown extends ConsumerStatefulWidget {
  const EtaCountdown({super.key, required this.label});
  final String label;

  @override
  ConsumerState<EtaCountdown> createState() => _EtaCountdownState();
}

class _EtaCountdownState extends ConsumerState<EtaCountdown> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(activeRideProvider);
    final eta = s.ride?.etaSeconds;
    final anchor = s.etaAnchor;
    var text = '—';
    if (eta != null && anchor != null) {
      final elapsed = ref.read(clockProvider)().difference(anchor).inSeconds;
      final left = (eta - elapsed).clamp(0, 1 << 30);
      text = '${left ~/ 60}:${(left % 60).toString().padLeft(2, '0')}';
    }
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(widget.label, style: AppTypography.caption),
      Text(text, key: const Key('eta_text'), style: AppTypography.price),
    ]);
  }
}

/// Connection / staleness / error banners for ride screens.
class RideBanners extends ConsumerWidget {
  const RideBanners({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(activeRideProvider);
    final notifier = ref.read(activeRideProvider.notifier);
    final ride = s.ride;
    final banners = <Widget>[];

    if (s.socket == SocketStatus.reconnecting) {
      banners.add(const StatusBanner(
        key: Key('banner_reconnecting'),
        type: BannerType.warning,
        message: 'Live connection lost. Reconnecting…',
      ));
    }
    if (s.locationStale && ride != null && ride.status.tracksDriver) {
      banners.add(const StatusBanner(
        key: Key('banner_stale'),
        type: BannerType.warning,
        message: 'Driver location unavailable. Showing last known position '
            'and refreshing…',
      ));
    }
    if (s.failure != null) {
      banners.add(StatusBanner(
        key: const Key('banner_failure'),
        type: BannerType.error,
        message: s.failure!.message,
        actionLabel: 'Dismiss',
        onAction: notifier.dismissFailure,
      ));
    }
    if (banners.isEmpty) return const SizedBox.shrink();
    return Column(children: [
      for (final b in banners)
        Padding(padding: const EdgeInsets.only(bottom: AppSpacing.sm), child: b),
    ]);
  }
}

/// Handles the system back button during an active ride: never silently
/// leaves; offers to cancel instead (or explains when cancelling isn't
/// possible).
class RideBackGuard extends ConsumerWidget {
  const RideBackGuard({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) confirmCancelRide(context, ref, fromBack: true);
        },
        child: child,
      );
}

/// Cancel flow dialog shared by the cancel button and the back button.
Future<void> confirmCancelRide(BuildContext context, WidgetRef ref,
    {bool fromBack = false}) async {
  final notifier = ref.read(activeRideProvider.notifier);
  final ride = ref.read(activeRideProvider).ride;
  if (ride == null) return;

  if (!notifier.canCancel || ride.status == RideStatus.inProgress) {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ride in progress'),
        content: const Text('You can’t leave this screen during a trip. Your '
            'ride will finish automatically when you arrive.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(), child: const Text('OK'))
        ],
      ),
    );
    return;
  }
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Cancel this ride?'),
      content: Text(fromBack
          ? 'Going back will not cancel your ride. Do you want to cancel it?'
          : 'Your driver will be notified.'),
      actions: [
        TextButton(
            key: const Key('keep_ride'),
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep ride')),
        TextButton(
            key: const Key('confirm_cancel'),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Cancel ride',
                style: TextStyle(color: AppColors.error))),
      ],
    ),
  );
  if (confirmed == true) await notifier.cancel();
}

class CancelRideButton extends ConsumerWidget {
  const CancelRideButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(activeRideProvider);
    return AppButton(
      key: const Key('cancel_ride'),
      label: 'Cancel ride',
      variant: AppButtonVariant.secondary,
      isLoading: s.isCancelling,
      onPressed: () => confirmCancelRide(context, ref),
    );
  }
}
