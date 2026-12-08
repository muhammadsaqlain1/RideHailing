// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DriverDto {

 String get id; String get name; double get rating; String get vehicleModel; String get plate; LatLngDto? get location;
/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DriverDtoCopyWith<DriverDto> get copyWith => _$DriverDtoCopyWithImpl<DriverDto>(this as DriverDto, _$identity);

  /// Serializes this DriverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DriverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DriverDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.vehicleModel, _this.vehicleModel) || other.vehicleModel == _this.vehicleModel)&&(identical(other.plate, _this.plate) || other.plate == _this.plate)&&(identical(other.location, _this.location) || other.location == _this.location));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DriverDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.rating,_this.vehicleModel,_this.plate,_this.location);
}

@override
String toString() {
  final _this = this as DriverDto;
  return 'DriverDto(id: ${_this.id}, name: ${_this.name}, rating: ${_this.rating}, vehicleModel: ${_this.vehicleModel}, plate: ${_this.plate}, location: ${_this.location})';
}


}

/// @nodoc
abstract mixin class $DriverDtoCopyWith<$Res>  {
  factory $DriverDtoCopyWith(DriverDto value, $Res Function(DriverDto) _then) = _$DriverDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, double rating, String vehicleModel, String plate, LatLngDto? location
});


$LatLngDtoCopyWith<$Res>? get location;

}
/// @nodoc
class _$DriverDtoCopyWithImpl<$Res>
    implements $DriverDtoCopyWith<$Res> {
  _$DriverDtoCopyWithImpl(this._self, this._then);

  final DriverDto _self;
  final $Res Function(DriverDto) _then;

/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? rating = null,Object? vehicleModel = null,Object? plate = null,Object? location = freezed,}) {
  return _then(DriverDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,vehicleModel: null == vehicleModel ? _self.vehicleModel : vehicleModel // ignore: cast_nullable_to_non_nullable
as String,plate: null == plate ? _self.plate : plate // ignore: cast_nullable_to_non_nullable
as String,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as LatLngDto?,
  ));
}
/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatLngDtoCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $LatLngDtoCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [DriverDto].
extension DriverDtoPatterns on DriverDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DriverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DriverDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DriverDto value)  $default,){
final _that = this;
switch (_that) {
case _DriverDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DriverDto value)?  $default,){
final _that = this;
switch (_that) {
case _DriverDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double rating,  String vehicleModel,  String plate,  LatLngDto? location)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DriverDto() when $default != null:
return $default(_that.id,_that.name,_that.rating,_that.vehicleModel,_that.plate,_that.location);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double rating,  String vehicleModel,  String plate,  LatLngDto? location)  $default,) {final _that = this;
switch (_that) {
case _DriverDto():
return $default(_that.id,_that.name,_that.rating,_that.vehicleModel,_that.plate,_that.location);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double rating,  String vehicleModel,  String plate,  LatLngDto? location)?  $default,) {final _that = this;
switch (_that) {
case _DriverDto() when $default != null:
return $default(_that.id,_that.name,_that.rating,_that.vehicleModel,_that.plate,_that.location);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DriverDto implements DriverDto {
  const _DriverDto({required this.id, required this.name, required this.rating, required this.vehicleModel, required this.plate, this.location});
  factory _DriverDto.fromJson(Map<String, dynamic> json) => _$DriverDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  double rating;
@override final  String vehicleModel;
@override final  String plate;
@override final  LatLngDto? location;

/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DriverDtoCopyWith<_DriverDto> get copyWith => __$DriverDtoCopyWithImpl<_DriverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DriverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DriverDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.vehicleModel, vehicleModel) || other.vehicleModel == vehicleModel)&&(identical(other.plate, plate) || other.plate == plate)&&(identical(other.location, location) || other.location == location));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,rating,vehicleModel,plate,location);
}

@override
String toString() {
    return 'DriverDto(id: $id, name: $name, rating: $rating, vehicleModel: $vehicleModel, plate: $plate, location: $location)';
}


}

/// @nodoc
abstract mixin class _$DriverDtoCopyWith<$Res> implements $DriverDtoCopyWith<$Res> {
  factory _$DriverDtoCopyWith(_DriverDto value, $Res Function(_DriverDto) _then) = __$DriverDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double rating, String vehicleModel, String plate, LatLngDto? location
});


