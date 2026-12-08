import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../core/utils/geo.dart';
import '../features/booking/domain/fare_calculator.dart';
import '../features/booking/domain/ride_category.dart';
import '../features/ride/domain/ride_status.dart';
import '../services/location_simulator.dart';
import 'mock_controls.dart';
import 'mock_data.dart';
import 'mock_web_socket_channel.dart';

class MockResponse {
  const MockResponse(this.status, this.body, {this.headers = const {}});
  final int status;

  /// Either a JSON-encodable object or a raw String (for bad-JSON demos).
  final Object? body;
  final Map<String, String> headers;
}

class _MockRide {
  _MockRide({
    required this.id,
    required this.pickup,
    required this.destination,
    required this.category,
    required this.fare,
    required this.distanceKm,
    required this.tripMinutes,
    required this.driverCancels,
  });
  final String id;
  final Map<String, dynamic> pickup;
  final Map<String, dynamic> destination;
  final RideCategory category;
  final double fare;
  final double distanceKm;
  final int tripMinutes;
  final bool driverCancels;

  RideStatus status = RideStatus.requested;
  int seq = 0;
  Map<String, dynamic>? driver;
  LatLng? driverLocation;
  int? etaSeconds;
  double? finalFare;
  String? cancelReason;

  LatLng get pickupLatLng => _ll(pickup);
  LatLng get destinationLatLng => _ll(destination);
  static LatLng _ll(Map<String, dynamic> p) =>
      LatLng((p['lat'] as num).toDouble(), (p['lng'] as num).toDouble());

  final events = StreamController<String>.broadcast();
}

/// In-memory fake backend: REST handlers + a ride lifecycle simulator that
/// emits WebSocket events. Shared by the Dio adapter and the mock WS channel.
class MockRideEngine {
  MockRideEngine({
    MockControls? controls,
    this.stepDelay = const Duration(milliseconds: 1500),
    this.calculator = const FareCalculator(),
  }) : controls = controls ?? MockControls();

  final MockControls controls;

  /// One simulation "tick". All lifecycle waits are multiples of it.
  final Duration stepDelay;
  final FareCalculator calculator;

  final Map<String, _MockRide> _rides = {};

  /// Number of rides the "server" has created (lets tests prove no duplicates).
  int get rideCount => _rides.length;
  final Map<String, String> _idempotency = {};
  final Set<MockWebSocketChannel> _sockets = {};
  int _counter = 0;
  bool _disposed = false;

  void dispose() {
    _disposed = true;
    for (final r in _rides.values) {
      r.events.close();
    }
  }

  // ---------------------------------------------------------------- REST

  Future<MockResponse> handle(RequestOptions o) async {
    await Future<void>.delayed(controls.latency);

    if (controls.offline) {
      throw DioException.connectionError(
          requestOptions: o, reason: 'Simulated offline');
    }
    if (controls.consumeTimeout()) {
      throw DioException.receiveTimeout(
          timeout: const Duration(seconds: 10), requestOptions: o);
    }
    if (controls.consume500()) {
      return const MockResponse(500, {
        'error': {'code': 'internal_error', 'message': 'Simulated failure'}
      });
    }
    final auth = o.headers['Authorization']?.toString() ?? '';
    if (!auth.startsWith('Bearer ') || auth.length < 8) {
      return _error(401, 'unauthorized', 'Missing or invalid token');
    }

    final response = _route(o);
    if (controls.consumeBadJson()) {
      // Truncated JSON: valid status, unparseable body.
      return const MockResponse(200, '{"ride": {"id": ');
    }
    if (response.dropped) {
      throw DioException.receiveTimeout(
          timeout: const Duration(seconds: 10), requestOptions: o);
    }
    return response.response;
  }

  ({MockResponse response, bool dropped}) _route(RequestOptions o) {
    final path = o.uri.path;
    final method = o.method.toUpperCase();
    MockResponse ok(MockResponse r) => r;

    if (method == 'POST' && path == '/api/rides/estimate') {
      return (response: ok(_estimate(o)), dropped: false);
    }
    if (method == 'POST' && path == '/api/rides') {
      final r = _create(o);
      final drop = r.status == 201 && controls.dropNextCreateResponse;
      if (drop) controls.dropNextCreateResponse = false;
      return (response: r, dropped: drop);
    }
    if (method == 'GET' && path == '/api/drivers/nearby') {
      return (response: _nearby(o), dropped: false);
    }
    final m = RegExp(r'^/api/rides/([^/]+)(/cancel)?$').firstMatch(path);
    if (m != null) {
      final ride = _rides[m.group(1)];
      if (ride == null) {
        return (
          response: _error(404, 'ride_not_found', 'Ride not found'),
          dropped: false
        );
      }
      if (method == 'GET' && m.group(2) == null) {
        return (response: MockResponse(200, _rideJson(ride)), dropped: false);
      }
      if (method == 'POST' && m.group(2) != null) {
        return (response: _cancel(ride), dropped: false);
      }
    }
    return (
      response: _error(404, 'not_found', 'No such endpoint: $method $path'),
      dropped: false
    );
  }

