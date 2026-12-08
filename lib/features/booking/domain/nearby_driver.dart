import 'package:equatable/equatable.dart';

import '../../../core/utils/geo.dart';
import '../../ride/domain/driver.dart';

class NearbyDriver extends Equatable {
  const NearbyDriver(this.driver, this.location);
  final Driver driver;
  final LatLng location;
  @override
  List<Object?> get props => [driver, location];
}