@override $LatLngDtoCopyWith<$Res>? get location;

}
/// @nodoc
class __$DriverDtoCopyWithImpl<$Res>
    implements _$DriverDtoCopyWith<$Res> {
  __$DriverDtoCopyWithImpl(this._self, this._then);

  final _DriverDto _self;
  final $Res Function(_DriverDto) _then;

/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? rating = null,Object? vehicleModel = null,Object? plate = null,Object? location = freezed,}) {
  return _then(_DriverDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,vehicleModel: null == vehicleModel ? _self.vehicleModel : vehicleModel // ignore: cast_nullable_to_non_nullable
as String,plate: null == plate ? _self.plate : plate // ignore: cast_nullable_to_non_nullable
as String,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as LatLngDto?,
  ));
}

/// Create a copy of DriverDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatLngDtoCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $LatLngDtoCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$RideDto {

 String get id; String get status; PlaceDto get pickup; PlaceDto get destination; String get category; double get estimatedFare; String get currency; DriverDto? get driver; LatLngDto? get driverLocation; int? get etaSeconds; int get seq; double? get finalFare; double? get distanceKm; int? get durationMinutes; String? get cancelReason;
/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RideDtoCopyWith<RideDto> get copyWith => _$RideDtoCopyWithImpl<RideDto>(this as RideDto, _$identity);

  /// Serializes this RideDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RideDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RideDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.pickup, _this.pickup) || other.pickup == _this.pickup)&&(identical(other.destination, _this.destination) || other.destination == _this.destination)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.estimatedFare, _this.estimatedFare) || other.estimatedFare == _this.estimatedFare)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.driver, _this.driver) || other.driver == _this.driver)&&(identical(other.driverLocation, _this.driverLocation) || other.driverLocation == _this.driverLocation)&&(identical(other.etaSeconds, _this.etaSeconds) || other.etaSeconds == _this.etaSeconds)&&(identical(other.seq, _this.seq) || other.seq == _this.seq)&&(identical(other.finalFare, _this.finalFare) || other.finalFare == _this.finalFare)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.cancelReason, _this.cancelReason) || other.cancelReason == _this.cancelReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RideDto;
  return Object.hash(runtimeType,_this.id,_this.status,_this.pickup,_this.destination,_this.category,_this.estimatedFare,_this.currency,_this.driver,_this.driverLocation,_this.etaSeconds,_this.seq,_this.finalFare,_this.distanceKm,_this.durationMinutes,_this.cancelReason);
}

@override
String toString() {
  final _this = this as RideDto;
  return 'RideDto(id: ${_this.id}, status: ${_this.status}, pickup: ${_this.pickup}, destination: ${_this.destination}, category: ${_this.category}, estimatedFare: ${_this.estimatedFare}, currency: ${_this.currency}, driver: ${_this.driver}, driverLocation: ${_this.driverLocation}, etaSeconds: ${_this.etaSeconds}, seq: ${_this.seq}, finalFare: ${_this.finalFare}, distanceKm: ${_this.distanceKm}, durationMinutes: ${_this.durationMinutes}, cancelReason: ${_this.cancelReason})';
}


}

