import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/network_providers.dart';
import '../data/ride_remote_data_source.dart';
import '../data/ride_repository_impl.dart';
import '../domain/ride_repository.dart';
import '../domain/usecases/ride_usecases.dart';

final rideRepositoryProvider = Provider<RideRepository>(
  (ref) => RideRepositoryImpl(RideRemoteDataSource(ref.watch(dioProvider))),
);

final getRideUseCaseProvider =
    Provider((ref) => GetRideUseCase(ref.watch(rideRepositoryProvider)));
final cancelRideUseCaseProvider =
    Provider((ref) => CancelRideUseCase(ref.watch(rideRepositoryProvider)));
