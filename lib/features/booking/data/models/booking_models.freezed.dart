// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LatLngDto {

 double get lat; double get lng;
/// Create a copy of LatLngDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LatLngDtoCopyWith<LatLngDto> get copyWith => _$LatLngDtoCopyWithImpl<LatLngDto>(this as LatLngDto, _$identity);

  /// Serializes this LatLngDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LatLngDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LatLngDto&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LatLngDto;
  return Object.hash(runtimeType,_this.lat,_this.lng);
}

@override
String toString() {
  final _this = this as LatLngDto;
  return 'LatLngDto(lat: ${_this.lat}, lng: ${_this.lng})';
}


}

/// @nodoc
abstract mixin class $LatLngDtoCopyWith<$Res>  {
  factory $LatLngDtoCopyWith(LatLngDto value, $Res Function(LatLngDto) _then) = _$LatLngDtoCopyWithImpl;
@useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class _$LatLngDtoCopyWithImpl<$Res>
    implements $LatLngDtoCopyWith<$Res> {
  _$LatLngDtoCopyWithImpl(this._self, this._then);

  final LatLngDto _self;
  final $Res Function(LatLngDto) _then;

/// Create a copy of LatLngDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(LatLngDto(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LatLngDto].
extension LatLngDtoPatterns on LatLngDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LatLngDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LatLngDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LatLngDto value)  $default,){
final _that = this;
switch (_that) {
case _LatLngDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LatLngDto value)?  $default,){
final _that = this;
switch (_that) {
case _LatLngDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double lat,  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LatLngDto() when $default != null:
return $default(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double lat,  double lng)  $default,) {final _that = this;
switch (_that) {
case _LatLngDto():
return $default(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double lat,  double lng)?  $default,) {final _that = this;
switch (_that) {
case _LatLngDto() when $default != null:
return $default(_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LatLngDto implements LatLngDto {
  const _LatLngDto({required this.lat, required this.lng});
  factory _LatLngDto.fromJson(Map<String, dynamic> json) => _$LatLngDtoFromJson(json);

@override final  double lat;
@override final  double lng;

/// Create a copy of LatLngDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LatLngDtoCopyWith<_LatLngDto> get copyWith => __$LatLngDtoCopyWithImpl<_LatLngDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LatLngDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LatLngDto&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lat,lng);
}

@override
String toString() {
    return 'LatLngDto(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$LatLngDtoCopyWith<$Res> implements $LatLngDtoCopyWith<$Res> {
  factory _$LatLngDtoCopyWith(_LatLngDto value, $Res Function(_LatLngDto) _then) = __$LatLngDtoCopyWithImpl;
@override @useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class __$LatLngDtoCopyWithImpl<$Res>
    implements _$LatLngDtoCopyWith<$Res> {
  __$LatLngDtoCopyWithImpl(this._self, this._then);

  final _LatLngDto _self;
  final $Res Function(_LatLngDto) _then;

/// Create a copy of LatLngDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(_LatLngDto(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$PlaceDto {

 String get id; String get name; String get address; double get lat; double get lng;
/// Create a copy of PlaceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<PlaceDto> get copyWith => _$PlaceDtoCopyWithImpl<PlaceDto>(this as PlaceDto, _$identity);

  /// Serializes this PlaceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlaceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlaceDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.address,_this.lat,_this.lng);
}

@override
String toString() {
  final _this = this as PlaceDto;
  return 'PlaceDto(id: ${_this.id}, name: ${_this.name}, address: ${_this.address}, lat: ${_this.lat}, lng: ${_this.lng})';
}


}

/// @nodoc
abstract mixin class $PlaceDtoCopyWith<$Res>  {
  factory $PlaceDtoCopyWith(PlaceDto value, $Res Function(PlaceDto) _then) = _$PlaceDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String address, double lat, double lng
});




}
/// @nodoc
class _$PlaceDtoCopyWithImpl<$Res>
    implements $PlaceDtoCopyWith<$Res> {
  _$PlaceDtoCopyWithImpl(this._self, this._then);

  final PlaceDto _self;
  final $Res Function(PlaceDto) _then;

/// Create a copy of PlaceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? address = null,Object? lat = null,Object? lng = null,}) {
  return _then(PlaceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceDto].
extension PlaceDtoPatterns on PlaceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceDto value)  $default,){
final _that = this;
switch (_that) {
case _PlaceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceDto value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String address,  double lat,  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceDto() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String address,  double lat,  double lng)  $default,) {final _that = this;
switch (_that) {
case _PlaceDto():
return $default(_that.id,_that.name,_that.address,_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String address,  double lat,  double lng)?  $default,) {final _that = this;
switch (_that) {
case _PlaceDto() when $default != null:
return $default(_that.id,_that.name,_that.address,_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaceDto implements PlaceDto {
  const _PlaceDto({required this.id, required this.name, required this.address, required this.lat, required this.lng});
  factory _PlaceDto.fromJson(Map<String, dynamic> json) => _$PlaceDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String address;
@override final  double lat;
@override final  double lng;

/// Create a copy of PlaceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceDtoCopyWith<_PlaceDto> get copyWith => __$PlaceDtoCopyWithImpl<_PlaceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.address, address) || other.address == address)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,address,lat,lng);
}

@override
String toString() {
    return 'PlaceDto(id: $id, name: $name, address: $address, lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$PlaceDtoCopyWith<$Res> implements $PlaceDtoCopyWith<$Res> {
  factory _$PlaceDtoCopyWith(_PlaceDto value, $Res Function(_PlaceDto) _then) = __$PlaceDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String address, double lat, double lng
});




}
/// @nodoc
class __$PlaceDtoCopyWithImpl<$Res>
    implements _$PlaceDtoCopyWith<$Res> {
  __$PlaceDtoCopyWithImpl(this._self, this._then);

  final _PlaceDto _self;
  final $Res Function(_PlaceDto) _then;

/// Create a copy of PlaceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? address = null,Object? lat = null,Object? lng = null,}) {
  return _then(_PlaceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$EstimateRequestDto {

 PlaceDto get pickup; PlaceDto get destination;
/// Create a copy of EstimateRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EstimateRequestDtoCopyWith<EstimateRequestDto> get copyWith => _$EstimateRequestDtoCopyWithImpl<EstimateRequestDto>(this as EstimateRequestDto, _$identity);

  /// Serializes this EstimateRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EstimateRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EstimateRequestDto&&(identical(other.pickup, _this.pickup) || other.pickup == _this.pickup)&&(identical(other.destination, _this.destination) || other.destination == _this.destination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EstimateRequestDto;
  return Object.hash(runtimeType,_this.pickup,_this.destination);
}

@override
String toString() {
  final _this = this as EstimateRequestDto;
  return 'EstimateRequestDto(pickup: ${_this.pickup}, destination: ${_this.destination})';
}


}

/// @nodoc
abstract mixin class $EstimateRequestDtoCopyWith<$Res>  {
  factory $EstimateRequestDtoCopyWith(EstimateRequestDto value, $Res Function(EstimateRequestDto) _then) = _$EstimateRequestDtoCopyWithImpl;
@useResult
$Res call({
 PlaceDto pickup, PlaceDto destination
});


$PlaceDtoCopyWith<$Res> get pickup;$PlaceDtoCopyWith<$Res> get destination;

}
/// @nodoc
class _$EstimateRequestDtoCopyWithImpl<$Res>
    implements $EstimateRequestDtoCopyWith<$Res> {
  _$EstimateRequestDtoCopyWithImpl(this._self, this._then);

  final EstimateRequestDto _self;
  final $Res Function(EstimateRequestDto) _then;

/// Create a copy of EstimateRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickup = null,Object? destination = null,}) {
  return _then(EstimateRequestDto(
pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as PlaceDto,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as PlaceDto,
  ));
}
/// Create a copy of EstimateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get pickup {
  
  return $PlaceDtoCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}/// Create a copy of EstimateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get destination {
  
  return $PlaceDtoCopyWith<$Res>(_self.destination, (value) {
    return _then(_self.copyWith(destination: value));
  });
}
}


/// Adds pattern-matching-related methods to [EstimateRequestDto].
extension EstimateRequestDtoPatterns on EstimateRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EstimateRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EstimateRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EstimateRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _EstimateRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EstimateRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _EstimateRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlaceDto pickup,  PlaceDto destination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EstimateRequestDto() when $default != null:
return $default(_that.pickup,_that.destination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlaceDto pickup,  PlaceDto destination)  $default,) {final _that = this;
switch (_that) {
case _EstimateRequestDto():
return $default(_that.pickup,_that.destination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlaceDto pickup,  PlaceDto destination)?  $default,) {final _that = this;
switch (_that) {
case _EstimateRequestDto() when $default != null:
return $default(_that.pickup,_that.destination);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EstimateRequestDto implements EstimateRequestDto {
  const _EstimateRequestDto({required this.pickup, required this.destination});
  factory _EstimateRequestDto.fromJson(Map<String, dynamic> json) => _$EstimateRequestDtoFromJson(json);

@override final  PlaceDto pickup;
@override final  PlaceDto destination;

/// Create a copy of EstimateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EstimateRequestDtoCopyWith<_EstimateRequestDto> get copyWith => __$EstimateRequestDtoCopyWithImpl<_EstimateRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EstimateRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EstimateRequestDto&&(identical(other.pickup, pickup) || other.pickup == pickup)&&(identical(other.destination, destination) || other.destination == destination));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pickup,destination);
}

@override
String toString() {
    return 'EstimateRequestDto(pickup: $pickup, destination: $destination)';
}


}

/// @nodoc
abstract mixin class _$EstimateRequestDtoCopyWith<$Res> implements $EstimateRequestDtoCopyWith<$Res> {
  factory _$EstimateRequestDtoCopyWith(_EstimateRequestDto value, $Res Function(_EstimateRequestDto) _then) = __$EstimateRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 PlaceDto pickup, PlaceDto destination
});


@override $PlaceDtoCopyWith<$Res> get pickup;@override $PlaceDtoCopyWith<$Res> get destination;

}
/// @nodoc
class __$EstimateRequestDtoCopyWithImpl<$Res>
    implements _$EstimateRequestDtoCopyWith<$Res> {
  __$EstimateRequestDtoCopyWithImpl(this._self, this._then);

  final _EstimateRequestDto _self;
  final $Res Function(_EstimateRequestDto) _then;

/// Create a copy of EstimateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickup = null,Object? destination = null,}) {
  return _then(_EstimateRequestDto(
pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as PlaceDto,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as PlaceDto,
  ));
}

/// Create a copy of EstimateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get pickup {
  
  return $PlaceDtoCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}/// Create a copy of EstimateRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get destination {
  
  return $PlaceDtoCopyWith<$Res>(_self.destination, (value) {
    return _then(_self.copyWith(destination: value));
  });
}
}


