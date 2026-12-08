import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/responsive_body.dart';
import '../../../../core/widgets/state_views.dart';
import '../../../../mock/mock_data.dart';
import '../../domain/place.dart';
import '../booking_providers.dart';

/// Pickup / destination selection (mock search over a fixed place list).
class LocationPickerScreen extends ConsumerStatefulWidget {
  const LocationPickerScreen({super.key, required this.isPickup});
  final bool isPickup;

  @override
  ConsumerState<LocationPickerScreen> createState() =>
      _LocationPickerScreenState();
}

class _LocationPickerScreenState extends ConsumerState<LocationPickerScreen> {
  String _query = '';

  void _select(Place place) {
    final notifier = ref.read(bookingProvider.notifier);
    if (widget.isPickup) {
      notifier.setPickup(place);
      context.pop();
    } else {
      notifier.setDestination(place);
      context.pushReplacement(Routes.categories);
    }
  }

  @override
  Widget build(BuildContext context) {
    final places = ref.watch(placeSearchProvider(_query));
    final candidates = [
      if (widget.isPickup &&
          'current location'.contains(_query.trim().toLowerCase()))
        MockData.currentLocationPlace,
      ...places,
    ];
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.isPickup ? 'Choose pickup' : 'Choose destination')),
      body: ResponsiveBody(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: TextField(
              key: const Key('place_search'),
              autofocus: true,
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search places',
              ),
            ),
          ),
          Expanded(
            child: candidates.isEmpty
                ? const EmptyView(
                    message: 'No places match your search.',
                    icon: Icons.search_off)
                : ListView.separated(
                    itemCount: candidates.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final p = candidates[i];
                      return ListTile(
                        leading: Icon(
                            p.id == 'current' ? Icons.my_location : Icons.place_outlined),
                        title: Text(p.name),
                        subtitle: Text(p.address),
                        onTap: () => _select(p),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }
}
