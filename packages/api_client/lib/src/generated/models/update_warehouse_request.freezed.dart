// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_warehouse_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateWarehouseRequest {

 String? get operatorSiteId; String? get code; String? get name; bool? get active;
/// Create a copy of UpdateWarehouseRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateWarehouseRequestCopyWith<UpdateWarehouseRequest> get copyWith => _$UpdateWarehouseRequestCopyWithImpl<UpdateWarehouseRequest>(this as UpdateWarehouseRequest, _$identity);

  /// Serializes this UpdateWarehouseRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateWarehouseRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateWarehouseRequest&&(identical(other.operatorSiteId, _this.operatorSiteId) || other.operatorSiteId == _this.operatorSiteId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateWarehouseRequest;
  return Object.hash(runtimeType,_this.operatorSiteId,_this.code,_this.name,_this.active);
}

@override
String toString() {
  final _this = this as UpdateWarehouseRequest;
  return 'UpdateWarehouseRequest(operatorSiteId: ${_this.operatorSiteId}, code: ${_this.code}, name: ${_this.name}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $UpdateWarehouseRequestCopyWith<$Res>  {
  factory $UpdateWarehouseRequestCopyWith(UpdateWarehouseRequest value, $Res Function(UpdateWarehouseRequest) _then) = _$UpdateWarehouseRequestCopyWithImpl;
@useResult
$Res call({
 String? operatorSiteId, String? code, String? name, bool? active
});




}
/// @nodoc
class _$UpdateWarehouseRequestCopyWithImpl<$Res>
    implements $UpdateWarehouseRequestCopyWith<$Res> {
  _$UpdateWarehouseRequestCopyWithImpl(this._self, this._then);

  final UpdateWarehouseRequest _self;
  final $Res Function(UpdateWarehouseRequest) _then;

/// Create a copy of UpdateWarehouseRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operatorSiteId = freezed,Object? code = freezed,Object? name = freezed,Object? active = freezed,}) {
  return _then(UpdateWarehouseRequest(
operatorSiteId: freezed == operatorSiteId ? _self.operatorSiteId : operatorSiteId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateWarehouseRequest].
extension UpdateWarehouseRequestPatterns on UpdateWarehouseRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateWarehouseRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateWarehouseRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateWarehouseRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateWarehouseRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateWarehouseRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateWarehouseRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? operatorSiteId,  String? code,  String? name,  bool? active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateWarehouseRequest() when $default != null:
return $default(_that.operatorSiteId,_that.code,_that.name,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? operatorSiteId,  String? code,  String? name,  bool? active)  $default,) {final _that = this;
switch (_that) {
case _UpdateWarehouseRequest():
return $default(_that.operatorSiteId,_that.code,_that.name,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? operatorSiteId,  String? code,  String? name,  bool? active)?  $default,) {final _that = this;
switch (_that) {
case _UpdateWarehouseRequest() when $default != null:
return $default(_that.operatorSiteId,_that.code,_that.name,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateWarehouseRequest implements UpdateWarehouseRequest {
  const _UpdateWarehouseRequest({this.operatorSiteId, this.code, this.name, this.active});
  factory _UpdateWarehouseRequest.fromJson(Map<String, dynamic> json) => _$UpdateWarehouseRequestFromJson(json);

@override final  String? operatorSiteId;
@override final  String? code;
@override final  String? name;
@override final  bool? active;

/// Create a copy of UpdateWarehouseRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateWarehouseRequestCopyWith<_UpdateWarehouseRequest> get copyWith => __$UpdateWarehouseRequestCopyWithImpl<_UpdateWarehouseRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateWarehouseRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateWarehouseRequest&&(identical(other.operatorSiteId, operatorSiteId) || other.operatorSiteId == operatorSiteId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,operatorSiteId,code,name,active);
}

@override
String toString() {
    return 'UpdateWarehouseRequest(operatorSiteId: $operatorSiteId, code: $code, name: $name, active: $active)';
}


}

/// @nodoc
abstract mixin class _$UpdateWarehouseRequestCopyWith<$Res> implements $UpdateWarehouseRequestCopyWith<$Res> {
  factory _$UpdateWarehouseRequestCopyWith(_UpdateWarehouseRequest value, $Res Function(_UpdateWarehouseRequest) _then) = __$UpdateWarehouseRequestCopyWithImpl;
@override @useResult
$Res call({
 String? operatorSiteId, String? code, String? name, bool? active
});




}
/// @nodoc
class __$UpdateWarehouseRequestCopyWithImpl<$Res>
    implements _$UpdateWarehouseRequestCopyWith<$Res> {
  __$UpdateWarehouseRequestCopyWithImpl(this._self, this._then);

  final _UpdateWarehouseRequest _self;
  final $Res Function(_UpdateWarehouseRequest) _then;

/// Create a copy of UpdateWarehouseRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operatorSiteId = freezed,Object? code = freezed,Object? name = freezed,Object? active = freezed,}) {
  return _then(_UpdateWarehouseRequest(
operatorSiteId: freezed == operatorSiteId ? _self.operatorSiteId : operatorSiteId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
