// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record_inventory_count_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecordInventoryCountRequest {


/// Create a copy of RecordInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordInventoryCountRequestCopyWith<RecordInventoryCountRequest> get copyWith => _$RecordInventoryCountRequestCopyWithImpl<RecordInventoryCountRequest>(this as RecordInventoryCountRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordInventoryCountRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordInventoryCountRequest&&(identical(other.expectedVersion, _this.expectedVersion) || other.expectedVersion == _this.expectedVersion)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as RecordInventoryCountRequest;
  return Object.hash(runtimeType,_this.expectedVersion,_this.quantity);
}

@override
String toString() {
  final _this = this as RecordInventoryCountRequest;
  return 'RecordInventoryCountRequest(expectedVersion: ${_this.expectedVersion}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $RecordInventoryCountRequestCopyWith<$Res>  {
  factory $RecordInventoryCountRequestCopyWith(RecordInventoryCountRequest value, $Res Function(RecordInventoryCountRequest) _then) = _$RecordInventoryCountRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_expectedVersion, toJson: RecordInventoryCountRequest._write_expectedVersion) int expectedVersion,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_quantity, toJson: RecordInventoryCountRequest._write_quantity) int quantity
});




}
/// @nodoc
class _$RecordInventoryCountRequestCopyWithImpl<$Res>
    implements $RecordInventoryCountRequestCopyWith<$Res> {
  _$RecordInventoryCountRequestCopyWithImpl(this._self, this._then);

  final RecordInventoryCountRequest _self;
  final $Res Function(RecordInventoryCountRequest) _then;

/// Create a copy of RecordInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expectedVersion = null,Object? quantity = null,}) {
  return _then(RecordInventoryCountRequest(
expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordInventoryCountRequest].
extension RecordInventoryCountRequestPatterns on RecordInventoryCountRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordInventoryCountRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordInventoryCountRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordInventoryCountRequest value)  $default,){
final _that = this;
switch (_that) {
case _RecordInventoryCountRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordInventoryCountRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RecordInventoryCountRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_expectedVersion, toJson: RecordInventoryCountRequest._write_expectedVersion)  int expectedVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_quantity, toJson: RecordInventoryCountRequest._write_quantity)  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordInventoryCountRequest() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_expectedVersion, toJson: RecordInventoryCountRequest._write_expectedVersion)  int expectedVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_quantity, toJson: RecordInventoryCountRequest._write_quantity)  int quantity)  $default,) {final _that = this;
switch (_that) {
case _RecordInventoryCountRequest():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_expectedVersion, toJson: RecordInventoryCountRequest._write_expectedVersion)  int expectedVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_quantity, toJson: RecordInventoryCountRequest._write_quantity)  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _RecordInventoryCountRequest() when $default != null:
return $default(_that.expectedVersion,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _RecordInventoryCountRequest extends RecordInventoryCountRequest {
  const _RecordInventoryCountRequest({@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_expectedVersion, toJson: RecordInventoryCountRequest._write_expectedVersion) required this.expectedVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_quantity, toJson: RecordInventoryCountRequest._write_quantity) required this.quantity}): super(expectedVersion: expectedVersion, quantity: quantity);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_expectedVersion, toJson: RecordInventoryCountRequest._write_expectedVersion) final  int expectedVersion;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_quantity, toJson: RecordInventoryCountRequest._write_quantity) final  int quantity;

/// Create a copy of RecordInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordInventoryCountRequestCopyWith<_RecordInventoryCountRequest> get copyWith => __$RecordInventoryCountRequestCopyWithImpl<_RecordInventoryCountRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordInventoryCountRequest&&(identical(other.expectedVersion, expectedVersion) || other.expectedVersion == expectedVersion)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,expectedVersion,quantity);
}

@override
String toString() {
    return 'RecordInventoryCountRequest(expectedVersion: $expectedVersion, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$RecordInventoryCountRequestCopyWith<$Res> implements $RecordInventoryCountRequestCopyWith<$Res> {
  factory _$RecordInventoryCountRequestCopyWith(_RecordInventoryCountRequest value, $Res Function(_RecordInventoryCountRequest) _then) = __$RecordInventoryCountRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_expectedVersion, toJson: RecordInventoryCountRequest._write_expectedVersion) int expectedVersion,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordInventoryCountRequest._read_quantity, toJson: RecordInventoryCountRequest._write_quantity) int quantity
});




}
/// @nodoc
class __$RecordInventoryCountRequestCopyWithImpl<$Res>
    implements _$RecordInventoryCountRequestCopyWith<$Res> {
  __$RecordInventoryCountRequestCopyWithImpl(this._self, this._then);

  final _RecordInventoryCountRequest _self;
  final $Res Function(_RecordInventoryCountRequest) _then;

/// Create a copy of RecordInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expectedVersion = null,Object? quantity = null,}) {
  return _then(_RecordInventoryCountRequest(
expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
