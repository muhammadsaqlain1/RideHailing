import 'dart:math' as math;

import '../core/utils/geo.dart';
import '../features/booking/domain/place.dart';
import '../features/ride/domain/driver.dart';
import '../services/location_simulator.dart';

/// Static fixtures for the mock backend and the place picker.
abstract final class MockData {
  static const currentLocationPlace = Place(
    id: 'current',
    name: 'Current location',
    address: 'Business Bay (simulated GPS)',
    location: LocationSimulator.currentLocation,
  );

  static const places = <Place>[
    Place(
        id: 'p1',
        name: 'Burj Khalifa',
        address: 'Downtown Dubai',
        location: LatLng(25.1972, 55.2744)),
    Place(
        id: 'p2',
        name: 'Dubai Mall',
        address: 'Financial Centre Rd',
        location: LatLng(25.1985, 55.2796)),
    Place(
        id: 'p3',
        name: 'Dubai Marina Walk',
        address: 'Dubai Marina',
        location: LatLng(25.0805, 55.1403)),
    Place(
        id: 'p4',
        name: 'Mall of the Emirates',
        address: 'Al Barsha',
        location: LatLng(25.1181, 55.2003)),
    Place(
        id: 'p5',
        name: 'Dubai Airport T3',
        address: 'Garhoud',
        location: LatLng(25.2532, 55.3657)),
    Place(
        id: 'p6',
        name: 'Atlantis, The Palm',
        address: 'Palm Jumeirah',
        location: LatLng(25.1304, 55.1171)),
    Place(
        id: 'p7',
        name: 'Jumeirah Beach',
        address: 'Jumeirah 1',
        location: LatLng(25.2048, 55.2418)),
    Place(
        id: 'p8',
        name: 'City Walk',
        address: 'Al Wasl',
        location: LatLng(25.2077, 55.2630)),
  ];

  static const _names = [
    'Ahmed K.',
    'Sara M.',
    'Omar R.',
    'Lina H.',
    'Yusuf A.',
    'Maya S.',
  ];
  static const _vehicles = [
    'Toyota Camry',
    'Honda Accord',
    'Hyundai Sonata',
    'Kia Carnival',
    'Nissan Altima',
    'Toyota Innova',
  ];

  static Driver driver(int index) {
    final i = index % _names.length;
    return Driver(
      id: 'drv_${100 + i}',
      name: _names[i],
      rating: 4.5 + (i % 5) * 0.1,
      vehicleModel: _vehicles[i],
      plate: 'DXB ${1000 + i * 137}',
    );
  }

  /// Deterministic fake drivers scattered around [center].
  static List<(Driver, LatLng)> driversNear(LatLng center, {int count = 5}) {
    final rnd = math.Random((center.lat * 1000).round() ^ (center.lng * 1000).round());
    return [
      for (var i = 0; i < count; i++)
        (
          driver(i),
          LatLng(center.lat + (rnd.nextDouble() - 0.5) * 0.02,
              center.lng + (rnd.nextDouble() - 0.5) * 0.02),
        ),
    ];
  }
}