/// @nodoc
abstract mixin class $RideDtoCopyWith<$Res>  {
  factory $RideDtoCopyWith(RideDto value, $Res Function(RideDto) _then) = _$RideDtoCopyWithImpl;
@useResult
$Res call({
 String id, String status, PlaceDto pickup, PlaceDto destination, String category, double estimatedFare, String currency, DriverDto? driver, LatLngDto? driverLocation, int? etaSeconds, int seq, double? finalFare, double? distanceKm, int? durationMinutes, String? cancelReason
});


$PlaceDtoCopyWith<$Res> get pickup;$PlaceDtoCopyWith<$Res> get destination;$DriverDtoCopyWith<$Res>? get driver;$LatLngDtoCopyWith<$Res>? get driverLocation;

}
/// @nodoc
class _$RideDtoCopyWithImpl<$Res>
    implements $RideDtoCopyWith<$Res> {
  _$RideDtoCopyWithImpl(this._self, this._then);

  final RideDto _self;
  final $Res Function(RideDto) _then;

/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? pickup = null,Object? destination = null,Object? category = null,Object? estimatedFare = null,Object? currency = null,Object? driver = freezed,Object? driverLocation = freezed,Object? etaSeconds = freezed,Object? seq = null,Object? finalFare = freezed,Object? distanceKm = freezed,Object? durationMinutes = freezed,Object? cancelReason = freezed,}) {
  return _then(RideDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as PlaceDto,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as PlaceDto,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,estimatedFare: null == estimatedFare ? _self.estimatedFare : estimatedFare // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,driver: freezed == driver ? _self.driver : driver // ignore: cast_nullable_to_non_nullable
as DriverDto?,driverLocation: freezed == driverLocation ? _self.driverLocation : driverLocation // ignore: cast_nullable_to_non_nullable
as LatLngDto?,etaSeconds: freezed == etaSeconds ? _self.etaSeconds : etaSeconds // ignore: cast_nullable_to_non_nullable
as int?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,finalFare: freezed == finalFare ? _self.finalFare : finalFare // ignore: cast_nullable_to_non_nullable
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get pickup {
  
  return $PlaceDtoCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get destination {
  
  return $PlaceDtoCopyWith<$Res>(_self.destination, (value) {
    return _then(_self.copyWith(destination: value));
  });
}/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DriverDtoCopyWith<$Res>? get driver {
    if (_self.driver == null) {
    return null;
  }

  return $DriverDtoCopyWith<$Res>(_self.driver!, (value) {
    return _then(_self.copyWith(driver: value));
  });
}/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatLngDtoCopyWith<$Res>? get driverLocation {
    if (_self.driverLocation == null) {
    return null;
  }

  return $LatLngDtoCopyWith<$Res>(_self.driverLocation!, (value) {
    return _then(_self.copyWith(driverLocation: value));
  });
}
}


/// Adds pattern-matching-related methods to [RideDto].
extension RideDtoPatterns on RideDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RideDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RideDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RideDto value)  $default,){
final _that = this;
switch (_that) {
case _RideDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RideDto value)?  $default,){
final _that = this;
switch (_that) {
case _RideDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String status,  PlaceDto pickup,  PlaceDto destination,  String category,  double estimatedFare,  String currency,  DriverDto? driver,  LatLngDto? driverLocation,  int? etaSeconds,  int seq,  double? finalFare,  double? distanceKm,  int? durationMinutes,  String? cancelReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RideDto() when $default != null:
return $default(_that.id,_that.status,_that.pickup,_that.destination,_that.category,_that.estimatedFare,_that.currency,_that.driver,_that.driverLocation,_that.etaSeconds,_that.seq,_that.finalFare,_that.distanceKm,_that.durationMinutes,_that.cancelReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String status,  PlaceDto pickup,  PlaceDto destination,  String category,  double estimatedFare,  String currency,  DriverDto? driver,  LatLngDto? driverLocation,  int? etaSeconds,  int seq,  double? finalFare,  double? distanceKm,  int? durationMinutes,  String? cancelReason)  $default,) {final _that = this;
switch (_that) {
case _RideDto():
return $default(_that.id,_that.status,_that.pickup,_that.destination,_that.category,_that.estimatedFare,_that.currency,_that.driver,_that.driverLocation,_that.etaSeconds,_that.seq,_that.finalFare,_that.distanceKm,_that.durationMinutes,_that.cancelReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String status,  PlaceDto pickup,  PlaceDto destination,  String category,  double estimatedFare,  String currency,  DriverDto? driver,  LatLngDto? driverLocation,  int? etaSeconds,  int seq,  double? finalFare,  double? distanceKm,  int? durationMinutes,  String? cancelReason)?  $default,) {final _that = this;
switch (_that) {
case _RideDto() when $default != null:
return $default(_that.id,_that.status,_that.pickup,_that.destination,_that.category,_that.estimatedFare,_that.currency,_that.driver,_that.driverLocation,_that.etaSeconds,_that.seq,_that.finalFare,_that.distanceKm,_that.durationMinutes,_that.cancelReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RideDto implements RideDto {
  const _RideDto({required this.id, required this.status, required this.pickup, required this.destination, required this.category, required this.estimatedFare, required this.currency, this.driver, this.driverLocation, this.etaSeconds, this.seq = 0, this.finalFare, this.distanceKm, this.durationMinutes, this.cancelReason});
  factory _RideDto.fromJson(Map<String, dynamic> json) => _$RideDtoFromJson(json);

@override final  String id;
@override final  String status;
@override final  PlaceDto pickup;
@override final  PlaceDto destination;
@override final  String category;
@override final  double estimatedFare;
@override final  String currency;
@override final  DriverDto? driver;
@override final  LatLngDto? driverLocation;
@override final  int? etaSeconds;
@override@JsonKey() final  int seq;
@override final  double? finalFare;
@override final  double? distanceKm;
@override final  int? durationMinutes;
@override final  String? cancelReason;

/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RideDtoCopyWith<_RideDto> get copyWith => __$RideDtoCopyWithImpl<_RideDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RideDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RideDto&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.pickup, pickup) || other.pickup == pickup)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.category, category) || other.category == category)&&(identical(other.estimatedFare, estimatedFare) || other.estimatedFare == estimatedFare)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.driver, driver) || other.driver == driver)&&(identical(other.driverLocation, driverLocation) || other.driverLocation == driverLocation)&&(identical(other.etaSeconds, etaSeconds) || other.etaSeconds == etaSeconds)&&(identical(other.seq, seq) || other.seq == seq)&&(identical(other.finalFare, finalFare) || other.finalFare == finalFare)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,pickup,destination,category,estimatedFare,currency,driver,driverLocation,etaSeconds,seq,finalFare,distanceKm,durationMinutes,cancelReason);
}

