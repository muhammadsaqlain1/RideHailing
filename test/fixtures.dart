import 'package:ride_hailing_app/core/utils/geo.dart';
import 'package:ride_hailing_app/features/booking/domain/fare_estimate.dart';
import 'package:ride_hailing_app/features/booking/domain/place.dart';
import 'package:ride_hailing_app/features/booking/domain/ride_category.dart';
import 'package:ride_hailing_app/features/ride/domain/driver.dart';
import 'package:ride_hailing_app/features/ride/domain/ride.dart';
import 'package:ride_hailing_app/features/ride/domain/ride_status.dart';

const kPickup = Place(
    id: 'current',
    name: 'Current location',
    address: 'Here',
    location: LatLng(25.18, 55.26));
const kDestination = Place(
    id: 'p1',
    name: 'Burj Khalifa',
    address: 'Downtown',
    location: LatLng(25.19, 55.27));

const kDriver = Driver(
    id: 'd1', name: 'Ahmed K.', rating: 4.8, vehicleModel: 'Camry', plate: 'DXB 1');

const kEstimates = [
  FareEstimate(
      category: RideCategory.economy,
      fare: 25,
      currency: 'AED',
      pickupEtaMinutes: 2,
      tripMinutes: 12,
      distanceKm: 6.1),
  FareEstimate(
      category: RideCategory.comfort,
      fare: 38,
      currency: 'AED',
      pickupEtaMinutes: 4,
      tripMinutes: 12,
      distanceKm: 6.1),
  FareEstimate(
      category: RideCategory.xl,
      fare: 52,
      currency: 'AED',
      pickupEtaMinutes: 6,
      tripMinutes: 12,
      distanceKm: 6.1),
];

Ride makeRide(
  RideStatus status, {
  String id = 'ride_1',
  int seq = 0,
  LatLng? driverLocation,
  int? etaSeconds,
}) =>
    Ride(
      id: id,
      status: status,
      pickup: kPickup,
      destination: kDestination,
      category: RideCategory.economy,
      estimatedFare: 25,
      currency: 'AED',
      seq: seq,
      driver: status.tracksDriver ? kDriver : null,
      driverLocation: driverLocation ??
          (status.tracksDriver ? const LatLng(25.185, 55.265) : null),
      etaSeconds: etaSeconds,
      finalFare: status == RideStatus.completed ? 25 : null,
      distanceKm: status == RideStatus.completed ? 6.1 : null,
      durationMinutes: status == RideStatus.completed ? 12 : null,
    );
