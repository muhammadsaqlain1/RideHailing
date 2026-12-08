// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_ride_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActiveRideState {

 Ride? get ride; SocketStatus get socket;/// No live driver location for a while (UI shows "location unavailable").
 bool get locationStale; bool get isCancelling; bool get isRefreshing;/// Transient problem to show as a banner (cancel conflict, resync error).
 Failure? get failure; DateTime? get lastLocationAt;/// Moment [Ride.etaSeconds] was received; the UI counts down from here.
 DateTime? get etaAnchor;
/// Create a copy of ActiveRideState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveRideStateCopyWith<ActiveRideState> get copyWith => _$ActiveRideStateCopyWithImpl<ActiveRideState>(this as ActiveRideState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveRideState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveRideState&&(identical(other.ride, _this.ride) || other.ride == _this.ride)&&(identical(other.socket, _this.socket) || other.socket == _this.socket)&&(identical(other.locationStale, _this.locationStale) || other.locationStale == _this.locationStale)&&(identical(other.isCancelling, _this.isCancelling) || other.isCancelling == _this.isCancelling)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.lastLocationAt, _this.lastLocationAt) || other.lastLocationAt == _this.lastLocationAt)&&(identical(other.etaAnchor, _this.etaAnchor) || other.etaAnchor == _this.etaAnchor));
}


@override
int get hashCode {
  final _this = this as ActiveRideState;
  return Object.hash(runtimeType,_this.ride,_this.socket,_this.locationStale,_this.isCancelling,_this.isRefreshing,_this.failure,_this.lastLocationAt,_this.etaAnchor);
}

@override
String toString() {
  final _this = this as ActiveRideState;
  return 'ActiveRideState(ride: ${_this.ride}, socket: ${_this.socket}, locationStale: ${_this.locationStale}, isCancelling: ${_this.isCancelling}, isRefreshing: ${_this.isRefreshing}, failure: ${_this.failure}, lastLocationAt: ${_this.lastLocationAt}, etaAnchor: ${_this.etaAnchor})';
}


}

