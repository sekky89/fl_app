// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_stock_reservation_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdateStockReservationRequest {


/// Create a copy of UpdateStockReservationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateStockReservationRequestCopyWith<UpdateStockReservationRequest> get copyWith => _$UpdateStockReservationRequestCopyWithImpl<UpdateStockReservationRequest>(this as UpdateStockReservationRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UpdateStockReservationRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateStockReservationRequest&&(identical(other.expectedVersion, _this.expectedVersion) || other.expectedVersion == _this.expectedVersion)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as UpdateStockReservationRequest;
  return Object.hash(runtimeType,_this.expectedVersion,_this.quantity);
}

@override
String toString() {
  final _this = this as UpdateStockReservationRequest;
  return 'UpdateStockReservationRequest(expectedVersion: ${_this.expectedVersion}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $UpdateStockReservationRequestCopyWith<$Res>  {
  factory $UpdateStockReservationRequestCopyWith(UpdateStockReservationRequest value, $Res Function(UpdateStockReservationRequest) _then) = _$UpdateStockReservationRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_expectedVersion, toJson: UpdateStockReservationRequest._write_expectedVersion) int expectedVersion,@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_quantity, toJson: UpdateStockReservationRequest._write_quantity) int quantity
});




}
/// @nodoc
class _$UpdateStockReservationRequestCopyWithImpl<$Res>
    implements $UpdateStockReservationRequestCopyWith<$Res> {
  _$UpdateStockReservationRequestCopyWithImpl(this._self, this._then);

  final UpdateStockReservationRequest _self;
  final $Res Function(UpdateStockReservationRequest) _then;

/// Create a copy of UpdateStockReservationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expectedVersion = null,Object? quantity = null,}) {
  return _then(UpdateStockReservationRequest(
expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateStockReservationRequest].
extension UpdateStockReservationRequestPatterns on UpdateStockReservationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateStockReservationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateStockReservationRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateStockReservationRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateStockReservationRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateStockReservationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateStockReservationRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_expectedVersion, toJson: UpdateStockReservationRequest._write_expectedVersion)  int expectedVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_quantity, toJson: UpdateStockReservationRequest._write_quantity)  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateStockReservationRequest() when $default != null:
return $default(_that.expectedVersion,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_expectedVersion, toJson: UpdateStockReservationRequest._write_expectedVersion)  int expectedVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_quantity, toJson: UpdateStockReservationRequest._write_quantity)  int quantity)  $default,) {final _that = this;
switch (_that) {
case _UpdateStockReservationRequest():
return $default(_that.expectedVersion,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_expectedVersion, toJson: UpdateStockReservationRequest._write_expectedVersion)  int expectedVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_quantity, toJson: UpdateStockReservationRequest._write_quantity)  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _UpdateStockReservationRequest() when $default != null:
return $default(_that.expectedVersion,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateStockReservationRequest extends UpdateStockReservationRequest {
  const _UpdateStockReservationRequest({@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_expectedVersion, toJson: UpdateStockReservationRequest._write_expectedVersion) required this.expectedVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_quantity, toJson: UpdateStockReservationRequest._write_quantity) required this.quantity}): super(expectedVersion: expectedVersion, quantity: quantity);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_expectedVersion, toJson: UpdateStockReservationRequest._write_expectedVersion) final  int expectedVersion;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_quantity, toJson: UpdateStockReservationRequest._write_quantity) final  int quantity;

/// Create a copy of UpdateStockReservationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateStockReservationRequestCopyWith<_UpdateStockReservationRequest> get copyWith => __$UpdateStockReservationRequestCopyWithImpl<_UpdateStockReservationRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateStockReservationRequest&&(identical(other.expectedVersion, expectedVersion) || other.expectedVersion == expectedVersion)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,expectedVersion,quantity);
}

@override
String toString() {
    return 'UpdateStockReservationRequest(expectedVersion: $expectedVersion, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$UpdateStockReservationRequestCopyWith<$Res> implements $UpdateStockReservationRequestCopyWith<$Res> {
  factory _$UpdateStockReservationRequestCopyWith(_UpdateStockReservationRequest value, $Res Function(_UpdateStockReservationRequest) _then) = __$UpdateStockReservationRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_expectedVersion, toJson: UpdateStockReservationRequest._write_expectedVersion) int expectedVersion,@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateStockReservationRequest._read_quantity, toJson: UpdateStockReservationRequest._write_quantity) int quantity
});




}
/// @nodoc
class __$UpdateStockReservationRequestCopyWithImpl<$Res>
    implements _$UpdateStockReservationRequestCopyWith<$Res> {
  __$UpdateStockReservationRequestCopyWithImpl(this._self, this._then);

  final _UpdateStockReservationRequest _self;
  final $Res Function(_UpdateStockReservationRequest) _then;

/// Create a copy of UpdateStockReservationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expectedVersion = null,Object? quantity = null,}) {
  return _then(_UpdateStockReservationRequest(
expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
