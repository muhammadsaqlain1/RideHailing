import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/geo.dart';
import 'canvas_map_view.dart';

/// Everything a map needs to draw. Keeps screens independent of the map SDK.
class MapMarkers {
  const MapMarkers({
    this.pickup,
    this.destination,
    this.driver,
    this.driverTarget,
    this.nearbyDrivers = const [],
    this.showRoute = true,
  });
  final LatLng? pickup;
  final LatLng? destination;
  final LatLng? driver;

  /// Where the driver is currently heading (pickup or destination); draws a
  /// highlighted leg from the driver to it.
  final LatLng? driverTarget;
  final List<LatLng> nearbyDrivers;
  final bool showRoute;
}

/// Swap point for a real map. Implement this with `google_maps_flutter` and
/// override [mapViewFactoryProvider]; no screen code changes.
abstract interface class MapViewFactory {
  Widget build(BuildContext context, MapMarkers markers);
}

class CanvasMapViewFactory implements MapViewFactory {
  const CanvasMapViewFactory();
  @override
  Widget build(BuildContext context, MapMarkers markers) =>
      CanvasMapView(markers: markers);
}

final mapViewFactoryProvider =
    Provider<MapViewFactory>((_) => const CanvasMapViewFactory());

/// Drop-in map widget used by every screen.
class RideMap extends ConsumerWidget {
  const RideMap({super.key, required this.markers});
  final MapMarkers markers;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(mapViewFactoryProvider).build(context, markers);
}