  MockResponse _estimate(RequestOptions o) {
    final body = _body(o);
    if (body == null) return _error(422, 'validation_error', 'Invalid body');
    final from = _latLng(body['pickup']);
    final to = _latLng(body['destination']);
    if (from == null || to == null) {
      return _error(422, 'validation_error', 'pickup/destination required');
    }
    final km = Geo.distanceKm(from, to) * 1.25; // road factor
    final estimates = [
      for (final c in RideCategory.values)
        _estimateJson(calculator.estimate(
          category: c,
          distanceKm: km,
          pickupEtaMinutes: 2 + c.index * 2,
        ))
    ];
    return MockResponse(200, {'estimates': estimates});
  }

  Map<String, dynamic> _estimateJson(dynamic e) => {
        'category': e.category.wire,
        'fare': e.fare,
        'currency': e.currency,
        'eta_minutes': e.pickupEtaMinutes,
        'trip_minutes': e.tripMinutes,
        'distance_km': e.distanceKm,
      };

  MockResponse _create(RequestOptions o) {
    final key = o.headers['Idempotency-Key']?.toString();
    if (key == null || key.isEmpty) {
      return _error(400, 'missing_idempotency_key',
          'Idempotency-Key header is required');
    }
    // Replay: same key → same ride, never a second ride.
    final existing = _idempotency[key];
    if (existing != null) {
      return MockResponse(200, _rideJson(_rides[existing]!),
          headers: {'Idempotency-Replayed': 'true'});
    }
    final body = _body(o);
    final pickup = body?['pickup'];
    final dest = body?['destination'];
    final catName = body?['category'];
    if (pickup is! Map || dest is! Map || catName is! String) {
      return _error(422, 'validation_error', 'Invalid ride request');
    }
    final RideCategory category;
    try {
      category = RideCategory.fromWire(catName);
    } on FormatException {
      return _error(422, 'validation_error', 'Unknown category');
    }
    final pm = pickup.cast<String, dynamic>();
    final dm = dest.cast<String, dynamic>();
    final km = Geo.distanceKm(_latLng(pm)!, _latLng(dm)!) * 1.25;
    final est = calculator.estimate(
        category: category, distanceKm: km, pickupEtaMinutes: 3);

    final ride = _MockRide(
      id: 'ride_${++_counter}',
      pickup: pm,
      destination: dm,
      category: category,
      fare: est.fare,
      distanceKm: est.distanceKm,
      tripMinutes: est.tripMinutes,
      driverCancels: controls.driverCancelsNext,
    );
    controls.driverCancelsNext = false;
    _rides[ride.id] = ride;
    _idempotency[key] = ride.id;
    unawaited(_simulate(ride));
    return MockResponse(201, _rideJson(ride));
  }

  MockResponse _cancel(_MockRide ride) {
    if (ride.status.isTerminal) {
      return _error(409, 'ride_not_cancellable',
          'Ride is already ${ride.status.wire.replaceAll('_', ' ')}');
    }
    _transition(ride, RideStatus.cancelled, 'ride_status_update');
    return MockResponse(200, _rideJson(ride));
  }

  MockResponse _nearby(RequestOptions o) {
    final lat = double.tryParse('${o.queryParameters['lat']}');
    final lng = double.tryParse('${o.queryParameters['lng']}');
    if (lat == null || lng == null) {
      return _error(422, 'validation_error', 'lat and lng are required');
    }
    final drivers = MockData.driversNear(LatLng(lat, lng));
    return MockResponse(200, {
      'drivers': [
        for (final (d, loc) in drivers)
          {
            'id': d.id,
            'name': d.name,
            'rating': d.rating,
            'vehicle_model': d.vehicleModel,
            'plate': d.plate,
            'location': {'lat': loc.lat, 'lng': loc.lng},
          }
      ]
    });
  }

  // ------------------------------------------------------------- helpers

  MockResponse _error(int status, String code, String message) =>
      MockResponse(status, {
        'error': {'code': code, 'message': message}
      });

  Map<String, dynamic>? _body(RequestOptions o) {
    final d = o.data;
    if (d is Map) return d.cast<String, dynamic>();
    if (d is String) {
      try {
        return (jsonDecode(d) as Map).cast<String, dynamic>();
      } catch (_) {}
    }
    return null;
  }

  LatLng? _latLng(Object? p) {
    if (p is! Map) return null;
    final lat = p['lat'];
    final lng = p['lng'];
    if (lat is! num || lng is! num) return null;
    return LatLng(lat.toDouble(), lng.toDouble());
  }

