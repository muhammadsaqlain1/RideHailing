// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingState {

 Place get pickup; Place? get destination; RideCategory? get category;/// null = not requested yet; otherwise loading / data / error.
 AsyncValue<List<FareEstimate>>? get estimates; SubmissionStatus get submission; Failure? get submitFailure;/// Generated once per booking attempt and re-used by every retry of it.
 String? get idempotencyKey; Ride? get createdRide;
/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingStateCopyWith<BookingState> get copyWith => _$BookingStateCopyWithImpl<BookingState>(this as BookingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingState&&(identical(other.pickup, _this.pickup) || other.pickup == _this.pickup)&&(identical(other.destination, _this.destination) || other.destination == _this.destination)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.estimates, _this.estimates) || other.estimates == _this.estimates)&&(identical(other.submission, _this.submission) || other.submission == _this.submission)&&(identical(other.submitFailure, _this.submitFailure) || other.submitFailure == _this.submitFailure)&&(identical(other.idempotencyKey, _this.idempotencyKey) || other.idempotencyKey == _this.idempotencyKey)&&(identical(other.createdRide, _this.createdRide) || other.createdRide == _this.createdRide));
}


@override
int get hashCode {
  final _this = this as BookingState;
  return Object.hash(runtimeType,_this.pickup,_this.destination,_this.category,_this.estimates,_this.submission,_this.submitFailure,_this.idempotencyKey,_this.createdRide);
}

@override
String toString() {
  final _this = this as BookingState;
  return 'BookingState(pickup: ${_this.pickup}, destination: ${_this.destination}, category: ${_this.category}, estimates: ${_this.estimates}, submission: ${_this.submission}, submitFailure: ${_this.submitFailure}, idempotencyKey: ${_this.idempotencyKey}, createdRide: ${_this.createdRide})';
}


}

/// @nodoc
abstract mixin class $BookingStateCopyWith<$Res>  {
  factory $BookingStateCopyWith(BookingState value, $Res Function(BookingState) _then) = _$BookingStateCopyWithImpl;
@useResult
$Res call({
 Place pickup, Place? destination, RideCategory? category, AsyncValue<List<FareEstimate>>? estimates, SubmissionStatus submission, Failure? submitFailure, String? idempotencyKey, Ride? createdRide
});




}
/// @nodoc
class _$BookingStateCopyWithImpl<$Res>
    implements $BookingStateCopyWith<$Res> {
  _$BookingStateCopyWithImpl(this._self, this._then);

  final BookingState _self;
  final $Res Function(BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickup = null,Object? destination = freezed,Object? category = freezed,Object? estimates = freezed,Object? submission = null,Object? submitFailure = freezed,Object? idempotencyKey = freezed,Object? createdRide = freezed,}) {
  return _then(BookingState(
pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as Place,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as Place?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as RideCategory?,estimates: freezed == estimates ? _self.estimates : estimates // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<FareEstimate>>?,submission: null == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as SubmissionStatus,submitFailure: freezed == submitFailure ? _self.submitFailure : submitFailure // ignore: cast_nullable_to_non_nullable
as Failure?,idempotencyKey: freezed == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String?,createdRide: freezed == createdRide ? _self.createdRide : createdRide // ignore: cast_nullable_to_non_nullable
as Ride?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingState].
extension BookingStatePatterns on BookingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingState value)  $default,){
final _that = this;
switch (_that) {
case _BookingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Place pickup,  Place? destination,  RideCategory? category,  AsyncValue<List<FareEstimate>>? estimates,  SubmissionStatus submission,  Failure? submitFailure,  String? idempotencyKey,  Ride? createdRide)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.pickup,_that.destination,_that.category,_that.estimates,_that.submission,_that.submitFailure,_that.idempotencyKey,_that.createdRide);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Place pickup,  Place? destination,  RideCategory? category,  AsyncValue<List<FareEstimate>>? estimates,  SubmissionStatus submission,  Failure? submitFailure,  String? idempotencyKey,  Ride? createdRide)  $default,) {final _that = this;
switch (_that) {
case _BookingState():
return $default(_that.pickup,_that.destination,_that.category,_that.estimates,_that.submission,_that.submitFailure,_that.idempotencyKey,_that.createdRide);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Place pickup,  Place? destination,  RideCategory? category,  AsyncValue<List<FareEstimate>>? estimates,  SubmissionStatus submission,  Failure? submitFailure,  String? idempotencyKey,  Ride? createdRide)?  $default,) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.pickup,_that.destination,_that.category,_that.estimates,_that.submission,_that.submitFailure,_that.idempotencyKey,_that.createdRide);case _:
  return null;

}
}

}

