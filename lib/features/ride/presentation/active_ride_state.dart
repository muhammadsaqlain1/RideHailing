import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/errors/failures.dart';
import '../../../services/websocket_service.dart';
import '../domain/ride.dart';

part 'active_ride_state.freezed.dart';

@freezed
abstract class ActiveRideState with _$ActiveRideState {
  const factory ActiveRideState({
    Ride? ride,
    @Default(SocketStatus.disconnected) SocketStatus socket,

    /// No live driver location for a while (UI shows "location unavailable").
    @Default(false) bool locationStale,
    @Default(false) bool isCancelling,
    @Default(false) bool isRefreshing,

    /// Transient problem to show as a banner (cancel conflict, resync error).
    Failure? failure,
    DateTime? lastLocationAt,

    /// Moment [Ride.etaSeconds] was received; the UI counts down from here.
    DateTime? etaAnchor,
  }) = _ActiveRideState;
}