@override
String toString() {
    return 'RideDto(id: $id, status: $status, pickup: $pickup, destination: $destination, category: $category, estimatedFare: $estimatedFare, currency: $currency, driver: $driver, driverLocation: $driverLocation, etaSeconds: $etaSeconds, seq: $seq, finalFare: $finalFare, distanceKm: $distanceKm, durationMinutes: $durationMinutes, cancelReason: $cancelReason)';
}


}

/// @nodoc
abstract mixin class _$RideDtoCopyWith<$Res> implements $RideDtoCopyWith<$Res> {
  factory _$RideDtoCopyWith(_RideDto value, $Res Function(_RideDto) _then) = __$RideDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String status, PlaceDto pickup, PlaceDto destination, String category, double estimatedFare, String currency, DriverDto? driver, LatLngDto? driverLocation, int? etaSeconds, int seq, double? finalFare, double? distanceKm, int? durationMinutes, String? cancelReason
});


@override $PlaceDtoCopyWith<$Res> get pickup;@override $PlaceDtoCopyWith<$Res> get destination;@override $DriverDtoCopyWith<$Res>? get driver;@override $LatLngDtoCopyWith<$Res>? get driverLocation;

}
/// @nodoc
class __$RideDtoCopyWithImpl<$Res>
    implements _$RideDtoCopyWith<$Res> {
  __$RideDtoCopyWithImpl(this._self, this._then);

  final _RideDto _self;
  final $Res Function(_RideDto) _then;

/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? pickup = null,Object? destination = null,Object? category = null,Object? estimatedFare = null,Object? currency = null,Object? driver = freezed,Object? driverLocation = freezed,Object? etaSeconds = freezed,Object? seq = null,Object? finalFare = freezed,Object? distanceKm = freezed,Object? durationMinutes = freezed,Object? cancelReason = freezed,}) {
  return _then(_RideDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as PlaceDto,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as PlaceDto,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,estimatedFare: null == estimatedFare ? _self.estimatedFare : estimatedFare // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,driver: freezed == driver ? _self.driver : driver // ignore: cast_nullable_to_non_nullable
as DriverDto?,driverLocation: freezed == driverLocation ? _self.driverLocation : driverLocation // ignore: cast_nullable_to_non_nullable
as LatLngDto?,etaSeconds: freezed == etaSeconds ? _self.etaSeconds : etaSeconds // ignore: cast_nullable_to_non_nullable
as int?,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,finalFare: freezed == finalFare ? _self.finalFare : finalFare // ignore: cast_nullable_to_non_nullable
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get pickup {
  
  return $PlaceDtoCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get destination {
  
  return $PlaceDtoCopyWith<$Res>(_self.destination, (value) {
    return _then(_self.copyWith(destination: value));
  });
}/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DriverDtoCopyWith<$Res>? get driver {
    if (_self.driver == null) {
    return null;
  }

  return $DriverDtoCopyWith<$Res>(_self.driver!, (value) {
    return _then(_self.copyWith(driver: value));
  });
}/// Create a copy of RideDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatLngDtoCopyWith<$Res>? get driverLocation {
    if (_self.driverLocation == null) {
    return null;
  }

  return $LatLngDtoCopyWith<$Res>(_self.driverLocation!, (value) {
    return _then(_self.copyWith(driverLocation: value));
  });
}
}


/// @nodoc
mixin _$NearbyDriversResponseDto {

 List<DriverDto> get drivers;
/// Create a copy of NearbyDriversResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NearbyDriversResponseDtoCopyWith<NearbyDriversResponseDto> get copyWith => _$NearbyDriversResponseDtoCopyWithImpl<NearbyDriversResponseDto>(this as NearbyDriversResponseDto, _$identity);

  /// Serializes this NearbyDriversResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NearbyDriversResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NearbyDriversResponseDto&&const DeepCollectionEquality().equals(other.drivers, _this.drivers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NearbyDriversResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.drivers));
}

@override
String toString() {
  final _this = this as NearbyDriversResponseDto;
  return 'NearbyDriversResponseDto(drivers: ${_this.drivers})';
}


}

