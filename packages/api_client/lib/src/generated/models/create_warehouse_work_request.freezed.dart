// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_warehouse_work_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateWarehouseWorkRequest {

 String get clientOperationId; CreateWarehouseWorkRequestType get type;
/// Create a copy of CreateWarehouseWorkRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateWarehouseWorkRequestCopyWith<CreateWarehouseWorkRequest> get copyWith => _$CreateWarehouseWorkRequestCopyWithImpl<CreateWarehouseWorkRequest>(this as CreateWarehouseWorkRequest, _$identity);

  /// Serializes this CreateWarehouseWorkRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateWarehouseWorkRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateWarehouseWorkRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.type, _this.type) || other.type == _this.type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateWarehouseWorkRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.type);
}

@override
String toString() {
  final _this = this as CreateWarehouseWorkRequest;
  return 'CreateWarehouseWorkRequest(clientOperationId: ${_this.clientOperationId}, type: ${_this.type})';
}


}

/// @nodoc
abstract mixin class $CreateWarehouseWorkRequestCopyWith<$Res>  {
  factory $CreateWarehouseWorkRequestCopyWith(CreateWarehouseWorkRequest value, $Res Function(CreateWarehouseWorkRequest) _then) = _$CreateWarehouseWorkRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, CreateWarehouseWorkRequestType type
});




}
/// @nodoc
class _$CreateWarehouseWorkRequestCopyWithImpl<$Res>
    implements $CreateWarehouseWorkRequestCopyWith<$Res> {
  _$CreateWarehouseWorkRequestCopyWithImpl(this._self, this._then);

  final CreateWarehouseWorkRequest _self;
  final $Res Function(CreateWarehouseWorkRequest) _then;

/// Create a copy of CreateWarehouseWorkRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? type = null,}) {
  return _then(CreateWarehouseWorkRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CreateWarehouseWorkRequestType,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateWarehouseWorkRequest].
extension CreateWarehouseWorkRequestPatterns on CreateWarehouseWorkRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateWarehouseWorkRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateWarehouseWorkRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateWarehouseWorkRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateWarehouseWorkRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateWarehouseWorkRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateWarehouseWorkRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  CreateWarehouseWorkRequestType type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateWarehouseWorkRequest() when $default != null:
return $default(_that.clientOperationId,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  CreateWarehouseWorkRequestType type)  $default,) {final _that = this;
switch (_that) {
case _CreateWarehouseWorkRequest():
return $default(_that.clientOperationId,_that.type);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  CreateWarehouseWorkRequestType type)?  $default,) {final _that = this;
switch (_that) {
case _CreateWarehouseWorkRequest() when $default != null:
return $default(_that.clientOperationId,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateWarehouseWorkRequest implements CreateWarehouseWorkRequest {
  const _CreateWarehouseWorkRequest({required this.clientOperationId, required this.type});
  factory _CreateWarehouseWorkRequest.fromJson(Map<String, dynamic> json) => _$CreateWarehouseWorkRequestFromJson(json);

@override final  String clientOperationId;
@override final  CreateWarehouseWorkRequestType type;

/// Create a copy of CreateWarehouseWorkRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateWarehouseWorkRequestCopyWith<_CreateWarehouseWorkRequest> get copyWith => __$CreateWarehouseWorkRequestCopyWithImpl<_CreateWarehouseWorkRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateWarehouseWorkRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateWarehouseWorkRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,type);
}

@override
String toString() {
    return 'CreateWarehouseWorkRequest(clientOperationId: $clientOperationId, type: $type)';
}


}

/// @nodoc
abstract mixin class _$CreateWarehouseWorkRequestCopyWith<$Res> implements $CreateWarehouseWorkRequestCopyWith<$Res> {
  factory _$CreateWarehouseWorkRequestCopyWith(_CreateWarehouseWorkRequest value, $Res Function(_CreateWarehouseWorkRequest) _then) = __$CreateWarehouseWorkRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, CreateWarehouseWorkRequestType type
});




}
/// @nodoc
class __$CreateWarehouseWorkRequestCopyWithImpl<$Res>
    implements _$CreateWarehouseWorkRequestCopyWith<$Res> {
  __$CreateWarehouseWorkRequestCopyWithImpl(this._self, this._then);

  final _CreateWarehouseWorkRequest _self;
  final $Res Function(_CreateWarehouseWorkRequest) _then;

/// Create a copy of CreateWarehouseWorkRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? type = null,}) {
  return _then(_CreateWarehouseWorkRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CreateWarehouseWorkRequestType,
  ));
}


}

// dart format on