/// @nodoc
mixin _$FareEstimateDto {

 String get category; double get fare; String get currency; int get etaMinutes; int get tripMinutes; double get distanceKm;
/// Create a copy of FareEstimateDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FareEstimateDtoCopyWith<FareEstimateDto> get copyWith => _$FareEstimateDtoCopyWithImpl<FareEstimateDto>(this as FareEstimateDto, _$identity);

  /// Serializes this FareEstimateDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FareEstimateDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FareEstimateDto&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.fare, _this.fare) || other.fare == _this.fare)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.etaMinutes, _this.etaMinutes) || other.etaMinutes == _this.etaMinutes)&&(identical(other.tripMinutes, _this.tripMinutes) || other.tripMinutes == _this.tripMinutes)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FareEstimateDto;
  return Object.hash(runtimeType,_this.category,_this.fare,_this.currency,_this.etaMinutes,_this.tripMinutes,_this.distanceKm);
}

@override
String toString() {
  final _this = this as FareEstimateDto;
  return 'FareEstimateDto(category: ${_this.category}, fare: ${_this.fare}, currency: ${_this.currency}, etaMinutes: ${_this.etaMinutes}, tripMinutes: ${_this.tripMinutes}, distanceKm: ${_this.distanceKm})';
}


}

/// @nodoc
abstract mixin class $FareEstimateDtoCopyWith<$Res>  {
  factory $FareEstimateDtoCopyWith(FareEstimateDto value, $Res Function(FareEstimateDto) _then) = _$FareEstimateDtoCopyWithImpl;
@useResult
$Res call({
 String category, double fare, String currency, int etaMinutes, int tripMinutes, double distanceKm
});




}
/// @nodoc
class _$FareEstimateDtoCopyWithImpl<$Res>
    implements $FareEstimateDtoCopyWith<$Res> {
  _$FareEstimateDtoCopyWithImpl(this._self, this._then);

  final FareEstimateDto _self;
  final $Res Function(FareEstimateDto) _then;

/// Create a copy of FareEstimateDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? fare = null,Object? currency = null,Object? etaMinutes = null,Object? tripMinutes = null,Object? distanceKm = null,}) {
  return _then(FareEstimateDto(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,fare: null == fare ? _self.fare : fare // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,etaMinutes: null == etaMinutes ? _self.etaMinutes : etaMinutes // ignore: cast_nullable_to_non_nullable
as int,tripMinutes: null == tripMinutes ? _self.tripMinutes : tripMinutes // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [FareEstimateDto].
extension FareEstimateDtoPatterns on FareEstimateDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FareEstimateDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FareEstimateDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FareEstimateDto value)  $default,){
final _that = this;
switch (_that) {
case _FareEstimateDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FareEstimateDto value)?  $default,){
final _that = this;
switch (_that) {
case _FareEstimateDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  double fare,  String currency,  int etaMinutes,  int tripMinutes,  double distanceKm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FareEstimateDto() when $default != null:
return $default(_that.category,_that.fare,_that.currency,_that.etaMinutes,_that.tripMinutes,_that.distanceKm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  double fare,  String currency,  int etaMinutes,  int tripMinutes,  double distanceKm)  $default,) {final _that = this;
switch (_that) {
case _FareEstimateDto():
return $default(_that.category,_that.fare,_that.currency,_that.etaMinutes,_that.tripMinutes,_that.distanceKm);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  double fare,  String currency,  int etaMinutes,  int tripMinutes,  double distanceKm)?  $default,) {final _that = this;
switch (_that) {
case _FareEstimateDto() when $default != null:
return $default(_that.category,_that.fare,_that.currency,_that.etaMinutes,_that.tripMinutes,_that.distanceKm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FareEstimateDto implements FareEstimateDto {
  const _FareEstimateDto({required this.category, required this.fare, required this.currency, required this.etaMinutes, required this.tripMinutes, required this.distanceKm});
  factory _FareEstimateDto.fromJson(Map<String, dynamic> json) => _$FareEstimateDtoFromJson(json);

@override final  String category;
@override final  double fare;
@override final  String currency;
@override final  int etaMinutes;
@override final  int tripMinutes;
@override final  double distanceKm;

/// Create a copy of FareEstimateDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FareEstimateDtoCopyWith<_FareEstimateDto> get copyWith => __$FareEstimateDtoCopyWithImpl<_FareEstimateDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FareEstimateDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FareEstimateDto&&(identical(other.category, category) || other.category == category)&&(identical(other.fare, fare) || other.fare == fare)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.etaMinutes, etaMinutes) || other.etaMinutes == etaMinutes)&&(identical(other.tripMinutes, tripMinutes) || other.tripMinutes == tripMinutes)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,category,fare,currency,etaMinutes,tripMinutes,distanceKm);
}

@override
String toString() {
    return 'FareEstimateDto(category: $category, fare: $fare, currency: $currency, etaMinutes: $etaMinutes, tripMinutes: $tripMinutes, distanceKm: $distanceKm)';
}


}

/// @nodoc
abstract mixin class _$FareEstimateDtoCopyWith<$Res> implements $FareEstimateDtoCopyWith<$Res> {
  factory _$FareEstimateDtoCopyWith(_FareEstimateDto value, $Res Function(_FareEstimateDto) _then) = __$FareEstimateDtoCopyWithImpl;
@override @useResult
$Res call({
 String category, double fare, String currency, int etaMinutes, int tripMinutes, double distanceKm
});




}
/// @nodoc
class __$FareEstimateDtoCopyWithImpl<$Res>
    implements _$FareEstimateDtoCopyWith<$Res> {
  __$FareEstimateDtoCopyWithImpl(this._self, this._then);

  final _FareEstimateDto _self;
  final $Res Function(_FareEstimateDto) _then;

/// Create a copy of FareEstimateDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? fare = null,Object? currency = null,Object? etaMinutes = null,Object? tripMinutes = null,Object? distanceKm = null,}) {
  return _then(_FareEstimateDto(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,fare: null == fare ? _self.fare : fare // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,etaMinutes: null == etaMinutes ? _self.etaMinutes : etaMinutes // ignore: cast_nullable_to_non_nullable
as int,tripMinutes: null == tripMinutes ? _self.tripMinutes : tripMinutes // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$EstimateResponseDto {

 List<FareEstimateDto> get estimates;
/// Create a copy of EstimateResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EstimateResponseDtoCopyWith<EstimateResponseDto> get copyWith => _$EstimateResponseDtoCopyWithImpl<EstimateResponseDto>(this as EstimateResponseDto, _$identity);

  /// Serializes this EstimateResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EstimateResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EstimateResponseDto&&const DeepCollectionEquality().equals(other.estimates, _this.estimates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EstimateResponseDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.estimates));
}

@override
String toString() {
  final _this = this as EstimateResponseDto;
  return 'EstimateResponseDto(estimates: ${_this.estimates})';
}


}

/// @nodoc
abstract mixin class $EstimateResponseDtoCopyWith<$Res>  {
  factory $EstimateResponseDtoCopyWith(EstimateResponseDto value, $Res Function(EstimateResponseDto) _then) = _$EstimateResponseDtoCopyWithImpl;
@useResult
$Res call({
 List<FareEstimateDto> estimates
});




}
/// @nodoc
class _$EstimateResponseDtoCopyWithImpl<$Res>
    implements $EstimateResponseDtoCopyWith<$Res> {
  _$EstimateResponseDtoCopyWithImpl(this._self, this._then);

  final EstimateResponseDto _self;
  final $Res Function(EstimateResponseDto) _then;

/// Create a copy of EstimateResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? estimates = null,}) {
  return _then(EstimateResponseDto(
estimates: null == estimates ? _self.estimates : estimates // ignore: cast_nullable_to_non_nullable
as List<FareEstimateDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [EstimateResponseDto].
extension EstimateResponseDtoPatterns on EstimateResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EstimateResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EstimateResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EstimateResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _EstimateResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EstimateResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _EstimateResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FareEstimateDto> estimates)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EstimateResponseDto() when $default != null:
return $default(_that.estimates);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FareEstimateDto> estimates)  $default,) {final _that = this;
switch (_that) {
case _EstimateResponseDto():
return $default(_that.estimates);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FareEstimateDto> estimates)?  $default,) {final _that = this;
switch (_that) {
case _EstimateResponseDto() when $default != null:
return $default(_that.estimates);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EstimateResponseDto implements EstimateResponseDto {
  const _EstimateResponseDto({required  List<FareEstimateDto> estimates}): _estimates = estimates;
  factory _EstimateResponseDto.fromJson(Map<String, dynamic> json) => _$EstimateResponseDtoFromJson(json);

 final  List<FareEstimateDto> _estimates;
@override List<FareEstimateDto> get estimates {
  if (_estimates is EqualUnmodifiableListView) return _estimates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_estimates);
}


/// Create a copy of EstimateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EstimateResponseDtoCopyWith<_EstimateResponseDto> get copyWith => __$EstimateResponseDtoCopyWithImpl<_EstimateResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EstimateResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EstimateResponseDto&&const DeepCollectionEquality().equals(other.estimates, _estimates));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_estimates));
}

@override
String toString() {
    return 'EstimateResponseDto(estimates: $estimates)';
}


}

/// @nodoc
abstract mixin class _$EstimateResponseDtoCopyWith<$Res> implements $EstimateResponseDtoCopyWith<$Res> {
  factory _$EstimateResponseDtoCopyWith(_EstimateResponseDto value, $Res Function(_EstimateResponseDto) _then) = __$EstimateResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 List<FareEstimateDto> estimates
});




}
/// @nodoc
class __$EstimateResponseDtoCopyWithImpl<$Res>
    implements _$EstimateResponseDtoCopyWith<$Res> {
  __$EstimateResponseDtoCopyWithImpl(this._self, this._then);

  final _EstimateResponseDto _self;
  final $Res Function(_EstimateResponseDto) _then;

/// Create a copy of EstimateResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? estimates = null,}) {
  return _then(_EstimateResponseDto(
estimates: null == estimates ? _self._estimates : estimates // ignore: cast_nullable_to_non_nullable
as List<FareEstimateDto>,
  ));
}


}


/// @nodoc
mixin _$CreateRideRequestDto {

 PlaceDto get pickup; PlaceDto get destination; String get category;
/// Create a copy of CreateRideRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateRideRequestDtoCopyWith<CreateRideRequestDto> get copyWith => _$CreateRideRequestDtoCopyWithImpl<CreateRideRequestDto>(this as CreateRideRequestDto, _$identity);

  /// Serializes this CreateRideRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateRideRequestDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateRideRequestDto&&(identical(other.pickup, _this.pickup) || other.pickup == _this.pickup)&&(identical(other.destination, _this.destination) || other.destination == _this.destination)&&(identical(other.category, _this.category) || other.category == _this.category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateRideRequestDto;
  return Object.hash(runtimeType,_this.pickup,_this.destination,_this.category);
}

@override
String toString() {
  final _this = this as CreateRideRequestDto;
  return 'CreateRideRequestDto(pickup: ${_this.pickup}, destination: ${_this.destination}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $CreateRideRequestDtoCopyWith<$Res>  {
  factory $CreateRideRequestDtoCopyWith(CreateRideRequestDto value, $Res Function(CreateRideRequestDto) _then) = _$CreateRideRequestDtoCopyWithImpl;
@useResult
$Res call({
 PlaceDto pickup, PlaceDto destination, String category
});


$PlaceDtoCopyWith<$Res> get pickup;$PlaceDtoCopyWith<$Res> get destination;

}
/// @nodoc
class _$CreateRideRequestDtoCopyWithImpl<$Res>
    implements $CreateRideRequestDtoCopyWith<$Res> {
  _$CreateRideRequestDtoCopyWithImpl(this._self, this._then);

  final CreateRideRequestDto _self;
  final $Res Function(CreateRideRequestDto) _then;

/// Create a copy of CreateRideRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pickup = null,Object? destination = null,Object? category = null,}) {
  return _then(CreateRideRequestDto(
pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as PlaceDto,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as PlaceDto,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of CreateRideRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get pickup {
  
  return $PlaceDtoCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}/// Create a copy of CreateRideRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get destination {
  
  return $PlaceDtoCopyWith<$Res>(_self.destination, (value) {
    return _then(_self.copyWith(destination: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreateRideRequestDto].
extension CreateRideRequestDtoPatterns on CreateRideRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateRideRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateRideRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateRideRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateRideRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateRideRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateRideRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlaceDto pickup,  PlaceDto destination,  String category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateRideRequestDto() when $default != null:
return $default(_that.pickup,_that.destination,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlaceDto pickup,  PlaceDto destination,  String category)  $default,) {final _that = this;
switch (_that) {
case _CreateRideRequestDto():
return $default(_that.pickup,_that.destination,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlaceDto pickup,  PlaceDto destination,  String category)?  $default,) {final _that = this;
switch (_that) {
case _CreateRideRequestDto() when $default != null:
return $default(_that.pickup,_that.destination,_that.category);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateRideRequestDto implements CreateRideRequestDto {
  const _CreateRideRequestDto({required this.pickup, required this.destination, required this.category});
  factory _CreateRideRequestDto.fromJson(Map<String, dynamic> json) => _$CreateRideRequestDtoFromJson(json);

@override final  PlaceDto pickup;
@override final  PlaceDto destination;
@override final  String category;

/// Create a copy of CreateRideRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateRideRequestDtoCopyWith<_CreateRideRequestDto> get copyWith => __$CreateRideRequestDtoCopyWithImpl<_CreateRideRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateRideRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateRideRequestDto&&(identical(other.pickup, pickup) || other.pickup == pickup)&&(identical(other.destination, destination) || other.destination == destination)&&(identical(other.category, category) || other.category == category));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pickup,destination,category);
}

@override
String toString() {
    return 'CreateRideRequestDto(pickup: $pickup, destination: $destination, category: $category)';
}


}

/// @nodoc
abstract mixin class _$CreateRideRequestDtoCopyWith<$Res> implements $CreateRideRequestDtoCopyWith<$Res> {
  factory _$CreateRideRequestDtoCopyWith(_CreateRideRequestDto value, $Res Function(_CreateRideRequestDto) _then) = __$CreateRideRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 PlaceDto pickup, PlaceDto destination, String category
});


@override $PlaceDtoCopyWith<$Res> get pickup;@override $PlaceDtoCopyWith<$Res> get destination;

}
/// @nodoc
class __$CreateRideRequestDtoCopyWithImpl<$Res>
    implements _$CreateRideRequestDtoCopyWith<$Res> {
  __$CreateRideRequestDtoCopyWithImpl(this._self, this._then);

  final _CreateRideRequestDto _self;
  final $Res Function(_CreateRideRequestDto) _then;

/// Create a copy of CreateRideRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pickup = null,Object? destination = null,Object? category = null,}) {
  return _then(_CreateRideRequestDto(
pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as PlaceDto,destination: null == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as PlaceDto,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CreateRideRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get pickup {
  
  return $PlaceDtoCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}/// Create a copy of CreateRideRequestDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceDtoCopyWith<$Res> get destination {
  
  return $PlaceDtoCopyWith<$Res>(_self.destination, (value) {
    return _then(_self.copyWith(destination: value));
  });
}
}

// dart format on
