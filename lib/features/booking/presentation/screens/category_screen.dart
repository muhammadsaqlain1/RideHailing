import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/map/ride_map.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/bottom_panel.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../../core/widgets/state_views.dart';
import '../../domain/fare_estimate.dart';
import '../booking_providers.dart';
import '../booking_state.dart';

/// Ride category selection with fare + ETA estimates.
class CategoryScreen extends ConsumerStatefulWidget {
  const CategoryScreen({super.key});

  @override
  ConsumerState<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends ConsumerState<CategoryScreen> {
  @override
  void initState() {
    super.initState();
    // Provider mutation must not happen during build.
    Future.microtask(() {
      if (mounted && ref.read(bookingProvider).estimates == null) {
        ref.read(bookingProvider.notifier).loadEstimates();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(bookingProvider);
    final notifier = ref.read(bookingProvider.notifier);

    return Scaffold(
      body: Stack(children: [
        Positioned.fill(
          child: RideMap(
            markers: MapMarkers(
              pickup: s.pickup.location,
              destination: s.destination?.location,
            ),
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
                onPressed: () => context.pop(),
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: ResponsiveBody(
            child: BottomPanel(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                    maxHeight: MediaQuery.sizeOf(context).height * 0.6),
                child: s.destination == null
                    ? const EmptyView(
                        message: 'Pick a destination to see ride options.',
                        icon: Icons.place_outlined)
                    : _body(s, notifier),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  /// Loading/error/empty views shrink-wrap inside the panel (scrollable so
  /// large text scales never overflow).
  Widget _state(Widget child) => SingleChildScrollView(
        child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 160), child: child),
      );

  Widget _body(BookingState s, BookingNotifier notifier) {
    final estimates = s.estimates;
    if (estimates == null || estimates.isLoading) {
      return _state(const LoadingView(message: 'Calculating fares…'));
    }
    if (estimates.hasError) {
      final f = estimates.error is Failure
          ? estimates.error! as Failure
          : const UnknownFailure();
      return _state(ErrorView(failure: f, onRetry: notifier.loadEstimates));
    }
    final list = estimates.requireValue;
    if (list.isEmpty) {
      return const SizedBox(
          height: 180,
          child: EmptyView(
              message: 'No rides available for this trip right now.',
              icon: Icons.directions_car_outlined));
    }
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'Choose a ride · ${list.first.distanceKm} km',
          style: AppTypography.title,
        ),
      ),
      const SizedBox(height: AppSpacing.sm),
      Flexible(
        child: ListView(shrinkWrap: true, children: [
          for (final e in list)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _CategoryCard(
                estimate: e,
                selected: e.category == s.category,
                onTap: () => notifier.selectCategory(e.category),
              ),
            ),
        ]),
      ),
      const SizedBox(height: AppSpacing.sm),
      AppButton(
        label: s.selectedEstimate == null
            ? 'Select a ride'
            : 'Continue with ${s.category!.label}',
        onPressed: s.selectedEstimate == null
            ? null
            : () => context.push(Routes.confirm),
      ),
    ]);
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard(
      {required this.estimate, required this.selected, required this.onTap});
  final FareEstimate estimate;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = estimate.category;
    return AppCard(
      key: Key('category_${c.name}'),
      selected: selected,
      onTap: onTap,
      child: Row(children: [
        const Icon(Icons.directions_car, size: 32, color: AppColors.primary),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${c.label} · ${c.seats} seats', style: AppTypography.title),
            Text('${estimate.pickupEtaMinutes} min away · '
                '${estimate.tripMinutes} min trip',
                style: AppTypography.caption),
          ]),
        ),
        Text('${estimate.currency} ${estimate.fare.toStringAsFixed(2)}',
            style: AppTypography.price),
      ]),
    );
  }
}