/// @nodoc
abstract mixin class $NearbyDriversResponseDtoCopyWith<$Res>  {
  factory $NearbyDriversResponseDtoCopyWith(NearbyDriversResponseDto value, $Res Function(NearbyDriversResponseDto) _then) = _$NearbyDriversResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<DriverDto> drivers
});




}
/// @nodoc
class _$NearbyDriversResponseDtoCopyWithImpl<$Res>
    implements $NearbyDriversResponseDtoCopyWith<$Res> {
  _$NearbyDriversResponseDtoCopyWithImpl(this._self, this._then);

  final NearbyDriversResponseDto _self;
  final $Res Function(NearbyDriversResponseDto) _then;

/// Create a copy of NearbyDriversResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? drivers = null,}) {
  return _then(NearbyDriversResponseDto(
drivers: null == drivers ? _self.drivers : drivers // ignore: cast_nullable_to_non_nullable
as List<DriverDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [NearbyDriversResponseDto].
extension NearbyDriversResponseDtoPatterns on NearbyDriversResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NearbyDriversResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NearbyDriversResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NearbyDriversResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _NearbyDriversResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NearbyDriversResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _NearbyDriversResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DriverDto> drivers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NearbyDriversResponseDto() when $default != null:
return $default(_that.drivers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DriverDto> drivers)  $default,) {final _that = this;
switch (_that) {
case _NearbyDriversResponseDto():
return $default(_that.drivers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DriverDto> drivers)?  $default,) {final _that = this;
switch (_that) {
case _NearbyDriversResponseDto() when $default != null:
return $default(_that.drivers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NearbyDriversResponseDto implements NearbyDriversResponseDto {
  const _NearbyDriversResponseDto({required  List<DriverDto> drivers}): _drivers = drivers;
  factory _NearbyDriversResponseDto.fromJson(Map<String, dynamic> json) => _$NearbyDriversResponseDtoFromJson(json);

 final  List<DriverDto> _drivers;
@override List<DriverDto> get drivers {
  if (_drivers is EqualUnmodifiableListView) return _drivers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_drivers);
}


/// Create a copy of NearbyDriversResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NearbyDriversResponseDtoCopyWith<_NearbyDriversResponseDto> get copyWith => __$NearbyDriversResponseDtoCopyWithImpl<_NearbyDriversResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NearbyDriversResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NearbyDriversResponseDto&&const DeepCollectionEquality().equals(other.drivers, _drivers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_drivers));
}

@override
String toString() {
    return 'NearbyDriversResponseDto(drivers: $drivers)';
}


}

/// @nodoc
abstract mixin class _$NearbyDriversResponseDtoCopyWith<$Res> implements $NearbyDriversResponseDtoCopyWith<$Res> {
  factory _$NearbyDriversResponseDtoCopyWith(_NearbyDriversResponseDto value, $Res Function(_NearbyDriversResponseDto) _then) = __$NearbyDriversResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<DriverDto> drivers
});




}
/// @nodoc
class __$NearbyDriversResponseDtoCopyWithImpl<$Res>
    implements _$NearbyDriversResponseDtoCopyWith<$Res> {
  __$NearbyDriversResponseDtoCopyWithImpl(this._self, this._then);

  final _NearbyDriversResponseDto _self;
  final $Res Function(_NearbyDriversResponseDto) _then;

/// Create a copy of NearbyDriversResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? drivers = null,}) {
  return _then(_NearbyDriversResponseDto(
drivers: null == drivers ? _self._drivers : drivers // ignore: cast_nullable_to_non_nullable
as List<DriverDto>,
  ));
}


}

// dart format on
