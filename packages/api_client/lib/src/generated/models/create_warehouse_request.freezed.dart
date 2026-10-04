// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_warehouse_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateWarehouseRequest {

 String get operatorSiteId; String get code; String get name; bool get active;
/// Create a copy of CreateWarehouseRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateWarehouseRequestCopyWith<CreateWarehouseRequest> get copyWith => _$CreateWarehouseRequestCopyWithImpl<CreateWarehouseRequest>(this as CreateWarehouseRequest, _$identity);

  /// Serializes this CreateWarehouseRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateWarehouseRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateWarehouseRequest&&(identical(other.operatorSiteId, _this.operatorSiteId) || other.operatorSiteId == _this.operatorSiteId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateWarehouseRequest;
  return Object.hash(runtimeType,_this.operatorSiteId,_this.code,_this.name,_this.active);
}

@override
String toString() {
  final _this = this as CreateWarehouseRequest;
  return 'CreateWarehouseRequest(operatorSiteId: ${_this.operatorSiteId}, code: ${_this.code}, name: ${_this.name}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $CreateWarehouseRequestCopyWith<$Res>  {
  factory $CreateWarehouseRequestCopyWith(CreateWarehouseRequest value, $Res Function(CreateWarehouseRequest) _then) = _$CreateWarehouseRequestCopyWithImpl;
@useResult
$Res call({
 String operatorSiteId, String code, String name, bool active
});




}
/// @nodoc
class _$CreateWarehouseRequestCopyWithImpl<$Res>
    implements $CreateWarehouseRequestCopyWith<$Res> {
  _$CreateWarehouseRequestCopyWithImpl(this._self, this._then);

  final CreateWarehouseRequest _self;
  final $Res Function(CreateWarehouseRequest) _then;

/// Create a copy of CreateWarehouseRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operatorSiteId = null,Object? code = null,Object? name = null,Object? active = null,}) {
  return _then(CreateWarehouseRequest(
operatorSiteId: null == operatorSiteId ? _self.operatorSiteId : operatorSiteId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateWarehouseRequest].
extension CreateWarehouseRequestPatterns on CreateWarehouseRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateWarehouseRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateWarehouseRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateWarehouseRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateWarehouseRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateWarehouseRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateWarehouseRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operatorSiteId,  String code,  String name,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateWarehouseRequest() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operatorSiteId,  String code,  String name,  bool active)  $default,) {final _that = this;
switch (_that) {
case _CreateWarehouseRequest():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operatorSiteId,  String code,  String name,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _CreateWarehouseRequest() when $default != null:
return $default(_that.operatorSiteId,_that.code,_that.name,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateWarehouseRequest implements CreateWarehouseRequest {
  const _CreateWarehouseRequest({required this.operatorSiteId, required this.code, required this.name, required this.active});
  factory _CreateWarehouseRequest.fromJson(Map<String, dynamic> json) => _$CreateWarehouseRequestFromJson(json);

@override final  String operatorSiteId;
@override final  String code;
@override final  String name;
@override final  bool active;

/// Create a copy of CreateWarehouseRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateWarehouseRequestCopyWith<_CreateWarehouseRequest> get copyWith => __$CreateWarehouseRequestCopyWithImpl<_CreateWarehouseRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateWarehouseRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateWarehouseRequest&&(identical(other.operatorSiteId, operatorSiteId) || other.operatorSiteId == operatorSiteId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,operatorSiteId,code,name,active);
}

@override
String toString() {
    return 'CreateWarehouseRequest(operatorSiteId: $operatorSiteId, code: $code, name: $name, active: $active)';
}


}

/// @nodoc
abstract mixin class _$CreateWarehouseRequestCopyWith<$Res> implements $CreateWarehouseRequestCopyWith<$Res> {
  factory _$CreateWarehouseRequestCopyWith(_CreateWarehouseRequest value, $Res Function(_CreateWarehouseRequest) _then) = __$CreateWarehouseRequestCopyWithImpl;
@override @useResult
$Res call({
 String operatorSiteId, String code, String name, bool active
});




}
/// @nodoc
class __$CreateWarehouseRequestCopyWithImpl<$Res>
    implements _$CreateWarehouseRequestCopyWith<$Res> {
  __$CreateWarehouseRequestCopyWithImpl(this._self, this._then);

  final _CreateWarehouseRequest _self;
  final $Res Function(_CreateWarehouseRequest) _then;

/// Create a copy of CreateWarehouseRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operatorSiteId = null,Object? code = null,Object? name = null,Object? active = null,}) {
  return _then(_CreateWarehouseRequest(
operatorSiteId: null == operatorSiteId ? _self.operatorSiteId : operatorSiteId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
