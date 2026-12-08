import 'package:equatable/equatable.dart';

class Driver extends Equatable {
  const Driver({
    required this.id,
    required this.name,
    required this.rating,
    required this.vehicleModel,
    required this.plate,
  });
  final String id;
  final String name;
  final double rating;
  final String vehicleModel;
  final String plate;

  @override
  List<Object?> get props => [id, name, rating, vehicleModel, plate];
}