/// @nodoc


class _BookingState extends BookingState {
  const _BookingState({required this.pickup, this.destination, this.category, this.estimates, this.submission = SubmissionStatus.idle, this.submitFailure, this.idempotencyKey, this.createdRide}): super._();
  

@override final  Place pickup;
@override final  Place? destination;
@override final  RideCategory? category;
/// null = not requested yet; otherwise loading / data / error.
@override final  AsyncValue<List<FareEstimate>>? estimates;
@override@JsonKey() final  SubmissionStatus submission;
@override final  Failure? submitFailure;
/// Generated once per booking attempt and re-used by every retry of it.
@override final  String? idempotencyKey;
@override final  Ride? createdRide;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingStateCopyWith<_BookingState> get copyWith => __$BookingStateCopyWithImpl<_BookingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingState&&(identical(other.pickup, pickup) || other.pickup == pickup)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.category, category) || other.category == category)&&(identical(other.estimates, estimates) || other.estimates == estimates)&&(identical(other.submission, submission) || other.submission == submission)&&(identical(other.submitFailure, submitFailure) || other.submitFailure == submitFailure)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.createdRide, createdRide) || other.createdRide == createdRide));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pickup,destination,category,estimates,submission,submitFailure,idempotencyKey,createdRide);
}

@override
String toString() {
    return 'BookingState(pickup: $pickup, destination: $destination, category: $category, estimates: $estimates, submission: $submission, submitFailure: $submitFailure, idempotencyKey: $idempotencyKey, createdRide: $createdRide)';
}


}

/// @nodoc
abstract mixin class _$BookingStateCopyWith<$Res> implements $BookingStateCopyWith<$Res> {
  factory _$BookingStateCopyWith(_BookingState value, $Res Function(_BookingState) _then) = __$BookingStateCopyWithImpl;
@override @useResult
$Res call({
 Place pickup, Place? destination, RideCategory? category, AsyncValue<List<FareEstimate>>? estimates, SubmissionStatus submission, Failure? submitFailure, String? idempotencyKey, Ride? createdRide
});




}
/// @nodoc
class __$BookingStateCopyWithImpl<$Res>
    implements _$BookingStateCopyWith<$Res> {
  __$BookingStateCopyWithImpl(this._self, this._then);

  final _BookingState _self;
  final $Res Function(_BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickup = null,Object? destination = freezed,Object? category = freezed,Object? estimates = freezed,Object? submission = null,Object? submitFailure = freezed,Object? idempotencyKey = freezed,Object? createdRide = freezed,}) {
  return _then(_BookingState(
pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as Place,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as Place?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as RideCategory?,estimates: freezed == estimates ? _self.estimates : estimates // ignore: cast_nullable_to_non_nullable
as AsyncValue<List<FareEstimate>>?,submission: null == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as SubmissionStatus,submitFailure: freezed == submitFailure ? _self.submitFailure : submitFailure // ignore: cast_nullable_to_non_nullable
as Failure?,idempotencyKey: freezed == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String?,createdRide: freezed == createdRide ? _self.createdRide : createdRide // ignore: cast_nullable_to_non_nullable
as Ride?,
  ));
}


}

// dart format on
