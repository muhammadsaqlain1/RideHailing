import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/network_providers.dart';
import '../data/booking_remote_data_source.dart';
import '../data/booking_repository_impl.dart';
import '../domain/booking_repository.dart';
import '../domain/usecases/booking_usecases.dart';

/// Override [bookingRepositoryProvider] in tests to avoid any network use.
final bookingRepositoryProvider = Provider<BookingRepository>(
  (ref) => BookingRepositoryImpl(BookingRemoteDataSource(ref.watch(dioProvider))),
);

final estimateFareUseCaseProvider = Provider(
    (ref) => EstimateFareUseCase(ref.watch(bookingRepositoryProvider)));
final createRideUseCaseProvider =
    Provider((ref) => CreateRideUseCase(ref.watch(bookingRepositoryProvider)));
final nearbyDriversUseCaseProvider = Provider(
    (ref) => GetNearbyDriversUseCase(ref.watch(bookingRepositoryProvider)));
