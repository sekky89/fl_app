// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'confirm_warehouse_work_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfirmWarehouseWorkLineRequest {

 String get clientOperationId; PositiveDecimal get quantity;
/// Create a copy of ConfirmWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmWarehouseWorkLineRequestCopyWith<ConfirmWarehouseWorkLineRequest> get copyWith => _$ConfirmWarehouseWorkLineRequestCopyWithImpl<ConfirmWarehouseWorkLineRequest>(this as ConfirmWarehouseWorkLineRequest, _$identity);

  /// Serializes this ConfirmWarehouseWorkLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConfirmWarehouseWorkLineRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmWarehouseWorkLineRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConfirmWarehouseWorkLineRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.quantity);
}

@override
String toString() {
  final _this = this as ConfirmWarehouseWorkLineRequest;
  return 'ConfirmWarehouseWorkLineRequest(clientOperationId: ${_this.clientOperationId}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $ConfirmWarehouseWorkLineRequestCopyWith<$Res>  {
  factory $ConfirmWarehouseWorkLineRequestCopyWith(ConfirmWarehouseWorkLineRequest value, $Res Function(ConfirmWarehouseWorkLineRequest) _then) = _$ConfirmWarehouseWorkLineRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, PositiveDecimal quantity
});




}
/// @nodoc
class _$ConfirmWarehouseWorkLineRequestCopyWithImpl<$Res>
    implements $ConfirmWarehouseWorkLineRequestCopyWith<$Res> {
  _$ConfirmWarehouseWorkLineRequestCopyWithImpl(this._self, this._then);

  final ConfirmWarehouseWorkLineRequest _self;
  final $Res Function(ConfirmWarehouseWorkLineRequest) _then;

/// Create a copy of ConfirmWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? quantity = null,}) {
  return _then(ConfirmWarehouseWorkLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfirmWarehouseWorkLineRequest].
extension ConfirmWarehouseWorkLineRequestPatterns on ConfirmWarehouseWorkLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfirmWarehouseWorkLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfirmWarehouseWorkLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfirmWarehouseWorkLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _ConfirmWarehouseWorkLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfirmWarehouseWorkLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ConfirmWarehouseWorkLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  PositiveDecimal quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfirmWarehouseWorkLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  PositiveDecimal quantity)  $default,) {final _that = this;
switch (_that) {
case _ConfirmWarehouseWorkLineRequest():
return $default(_that.clientOperationId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  PositiveDecimal quantity)?  $default,) {final _that = this;
switch (_that) {
case _ConfirmWarehouseWorkLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConfirmWarehouseWorkLineRequest implements ConfirmWarehouseWorkLineRequest {
  const _ConfirmWarehouseWorkLineRequest({required this.clientOperationId, required this.quantity});
  factory _ConfirmWarehouseWorkLineRequest.fromJson(Map<String, dynamic> json) => _$ConfirmWarehouseWorkLineRequestFromJson(json);

@override final  String clientOperationId;
@override final  PositiveDecimal quantity;

/// Create a copy of ConfirmWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmWarehouseWorkLineRequestCopyWith<_ConfirmWarehouseWorkLineRequest> get copyWith => __$ConfirmWarehouseWorkLineRequestCopyWithImpl<_ConfirmWarehouseWorkLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfirmWarehouseWorkLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmWarehouseWorkLineRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,quantity);
}

@override
String toString() {
    return 'ConfirmWarehouseWorkLineRequest(clientOperationId: $clientOperationId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ConfirmWarehouseWorkLineRequestCopyWith<$Res> implements $ConfirmWarehouseWorkLineRequestCopyWith<$Res> {
  factory _$ConfirmWarehouseWorkLineRequestCopyWith(_ConfirmWarehouseWorkLineRequest value, $Res Function(_ConfirmWarehouseWorkLineRequest) _then) = __$ConfirmWarehouseWorkLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, PositiveDecimal quantity
});




}
/// @nodoc
class __$ConfirmWarehouseWorkLineRequestCopyWithImpl<$Res>
    implements _$ConfirmWarehouseWorkLineRequestCopyWith<$Res> {
  __$ConfirmWarehouseWorkLineRequestCopyWithImpl(this._self, this._then);

  final _ConfirmWarehouseWorkLineRequest _self;
  final $Res Function(_ConfirmWarehouseWorkLineRequest) _then;

/// Create a copy of ConfirmWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? quantity = null,}) {
  return _then(_ConfirmWarehouseWorkLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}


}

// dart format on