  Map<String, dynamic> _rideJson(_MockRide r) => {
        'id': r.id,
        'status': r.status.wire,
        'pickup': r.pickup,
        'destination': r.destination,
        'category': r.category.wire,
        'estimated_fare': r.fare,
        'currency': calculator.currency,
        'seq': r.seq,
        if (r.driver != null) 'driver': r.driver,
        if (r.driverLocation != null)
          'driver_location': {
            'lat': r.driverLocation!.lat,
            'lng': r.driverLocation!.lng
          },
        if (r.etaSeconds != null) 'eta_seconds': r.etaSeconds,
        if (r.finalFare != null) 'final_fare': r.finalFare,
        if (r.status == RideStatus.completed) ...{
          'distance_km': r.distanceKm,
          'duration_minutes': r.tripMinutes,
        },
        if (r.cancelReason != null) 'cancel_reason': r.cancelReason,
      };

  // ------------------------------------------------------- WebSocket side

  /// Raw JSON frames for [rideId]; unknown id yields null.
  Stream<String>? eventsFor(String rideId) => _rides[rideId]?.events.stream;

  void registerSocket(MockWebSocketChannel c) => _sockets.add(c);
  void unregisterSocket(MockWebSocketChannel c) => _sockets.remove(c);

  /// Server drops every open socket (demo: "drop WebSocket").
  void dropConnections() {
    for (final s in _sockets.toList()) {
      s.closeFromServer();
    }
    _sockets.clear();
  }

  void _emit(_MockRide r, String type, Map<String, dynamic> data) {
    r.seq++;
    if (_disposed || r.events.isClosed) return;
    r.events.add(jsonEncode({
      'type': type,
      'ride_id': r.id,
      'seq': r.seq,
      'ts': DateTime.now().toUtc().toIso8601String(),
      'data': data,
    }));
  }

  void _transition(_MockRide r, RideStatus to, String type,
      {Map<String, dynamic>? data}) {
    r.status = to;
    _emit(r, type, data ?? {'status': to.wire});
  }

  // ----------------------------------------------------------- simulator

  Future<bool> _wait(_MockRide r, double steps) async {
    await Future<void>.delayed(stepDelay * steps);
    return !_disposed && !r.status.isTerminal;
  }

  Future<void> _simulate(_MockRide r) async {
    if (!await _wait(r, 1)) return;
    _transition(r, RideStatus.searching, 'ride_status_update');

    if (!await _wait(r, 2)) return;
    final driverIndex = _counter;
    final driver = MockData.driver(driverIndex);
    r.driver = {
      'id': driver.id,
      'name': driver.name,
      'rating': driver.rating,
      'vehicle_model': driver.vehicleModel,
      'plate': driver.plate,
    };
    final start = LatLng(r.pickupLatLng.lat + 0.012, r.pickupLatLng.lng + 0.012);
    const arriveSteps = 10;
    r.driverLocation = start;
    r.etaSeconds = _etaSeconds(arriveSteps);
    r.status = RideStatus.driverAssigned;
    _emit(r, 'driver_assigned', {
      'driver': r.driver,
      'lat': start.lat,
      'lng': start.lng,
      'eta_seconds': r.etaSeconds,
    });

    if (r.driverCancels) {
      if (!await _wait(r, 2.5)) return;
      r.cancelReason = 'The driver had an emergency and had to cancel.';
      _transition(r, RideStatus.driverCancelled, 'driver_cancelled',
          data: {'reason': r.cancelReason});
      return;
    }

    if (!await _wait(r, 2.5)) return;
    _transition(r, RideStatus.driverArriving, 'ride_status_update');
    if (!await _drive(r, start, r.pickupLatLng, arriveSteps)) return;

    if (!await _wait(r, 1.5)) return;
    _transition(r, RideStatus.inProgress, 'ride_status_update');
    if (!await _drive(r, r.pickupLatLng, r.destinationLatLng, 14)) return;

    r.finalFare = r.fare;
    r.status = RideStatus.completed;
    _emit(r, 'ride_completed', {
      'final_fare': r.fare,
      'distance_km': r.distanceKm,
      'duration_minutes': r.tripMinutes,
    });
  }

  int _etaSeconds(int stepsLeft) =>
      (stepsLeft * stepDelay.inMilliseconds / 1000).ceil();

  Future<bool> _drive(_MockRide r, LatLng from, LatLng to, int steps) async {
    final points = const LocationSimulator().path(from, to, steps);
    for (var i = 0; i < points.length; i++) {
      if (!await _wait(r, 1)) return false;
      r.driverLocation = points[i];
      r.etaSeconds = _etaSeconds(points.length - 1 - i);
      if (controls.suppressLocation) continue; // position only visible via REST
      _emit(r, 'driver_location_update', {
        'lat': points[i].lat,
        'lng': points[i].lng,
        'eta_seconds': r.etaSeconds,
      });
    }
    return true;
  }
}
