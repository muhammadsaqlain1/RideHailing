/// Ride categories and their pricing parameters. Pure Dart.
enum RideCategory {
  economy(
    label: 'Economy',
    description: 'Affordable everyday rides',
    seats: 4,
    baseFare: 5,
    perKm: 1.8,
    perMinute: 0.35,
    minFare: 10,
  ),
  comfort(
    label: 'Comfort',
    description: 'Newer cars, extra legroom',
    seats: 4,
    baseFare: 8,
    perKm: 2.6,
    perMinute: 0.5,
    minFare: 15,
  ),
  xl(
    label: 'XL',
    description: 'Groups up to 6',
    seats: 6,
    baseFare: 10,
    perKm: 3.4,
    perMinute: 0.65,
    minFare: 20,
  );

  const RideCategory({
    required this.label,
    required this.description,
    required this.seats,
    required this.baseFare,
    required this.perKm,
    required this.perMinute,
    required this.minFare,
  });

  final String label;
  final String description;
  final int seats;
  final double baseFare;
  final double perKm;
  final double perMinute;
  final double minFare;

  /// Wire value used in the API.
  String get wire => name;

  /// Throws [FormatException] for unknown values (mapped to ParsingFailure).
  static RideCategory fromWire(String value) {
    for (final c in values) {
      if (c.name == value) return c;
    }
    throw FormatException('Unknown ride category: $value');
  }
}
