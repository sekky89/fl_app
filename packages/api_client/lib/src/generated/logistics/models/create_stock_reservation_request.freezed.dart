// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_stock_reservation_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateStockReservationRequest {


/// Create a copy of CreateStockReservationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateStockReservationRequestCopyWith<CreateStockReservationRequest> get copyWith => _$CreateStockReservationRequestCopyWithImpl<CreateStockReservationRequest>(this as CreateStockReservationRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreateStockReservationRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateStockReservationRequest&&(identical(other.voucherDetailId, _this.voucherDetailId) || other.voucherDetailId == _this.voucherDetailId)&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as CreateStockReservationRequest;
  return Object.hash(runtimeType,_this.voucherDetailId,_this.stockBalanceId,_this.quantity);
}

@override
String toString() {
  final _this = this as CreateStockReservationRequest;
  return 'CreateStockReservationRequest(voucherDetailId: ${_this.voucherDetailId}, stockBalanceId: ${_this.stockBalanceId}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $CreateStockReservationRequestCopyWith<$Res>  {
  factory $CreateStockReservationRequestCopyWith(CreateStockReservationRequest value, $Res Function(CreateStockReservationRequest) _then) = _$CreateStockReservationRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_voucherDetailId, toJson: CreateStockReservationRequest._write_voucherDetailId) int voucherDetailId,@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_stockBalanceId, toJson: CreateStockReservationRequest._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_quantity, toJson: CreateStockReservationRequest._write_quantity) int quantity
});




}
/// @nodoc
class _$CreateStockReservationRequestCopyWithImpl<$Res>
    implements $CreateStockReservationRequestCopyWith<$Res> {
  _$CreateStockReservationRequestCopyWithImpl(this._self, this._then);

  final CreateStockReservationRequest _self;
  final $Res Function(CreateStockReservationRequest) _then;

/// Create a copy of CreateStockReservationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherDetailId = null,Object? stockBalanceId = null,Object? quantity = null,}) {
  return _then(CreateStockReservationRequest(
voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateStockReservationRequest].
extension CreateStockReservationRequestPatterns on CreateStockReservationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateStockReservationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateStockReservationRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateStockReservationRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateStockReservationRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateStockReservationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateStockReservationRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_voucherDetailId, toJson: CreateStockReservationRequest._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_stockBalanceId, toJson: CreateStockReservationRequest._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_quantity, toJson: CreateStockReservationRequest._write_quantity)  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateStockReservationRequest() when $default != null:
return $default(_that.voucherDetailId,_that.stockBalanceId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_voucherDetailId, toJson: CreateStockReservationRequest._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_stockBalanceId, toJson: CreateStockReservationRequest._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_quantity, toJson: CreateStockReservationRequest._write_quantity)  int quantity)  $default,) {final _that = this;
switch (_that) {
case _CreateStockReservationRequest():
return $default(_that.voucherDetailId,_that.stockBalanceId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_voucherDetailId, toJson: CreateStockReservationRequest._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_stockBalanceId, toJson: CreateStockReservationRequest._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_quantity, toJson: CreateStockReservationRequest._write_quantity)  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _CreateStockReservationRequest() when $default != null:
return $default(_that.voucherDetailId,_that.stockBalanceId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _CreateStockReservationRequest extends CreateStockReservationRequest {
  const _CreateStockReservationRequest({@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_voucherDetailId, toJson: CreateStockReservationRequest._write_voucherDetailId) required this.voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_stockBalanceId, toJson: CreateStockReservationRequest._write_stockBalanceId) required this.stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_quantity, toJson: CreateStockReservationRequest._write_quantity) required this.quantity}): super(voucherDetailId: voucherDetailId, stockBalanceId: stockBalanceId, quantity: quantity);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_voucherDetailId, toJson: CreateStockReservationRequest._write_voucherDetailId) final  int voucherDetailId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_stockBalanceId, toJson: CreateStockReservationRequest._write_stockBalanceId) final  int stockBalanceId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_quantity, toJson: CreateStockReservationRequest._write_quantity) final  int quantity;

/// Create a copy of CreateStockReservationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateStockReservationRequestCopyWith<_CreateStockReservationRequest> get copyWith => __$CreateStockReservationRequestCopyWithImpl<_CreateStockReservationRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateStockReservationRequest&&(identical(other.voucherDetailId, voucherDetailId) || other.voucherDetailId == voucherDetailId)&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,voucherDetailId,stockBalanceId,quantity);
}

@override
String toString() {
    return 'CreateStockReservationRequest(voucherDetailId: $voucherDetailId, stockBalanceId: $stockBalanceId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$CreateStockReservationRequestCopyWith<$Res> implements $CreateStockReservationRequestCopyWith<$Res> {
  factory _$CreateStockReservationRequestCopyWith(_CreateStockReservationRequest value, $Res Function(_CreateStockReservationRequest) _then) = __$CreateStockReservationRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_voucherDetailId, toJson: CreateStockReservationRequest._write_voucherDetailId) int voucherDetailId,@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_stockBalanceId, toJson: CreateStockReservationRequest._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: CreateStockReservationRequest._read_quantity, toJson: CreateStockReservationRequest._write_quantity) int quantity
});




}
/// @nodoc
class __$CreateStockReservationRequestCopyWithImpl<$Res>
    implements _$CreateStockReservationRequestCopyWith<$Res> {
  __$CreateStockReservationRequestCopyWithImpl(this._self, this._then);

  final _CreateStockReservationRequest _self;
  final $Res Function(_CreateStockReservationRequest) _then;

/// Create a copy of CreateStockReservationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherDetailId = null,Object? stockBalanceId = null,Object? quantity = null,}) {
  return _then(_CreateStockReservationRequest(
voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
