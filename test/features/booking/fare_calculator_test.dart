import 'package:flutter_test/flutter_test.dart';
import 'package:ride_hailing_app/features/booking/domain/fare_calculator.dart';
import 'package:ride_hailing_app/features/booking/domain/ride_category.dart';

void main() {
  const calc = FareCalculator(averageSpeedKmh: 30);

  test('fare = base + perKm*km + perMin*min', () {
    // 10 km @30km/h = 20 min. Economy: 5 + 1.8*10 + 0.35*20 = 30
    final e = calc.estimate(
        category: RideCategory.economy, distanceKm: 10, pickupEtaMinutes: 3);
    expect(e.fare, 30.0);
    expect(e.tripMinutes, 20);
    expect(e.distanceKm, 10.0);
    expect(e.pickupEtaMinutes, 3);
  });

  test('applies the category minimum fare for very short trips', () {
    final e = calc.estimate(
        category: RideCategory.xl, distanceKm: 0.1, pickupEtaMinutes: 2);
    expect(e.fare, RideCategory.xl.minFare);
  });

  test('higher categories cost more for the same trip', () {
    double fare(RideCategory c) => calc
        .estimate(category: c, distanceKm: 8, pickupEtaMinutes: 2)
        .fare;
    expect(fare(RideCategory.economy), lessThan(fare(RideCategory.comfort)));
    expect(fare(RideCategory.comfort), lessThan(fare(RideCategory.xl)));
  });

  test('surge multiplies the fare', () {
    final base = calc.estimate(
        category: RideCategory.comfort, distanceKm: 10, pickupEtaMinutes: 2);
    final surged = calc.estimate(
        category: RideCategory.comfort,
        distanceKm: 10,
        pickupEtaMinutes: 2,
        surge: 1.5);
    expect(surged.fare, closeTo(base.fare * 1.5, 0.01));
  });

  test('rejects invalid input', () {
    expect(
        () => calc.estimate(
            category: RideCategory.economy,
            distanceKm: -1,
            pickupEtaMinutes: 1),
        throwsArgumentError);
    expect(
        () => calc.estimate(
            category: RideCategory.economy,
            distanceKm: 1,
            pickupEtaMinutes: 1,
            surge: 0.5),
        throwsArgumentError);
  });
}
