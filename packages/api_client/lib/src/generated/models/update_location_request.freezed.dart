// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_location_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateLocationRequest {

 String? get warehouseId; String? get parentLocationId; String? get code; String? get name; UpdateLocationRequestKind? get kind; bool? get active;
/// Create a copy of UpdateLocationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateLocationRequestCopyWith<UpdateLocationRequest> get copyWith => _$UpdateLocationRequestCopyWithImpl<UpdateLocationRequest>(this as UpdateLocationRequest, _$identity);

  /// Serializes this UpdateLocationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateLocationRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateLocationRequest&&(identical(other.warehouseId, _this.warehouseId) || other.warehouseId == _this.warehouseId)&&(identical(other.parentLocationId, _this.parentLocationId) || other.parentLocationId == _this.parentLocationId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateLocationRequest;
  return Object.hash(runtimeType,_this.warehouseId,_this.parentLocationId,_this.code,_this.name,_this.kind,_this.active);
}

@override
String toString() {
  final _this = this as UpdateLocationRequest;
  return 'UpdateLocationRequest(warehouseId: ${_this.warehouseId}, parentLocationId: ${_this.parentLocationId}, code: ${_this.code}, name: ${_this.name}, kind: ${_this.kind}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $UpdateLocationRequestCopyWith<$Res>  {
  factory $UpdateLocationRequestCopyWith(UpdateLocationRequest value, $Res Function(UpdateLocationRequest) _then) = _$UpdateLocationRequestCopyWithImpl;
@useResult
$Res call({
 String? warehouseId, String? parentLocationId, String? code, String? name, UpdateLocationRequestKind? kind, bool? active
});




}
/// @nodoc
class _$UpdateLocationRequestCopyWithImpl<$Res>
    implements $UpdateLocationRequestCopyWith<$Res> {
  _$UpdateLocationRequestCopyWithImpl(this._self, this._then);

  final UpdateLocationRequest _self;
  final $Res Function(UpdateLocationRequest) _then;

/// Create a copy of UpdateLocationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? warehouseId = freezed,Object? parentLocationId = freezed,Object? code = freezed,Object? name = freezed,Object? kind = freezed,Object? active = freezed,}) {
  return _then(UpdateLocationRequest(
warehouseId: freezed == warehouseId ? _self.warehouseId : warehouseId // ignore: cast_nullable_to_non_nullable
as String?,parentLocationId: freezed == parentLocationId ? _self.parentLocationId : parentLocationId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as UpdateLocationRequestKind?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateLocationRequest].
extension UpdateLocationRequestPatterns on UpdateLocationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateLocationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateLocationRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateLocationRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateLocationRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateLocationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateLocationRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? warehouseId,  String? parentLocationId,  String? code,  String? name,  UpdateLocationRequestKind? kind,  bool? active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateLocationRequest() when $default != null:
return $default(_that.warehouseId,_that.parentLocationId,_that.code,_that.name,_that.kind,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? warehouseId,  String? parentLocationId,  String? code,  String? name,  UpdateLocationRequestKind? kind,  bool? active)  $default,) {final _that = this;
switch (_that) {
case _UpdateLocationRequest():
return $default(_that.warehouseId,_that.parentLocationId,_that.code,_that.name,_that.kind,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? warehouseId,  String? parentLocationId,  String? code,  String? name,  UpdateLocationRequestKind? kind,  bool? active)?  $default,) {final _that = this;
switch (_that) {
case _UpdateLocationRequest() when $default != null:
return $default(_that.warehouseId,_that.parentLocationId,_that.code,_that.name,_that.kind,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateLocationRequest implements UpdateLocationRequest {
  const _UpdateLocationRequest({this.warehouseId, this.parentLocationId, this.code, this.name, this.kind, this.active});
  factory _UpdateLocationRequest.fromJson(Map<String, dynamic> json) => _$UpdateLocationRequestFromJson(json);

@override final  String? warehouseId;
@override final  String? parentLocationId;
@override final  String? code;
@override final  String? name;
@override final  UpdateLocationRequestKind? kind;
@override final  bool? active;

/// Create a copy of UpdateLocationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateLocationRequestCopyWith<_UpdateLocationRequest> get copyWith => __$UpdateLocationRequestCopyWithImpl<_UpdateLocationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateLocationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateLocationRequest&&(identical(other.warehouseId, warehouseId) || other.warehouseId == warehouseId)&&(identical(other.parentLocationId, parentLocationId) || other.parentLocationId == parentLocationId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,warehouseId,parentLocationId,code,name,kind,active);
}

@override
String toString() {
    return 'UpdateLocationRequest(warehouseId: $warehouseId, parentLocationId: $parentLocationId, code: $code, name: $name, kind: $kind, active: $active)';
}


}

/// @nodoc
abstract mixin class _$UpdateLocationRequestCopyWith<$Res> implements $UpdateLocationRequestCopyWith<$Res> {
  factory _$UpdateLocationRequestCopyWith(_UpdateLocationRequest value, $Res Function(_UpdateLocationRequest) _then) = __$UpdateLocationRequestCopyWithImpl;
@override @useResult
$Res call({
 String? warehouseId, String? parentLocationId, String? code, String? name, UpdateLocationRequestKind? kind, bool? active
});




}
/// @nodoc
class __$UpdateLocationRequestCopyWithImpl<$Res>
    implements _$UpdateLocationRequestCopyWith<$Res> {
  __$UpdateLocationRequestCopyWithImpl(this._self, this._then);

  final _UpdateLocationRequest _self;
  final $Res Function(_UpdateLocationRequest) _then;

/// Create a copy of UpdateLocationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? warehouseId = freezed,Object? parentLocationId = freezed,Object? code = freezed,Object? name = freezed,Object? kind = freezed,Object? active = freezed,}) {
  return _then(_UpdateLocationRequest(
warehouseId: freezed == warehouseId ? _self.warehouseId : warehouseId // ignore: cast_nullable_to_non_nullable
as String?,parentLocationId: freezed == parentLocationId ? _self.parentLocationId : parentLocationId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as UpdateLocationRequestKind?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
