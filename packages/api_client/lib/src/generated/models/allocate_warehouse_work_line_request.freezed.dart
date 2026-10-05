// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'allocate_warehouse_work_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AllocateWarehouseWorkLineRequest {

 String get clientOperationId; String get documentLineId; PositiveDecimal get allocatedQuantity;
/// Create a copy of AllocateWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AllocateWarehouseWorkLineRequestCopyWith<AllocateWarehouseWorkLineRequest> get copyWith => _$AllocateWarehouseWorkLineRequestCopyWithImpl<AllocateWarehouseWorkLineRequest>(this as AllocateWarehouseWorkLineRequest, _$identity);

  /// Serializes this AllocateWarehouseWorkLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AllocateWarehouseWorkLineRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AllocateWarehouseWorkLineRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.documentLineId, _this.documentLineId) || other.documentLineId == _this.documentLineId)&&(identical(other.allocatedQuantity, _this.allocatedQuantity) || other.allocatedQuantity == _this.allocatedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AllocateWarehouseWorkLineRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.documentLineId,_this.allocatedQuantity);
}

@override
String toString() {
  final _this = this as AllocateWarehouseWorkLineRequest;
  return 'AllocateWarehouseWorkLineRequest(clientOperationId: ${_this.clientOperationId}, documentLineId: ${_this.documentLineId}, allocatedQuantity: ${_this.allocatedQuantity})';
}


}

/// @nodoc
abstract mixin class $AllocateWarehouseWorkLineRequestCopyWith<$Res>  {
  factory $AllocateWarehouseWorkLineRequestCopyWith(AllocateWarehouseWorkLineRequest value, $Res Function(AllocateWarehouseWorkLineRequest) _then) = _$AllocateWarehouseWorkLineRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, String documentLineId, PositiveDecimal allocatedQuantity
});




}
/// @nodoc
class _$AllocateWarehouseWorkLineRequestCopyWithImpl<$Res>
    implements $AllocateWarehouseWorkLineRequestCopyWith<$Res> {
  _$AllocateWarehouseWorkLineRequestCopyWithImpl(this._self, this._then);

  final AllocateWarehouseWorkLineRequest _self;
  final $Res Function(AllocateWarehouseWorkLineRequest) _then;

/// Create a copy of AllocateWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? documentLineId = null,Object? allocatedQuantity = null,}) {
  return _then(AllocateWarehouseWorkLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,documentLineId: null == documentLineId ? _self.documentLineId : documentLineId // ignore: cast_nullable_to_non_nullable
as String,allocatedQuantity: null == allocatedQuantity ? _self.allocatedQuantity : allocatedQuantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}

}


/// Adds pattern-matching-related methods to [AllocateWarehouseWorkLineRequest].
extension AllocateWarehouseWorkLineRequestPatterns on AllocateWarehouseWorkLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AllocateWarehouseWorkLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AllocateWarehouseWorkLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AllocateWarehouseWorkLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _AllocateWarehouseWorkLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AllocateWarehouseWorkLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AllocateWarehouseWorkLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  String documentLineId,  PositiveDecimal allocatedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AllocateWarehouseWorkLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.documentLineId,_that.allocatedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  String documentLineId,  PositiveDecimal allocatedQuantity)  $default,) {final _that = this;
switch (_that) {
case _AllocateWarehouseWorkLineRequest():
return $default(_that.clientOperationId,_that.documentLineId,_that.allocatedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  String documentLineId,  PositiveDecimal allocatedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _AllocateWarehouseWorkLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.documentLineId,_that.allocatedQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AllocateWarehouseWorkLineRequest implements AllocateWarehouseWorkLineRequest {
  const _AllocateWarehouseWorkLineRequest({required this.clientOperationId, required this.documentLineId, required this.allocatedQuantity});
  factory _AllocateWarehouseWorkLineRequest.fromJson(Map<String, dynamic> json) => _$AllocateWarehouseWorkLineRequestFromJson(json);

@override final  String clientOperationId;
@override final  String documentLineId;
@override final  PositiveDecimal allocatedQuantity;

/// Create a copy of AllocateWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AllocateWarehouseWorkLineRequestCopyWith<_AllocateWarehouseWorkLineRequest> get copyWith => __$AllocateWarehouseWorkLineRequestCopyWithImpl<_AllocateWarehouseWorkLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AllocateWarehouseWorkLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AllocateWarehouseWorkLineRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.documentLineId, documentLineId) || other.documentLineId == documentLineId)&&(identical(other.allocatedQuantity, allocatedQuantity) || other.allocatedQuantity == allocatedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,documentLineId,allocatedQuantity);
}

@override
String toString() {
    return 'AllocateWarehouseWorkLineRequest(clientOperationId: $clientOperationId, documentLineId: $documentLineId, allocatedQuantity: $allocatedQuantity)';
}


}

/// @nodoc
abstract mixin class _$AllocateWarehouseWorkLineRequestCopyWith<$Res> implements $AllocateWarehouseWorkLineRequestCopyWith<$Res> {
  factory _$AllocateWarehouseWorkLineRequestCopyWith(_AllocateWarehouseWorkLineRequest value, $Res Function(_AllocateWarehouseWorkLineRequest) _then) = __$AllocateWarehouseWorkLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, String documentLineId, PositiveDecimal allocatedQuantity
});




}
/// @nodoc
class __$AllocateWarehouseWorkLineRequestCopyWithImpl<$Res>
    implements _$AllocateWarehouseWorkLineRequestCopyWith<$Res> {
  __$AllocateWarehouseWorkLineRequestCopyWithImpl(this._self, this._then);

  final _AllocateWarehouseWorkLineRequest _self;
  final $Res Function(_AllocateWarehouseWorkLineRequest) _then;

/// Create a copy of AllocateWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? documentLineId = null,Object? allocatedQuantity = null,}) {
  return _then(_AllocateWarehouseWorkLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,documentLineId: null == documentLineId ? _self.documentLineId : documentLineId // ignore: cast_nullable_to_non_nullable
as String,allocatedQuantity: null == allocatedQuantity ? _self.allocatedQuantity : allocatedQuantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}


}

// dart format on
