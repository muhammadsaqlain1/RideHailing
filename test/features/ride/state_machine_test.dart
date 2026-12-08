import 'package:flutter_test/flutter_test.dart';
import 'package:ride_hailing_app/core/utils/geo.dart';
import 'package:ride_hailing_app/features/booking/domain/place.dart';
import 'package:ride_hailing_app/features/booking/domain/ride_category.dart';
import 'package:ride_hailing_app/features/ride/domain/driver.dart';
import 'package:ride_hailing_app/features/ride/domain/ride.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_event.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_reducer.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_state_machine.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_status.dart';

const _place = Place(
    id: 'p', name: 'P', address: 'A', location: LatLng(25.0, 55.0));
const _driver = Driver(
    id: 'd', name: 'D', rating: 4.8, vehicleModel: 'Car', plate: 'X 1');
final _ts = DateTime.utc(2026);

Ride ride(RideStatus s, {int seq = 0}) => Ride(
      id: 'r1',
      status: s,
      pickup: _place,
      destination: _place,
      category: RideCategory.economy,
      estimatedFare: 20,
      currency: 'AED',
      seq: seq,
      driver: s.tracksDriver ? _driver : null,
      driverLocation: s.tracksDriver ? const LatLng(25, 55) : null,
    );

RideStatusUpdate status(RideStatus s, int seq, {String id = 'r1'}) =>
    RideStatusUpdate(rideId: id, seq: seq, timestamp: _ts, status: s);

void main() {
  group('RideStateMachine', () {
    test('allows the happy path', () {
      const path = [
        RideStatus.requested,
        RideStatus.searching,
        RideStatus.driverAssigned,
        RideStatus.driverArriving,
        RideStatus.inProgress,
        RideStatus.completed,
      ];
      for (var i = 0; i < path.length - 1; i++) {
        expect(RideStateMachine.canTransition(path[i], path[i + 1]), isTrue,
            reason: '${path[i]} → ${path[i + 1]}');
      }
    });

    test('rejects skipping and going backwards', () {
      expect(RideStateMachine.canTransition(
          RideStatus.searching, RideStatus.inProgress), isFalse);
      expect(RideStateMachine.canTransition(
          RideStatus.inProgress, RideStatus.driverArriving), isFalse);
      expect(RideStateMachine.canTransition(
          RideStatus.requested, RideStatus.completed), isFalse);
    });

    test('terminal states allow nothing', () {
      for (final t in RideStatus.values.where((s) => s.isTerminal)) {
        for (final to in RideStatus.values) {
          expect(RideStateMachine.canTransition(t, to), isFalse,
              reason: '$t → $to');
        }
      }
    });

    test('cancel is blocked once completed', () {
      expect(RideStateMachine.canCancel(RideStatus.completed), isFalse);
      expect(RideStateMachine.canCancel(RideStatus.searching), isTrue);
      expect(RideStateMachine.canCancel(RideStatus.inProgress), isTrue);
    });

    test('driver can cancel only before the trip starts', () {
      expect(RideStateMachine.canTransition(
          RideStatus.driverArriving, RideStatus.driverCancelled), isTrue);
      expect(RideStateMachine.canTransition(
          RideStatus.inProgress, RideStatus.driverCancelled), isFalse);
    });
  });

  group('RideReducer', () {
    test('applies a valid transition and bumps seq', () {
      final r = RideReducer.apply(
          ride(RideStatus.requested), status(RideStatus.searching, 1));
      expect(r, isA<Applied>());
      final next = (r as Applied).ride;
      expect(next.status, RideStatus.searching);
      expect(next.seq, 1);
    });

    test('ignores duplicate / stale sequence numbers', () {
      final r = RideReducer.apply(ride(RideStatus.searching, seq: 5),
          status(RideStatus.driverAssigned, 5));
      expect(r, isA<Ignored>());
      expect(
          RideReducer.apply(ride(RideStatus.searching, seq: 5),
              status(RideStatus.driverAssigned, 2)),
          isA<Ignored>());
    });

    test('ignores an invalid (out-of-order) transition', () {
      final r = RideReducer.apply(ride(RideStatus.searching, seq: 1),
          status(RideStatus.inProgress, 2));
      expect(r, isA<Ignored>());
    });

    test('ignores events once the ride is terminal', () {
      final r = RideReducer.apply(ride(RideStatus.completed, seq: 9),
          status(RideStatus.cancelled, 10));
      expect(r, isA<Ignored>());
    });

    test('ignores events for a different ride', () {
      final r = RideReducer.apply(ride(RideStatus.requested),
          status(RideStatus.searching, 1, id: 'other'));
      expect(r, isA<Ignored>());
    });

    test('a sequence gap asks for a resync instead of guessing', () {
      final r = RideReducer.apply(ride(RideStatus.searching, seq: 2),
          status(RideStatus.driverAssigned, 5));
      expect(r, isA<NeedsResync>());
    });

    test('location updates only apply while tracking the driver', () {
      final upd = DriverLocationUpdate(
          rideId: 'r1',
          seq: 3,
          timestamp: _ts,
          location: const LatLng(25.1, 55.1),
          etaSeconds: 30);
      expect(RideReducer.apply(ride(RideStatus.searching, seq: 2), upd),
          isA<Ignored>());
      final ok = RideReducer.apply(ride(RideStatus.driverArriving, seq: 2), upd);
      expect((ok as Applied).ride.driverLocation, const LatLng(25.1, 55.1));
      expect(ok.ride.etaSeconds, 30);
    });

    test('ride_completed sets the final fare', () {
      final ev = RideCompleted(
          rideId: 'r1',
          seq: 4,
          timestamp: _ts,
          finalFare: 42.5,
          distanceKm: 8.2,
          durationMinutes: 17);
      final r = RideReducer.apply(ride(RideStatus.inProgress, seq: 3), ev);
      final done = (r as Applied).ride;
      expect(done.status, RideStatus.completed);
      expect(done.finalFare, 42.5);
    });

    test('driver_cancelled moves to driverCancelled with the reason', () {
      final ev = DriverCancelled(
          rideId: 'r1', seq: 4, timestamp: _ts, reason: 'Emergency');
      final r = RideReducer.apply(ride(RideStatus.driverArriving, seq: 3), ev);
      expect((r as Applied).ride.status, RideStatus.driverCancelled);
      expect(r.ride.cancelReason, 'Emergency');
    });
  });
}
