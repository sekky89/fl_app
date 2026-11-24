// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'approve_inventory_count_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApproveInventoryCountRequest {


/// Create a copy of ApproveInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApproveInventoryCountRequestCopyWith<ApproveInventoryCountRequest> get copyWith => _$ApproveInventoryCountRequestCopyWithImpl<ApproveInventoryCountRequest>(this as ApproveInventoryCountRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ApproveInventoryCountRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApproveInventoryCountRequest&&(identical(other.expectedVersion, _this.expectedVersion) || other.expectedVersion == _this.expectedVersion));
}


@override
int get hashCode {
  final _this = this as ApproveInventoryCountRequest;
  return Object.hash(runtimeType,_this.expectedVersion);
}

@override
String toString() {
  final _this = this as ApproveInventoryCountRequest;
  return 'ApproveInventoryCountRequest(expectedVersion: ${_this.expectedVersion})';
}


}

/// @nodoc
abstract mixin class $ApproveInventoryCountRequestCopyWith<$Res>  {
  factory $ApproveInventoryCountRequestCopyWith(ApproveInventoryCountRequest value, $Res Function(ApproveInventoryCountRequest) _then) = _$ApproveInventoryCountRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: ApproveInventoryCountRequest._read_expectedVersion, toJson: ApproveInventoryCountRequest._write_expectedVersion) int expectedVersion
});




}
/// @nodoc
class _$ApproveInventoryCountRequestCopyWithImpl<$Res>
    implements $ApproveInventoryCountRequestCopyWith<$Res> {
  _$ApproveInventoryCountRequestCopyWithImpl(this._self, this._then);

  final ApproveInventoryCountRequest _self;
  final $Res Function(ApproveInventoryCountRequest) _then;

/// Create a copy of ApproveInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expectedVersion = null,}) {
  return _then(ApproveInventoryCountRequest(
expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ApproveInventoryCountRequest].
extension ApproveInventoryCountRequestPatterns on ApproveInventoryCountRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApproveInventoryCountRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApproveInventoryCountRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApproveInventoryCountRequest value)  $default,){
final _that = this;
switch (_that) {
case _ApproveInventoryCountRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApproveInventoryCountRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ApproveInventoryCountRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: ApproveInventoryCountRequest._read_expectedVersion, toJson: ApproveInventoryCountRequest._write_expectedVersion)  int expectedVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApproveInventoryCountRequest() when $default != null:
return $default(_that.expectedVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: ApproveInventoryCountRequest._read_expectedVersion, toJson: ApproveInventoryCountRequest._write_expectedVersion)  int expectedVersion)  $default,) {final _that = this;
switch (_that) {
case _ApproveInventoryCountRequest():
return $default(_that.expectedVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: ApproveInventoryCountRequest._read_expectedVersion, toJson: ApproveInventoryCountRequest._write_expectedVersion)  int expectedVersion)?  $default,) {final _that = this;
switch (_that) {
case _ApproveInventoryCountRequest() when $default != null:
return $default(_that.expectedVersion);case _:
  return null;

}
}

}

/// @nodoc


class _ApproveInventoryCountRequest extends ApproveInventoryCountRequest {
  const _ApproveInventoryCountRequest({@JsonKey(required: true, disallowNullValue: true, fromJson: ApproveInventoryCountRequest._read_expectedVersion, toJson: ApproveInventoryCountRequest._write_expectedVersion) required this.expectedVersion}): super(expectedVersion: expectedVersion);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: ApproveInventoryCountRequest._read_expectedVersion, toJson: ApproveInventoryCountRequest._write_expectedVersion) final  int expectedVersion;

/// Create a copy of ApproveInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApproveInventoryCountRequestCopyWith<_ApproveInventoryCountRequest> get copyWith => __$ApproveInventoryCountRequestCopyWithImpl<_ApproveInventoryCountRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApproveInventoryCountRequest&&(identical(other.expectedVersion, expectedVersion) || other.expectedVersion == expectedVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,expectedVersion);
}

@override
String toString() {
    return 'ApproveInventoryCountRequest(expectedVersion: $expectedVersion)';
}


}

/// @nodoc
abstract mixin class _$ApproveInventoryCountRequestCopyWith<$Res> implements $ApproveInventoryCountRequestCopyWith<$Res> {
  factory _$ApproveInventoryCountRequestCopyWith(_ApproveInventoryCountRequest value, $Res Function(_ApproveInventoryCountRequest) _then) = __$ApproveInventoryCountRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: ApproveInventoryCountRequest._read_expectedVersion, toJson: ApproveInventoryCountRequest._write_expectedVersion) int expectedVersion
});




}
/// @nodoc
class __$ApproveInventoryCountRequestCopyWithImpl<$Res>
    implements _$ApproveInventoryCountRequestCopyWith<$Res> {
  __$ApproveInventoryCountRequestCopyWithImpl(this._self, this._then);

  final _ApproveInventoryCountRequest _self;
  final $Res Function(_ApproveInventoryCountRequest) _then;

/// Create a copy of ApproveInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expectedVersion = null,}) {
  return _then(_ApproveInventoryCountRequest(
expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
