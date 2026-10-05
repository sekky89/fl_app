// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_inventory_count_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateInventoryCountRequest {

 String get clientOperationId; String get warehouseId; String? get scopeLocationId;
/// Create a copy of CreateInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateInventoryCountRequestCopyWith<CreateInventoryCountRequest> get copyWith => _$CreateInventoryCountRequestCopyWithImpl<CreateInventoryCountRequest>(this as CreateInventoryCountRequest, _$identity);

  /// Serializes this CreateInventoryCountRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateInventoryCountRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateInventoryCountRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.warehouseId, _this.warehouseId) || other.warehouseId == _this.warehouseId)&&(identical(other.scopeLocationId, _this.scopeLocationId) || other.scopeLocationId == _this.scopeLocationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateInventoryCountRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.warehouseId,_this.scopeLocationId);
}

@override
String toString() {
  final _this = this as CreateInventoryCountRequest;
  return 'CreateInventoryCountRequest(clientOperationId: ${_this.clientOperationId}, warehouseId: ${_this.warehouseId}, scopeLocationId: ${_this.scopeLocationId})';
}


}

/// @nodoc
abstract mixin class $CreateInventoryCountRequestCopyWith<$Res>  {
  factory $CreateInventoryCountRequestCopyWith(CreateInventoryCountRequest value, $Res Function(CreateInventoryCountRequest) _then) = _$CreateInventoryCountRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, String warehouseId, String? scopeLocationId
});




}
/// @nodoc
class _$CreateInventoryCountRequestCopyWithImpl<$Res>
    implements $CreateInventoryCountRequestCopyWith<$Res> {
  _$CreateInventoryCountRequestCopyWithImpl(this._self, this._then);

  final CreateInventoryCountRequest _self;
  final $Res Function(CreateInventoryCountRequest) _then;

/// Create a copy of CreateInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? warehouseId = null,Object? scopeLocationId = freezed,}) {
  return _then(CreateInventoryCountRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,warehouseId: null == warehouseId ? _self.warehouseId : warehouseId // ignore: cast_nullable_to_non_nullable
as String,scopeLocationId: freezed == scopeLocationId ? _self.scopeLocationId : scopeLocationId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateInventoryCountRequest].
extension CreateInventoryCountRequestPatterns on CreateInventoryCountRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateInventoryCountRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateInventoryCountRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateInventoryCountRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateInventoryCountRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateInventoryCountRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateInventoryCountRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  String warehouseId,  String? scopeLocationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateInventoryCountRequest() when $default != null:
return $default(_that.clientOperationId,_that.warehouseId,_that.scopeLocationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  String warehouseId,  String? scopeLocationId)  $default,) {final _that = this;
switch (_that) {
case _CreateInventoryCountRequest():
return $default(_that.clientOperationId,_that.warehouseId,_that.scopeLocationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  String warehouseId,  String? scopeLocationId)?  $default,) {final _that = this;
switch (_that) {
case _CreateInventoryCountRequest() when $default != null:
return $default(_that.clientOperationId,_that.warehouseId,_that.scopeLocationId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateInventoryCountRequest implements CreateInventoryCountRequest {
  const _CreateInventoryCountRequest({required this.clientOperationId, required this.warehouseId, required this.scopeLocationId});
  factory _CreateInventoryCountRequest.fromJson(Map<String, dynamic> json) => _$CreateInventoryCountRequestFromJson(json);

@override final  String clientOperationId;
@override final  String warehouseId;
@override final  String? scopeLocationId;

/// Create a copy of CreateInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateInventoryCountRequestCopyWith<_CreateInventoryCountRequest> get copyWith => __$CreateInventoryCountRequestCopyWithImpl<_CreateInventoryCountRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateInventoryCountRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateInventoryCountRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.warehouseId, warehouseId) || other.warehouseId == warehouseId)&&(identical(other.scopeLocationId, scopeLocationId) || other.scopeLocationId == scopeLocationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,warehouseId,scopeLocationId);
}

@override
String toString() {
    return 'CreateInventoryCountRequest(clientOperationId: $clientOperationId, warehouseId: $warehouseId, scopeLocationId: $scopeLocationId)';
}


}

/// @nodoc
abstract mixin class _$CreateInventoryCountRequestCopyWith<$Res> implements $CreateInventoryCountRequestCopyWith<$Res> {
  factory _$CreateInventoryCountRequestCopyWith(_CreateInventoryCountRequest value, $Res Function(_CreateInventoryCountRequest) _then) = __$CreateInventoryCountRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, String warehouseId, String? scopeLocationId
});




}
/// @nodoc
class __$CreateInventoryCountRequestCopyWithImpl<$Res>
    implements _$CreateInventoryCountRequestCopyWith<$Res> {
  __$CreateInventoryCountRequestCopyWithImpl(this._self, this._then);

  final _CreateInventoryCountRequest _self;
  final $Res Function(_CreateInventoryCountRequest) _then;

/// Create a copy of CreateInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? warehouseId = null,Object? scopeLocationId = freezed,}) {
  return _then(_CreateInventoryCountRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,warehouseId: null == warehouseId ? _self.warehouseId : warehouseId // ignore: cast_nullable_to_non_nullable
as String,scopeLocationId: freezed == scopeLocationId ? _self.scopeLocationId : scopeLocationId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