/// @nodoc
abstract mixin class $ActiveRideStateCopyWith<$Res>  {
  factory $ActiveRideStateCopyWith(ActiveRideState value, $Res Function(ActiveRideState) _then) = _$ActiveRideStateCopyWithImpl;
@useResult
$Res call({
 Ride? ride, SocketStatus socket, bool locationStale, bool isCancelling, bool isRefreshing, Failure? failure, DateTime? lastLocationAt, DateTime? etaAnchor
});




}
/// @nodoc
class _$ActiveRideStateCopyWithImpl<$Res>
    implements $ActiveRideStateCopyWith<$Res> {
  _$ActiveRideStateCopyWithImpl(this._self, this._then);

  final ActiveRideState _self;
  final $Res Function(ActiveRideState) _then;

/// Create a copy of ActiveRideState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ride = freezed,Object? socket = null,Object? locationStale = null,Object? isCancelling = null,Object? isRefreshing = null,Object? failure = freezed,Object? lastLocationAt = freezed,Object? etaAnchor = freezed,}) {
  return _then(ActiveRideState(
ride: freezed == ride ? _self.ride : ride // ignore: cast_nullable_to_non_nullable
as Ride?,socket: null == socket ? _self.socket : socket // ignore: cast_nullable_to_non_nullable
as SocketStatus,locationStale: null == locationStale ? _self.locationStale : locationStale // ignore: cast_nullable_to_non_nullable
as bool,isCancelling: null == isCancelling ? _self.isCancelling : isCancelling // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,lastLocationAt: freezed == lastLocationAt ? _self.lastLocationAt : lastLocationAt // ignore: cast_nullable_to_non_nullable
as DateTime?,etaAnchor: freezed == etaAnchor ? _self.etaAnchor : etaAnchor // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveRideState].
extension ActiveRideStatePatterns on ActiveRideState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveRideState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveRideState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveRideState value)  $default,){
final _that = this;
switch (_that) {
case _ActiveRideState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveRideState value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveRideState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Ride? ride,  SocketStatus socket,  bool locationStale,  bool isCancelling,  bool isRefreshing,  Failure? failure,  DateTime? lastLocationAt,  DateTime? etaAnchor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveRideState() when $default != null:
return $default(_that.ride,_that.socket,_that.locationStale,_that.isCancelling,_that.isRefreshing,_that.failure,_that.lastLocationAt,_that.etaAnchor);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Ride? ride,  SocketStatus socket,  bool locationStale,  bool isCancelling,  bool isRefreshing,  Failure? failure,  DateTime? lastLocationAt,  DateTime? etaAnchor)  $default,) {final _that = this;
switch (_that) {
case _ActiveRideState():
return $default(_that.ride,_that.socket,_that.locationStale,_that.isCancelling,_that.isRefreshing,_that.failure,_that.lastLocationAt,_that.etaAnchor);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Ride? ride,  SocketStatus socket,  bool locationStale,  bool isCancelling,  bool isRefreshing,  Failure? failure,  DateTime? lastLocationAt,  DateTime? etaAnchor)?  $default,) {final _that = this;
switch (_that) {
case _ActiveRideState() when $default != null:
return $default(_that.ride,_that.socket,_that.locationStale,_that.isCancelling,_that.isRefreshing,_that.failure,_that.lastLocationAt,_that.etaAnchor);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveRideState implements ActiveRideState {
  const _ActiveRideState({this.ride, this.socket = SocketStatus.disconnected, this.locationStale = false, this.isCancelling = false, this.isRefreshing = false, this.failure, this.lastLocationAt, this.etaAnchor});
  

@override final  Ride? ride;
@override@JsonKey() final  SocketStatus socket;
/// No live driver location for a while (UI shows "location unavailable").
@override@JsonKey() final  bool locationStale;
@override@JsonKey() final  bool isCancelling;
@override@JsonKey() final  bool isRefreshing;
/// Transient problem to show as a banner (cancel conflict, resync error).
@override final  Failure? failure;
@override final  DateTime? lastLocationAt;
/// Moment [Ride.etaSeconds] was received; the UI counts down from here.
@override final  DateTime? etaAnchor;

/// Create a copy of ActiveRideState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveRideStateCopyWith<_ActiveRideState> get copyWith => __$ActiveRideStateCopyWithImpl<_ActiveRideState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveRideState&&(identical(other.ride, ride) || other.ride == ride)&&(identical(other.socket, socket) || other.socket == socket)&&(identical(other.locationStale, locationStale) || other.locationStale == locationStale)&&(identical(other.isCancelling, isCancelling) || other.isCancelling == isCancelling)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.lastLocationAt, lastLocationAt) || other.lastLocationAt == lastLocationAt)&&(identical(other.etaAnchor, etaAnchor) || other.etaAnchor == etaAnchor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ride,socket,locationStale,isCancelling,isRefreshing,failure,lastLocationAt,etaAnchor);
}

@override
String toString() {
    return 'ActiveRideState(ride: $ride, socket: $socket, locationStale: $locationStale, isCancelling: $isCancelling, isRefreshing: $isRefreshing, failure: $failure, lastLocationAt: $lastLocationAt, etaAnchor: $etaAnchor)';
}


}

/// @nodoc
abstract mixin class _$ActiveRideStateCopyWith<$Res> implements $ActiveRideStateCopyWith<$Res> {
  factory _$ActiveRideStateCopyWith(_ActiveRideState value, $Res Function(_ActiveRideState) _then) = __$ActiveRideStateCopyWithImpl;
@override @useResult
$Res call({
 Ride? ride, SocketStatus socket, bool locationStale, bool isCancelling, bool isRefreshing, Failure? failure, DateTime? lastLocationAt, DateTime? etaAnchor
});




}
/// @nodoc
class __$ActiveRideStateCopyWithImpl<$Res>
    implements _$ActiveRideStateCopyWith<$Res> {
  __$ActiveRideStateCopyWithImpl(this._self, this._then);

  final _ActiveRideState _self;
  final $Res Function(_ActiveRideState) _then;

/// Create a copy of ActiveRideState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ride = freezed,Object? socket = null,Object? locationStale = null,Object? isCancelling = null,Object? isRefreshing = null,Object? failure = freezed,Object? lastLocationAt = freezed,Object? etaAnchor = freezed,}) {
  return _then(_ActiveRideState(
ride: freezed == ride ? _self.ride : ride // ignore: cast_nullable_to_non_nullable
as Ride?,socket: null == socket ? _self.socket : socket // ignore: cast_nullable_to_non_nullable
as SocketStatus,locationStale: null == locationStale ? _self.locationStale : locationStale // ignore: cast_nullable_to_non_nullable
as bool,isCancelling: null == isCancelling ? _self.isCancelling : isCancelling // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,lastLocationAt: freezed == lastLocationAt ? _self.lastLocationAt : lastLocationAt // ignore: cast_nullable_to_non_nullable
as DateTime?,etaAnchor: freezed == etaAnchor ? _self.etaAnchor : etaAnchor // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
