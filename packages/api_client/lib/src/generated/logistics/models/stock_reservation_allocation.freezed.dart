// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_reservation_allocation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockReservationAllocation {


/// Create a copy of StockReservationAllocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockReservationAllocationCopyWith<StockReservationAllocation> get copyWith => _$StockReservationAllocationCopyWithImpl<StockReservationAllocation>(this as StockReservationAllocation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockReservationAllocation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockReservationAllocation&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as StockReservationAllocation;
  return Object.hash(runtimeType,_this.stockBalanceId,_this.quantity);
}

@override
String toString() {
  final _this = this as StockReservationAllocation;
  return 'StockReservationAllocation(stockBalanceId: ${_this.stockBalanceId}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $StockReservationAllocationCopyWith<$Res>  {
  factory $StockReservationAllocationCopyWith(StockReservationAllocation value, $Res Function(StockReservationAllocation) _then) = _$StockReservationAllocationCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_stockBalanceId, toJson: StockReservationAllocation._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_quantity, toJson: StockReservationAllocation._write_quantity) int quantity
});




}
/// @nodoc
class _$StockReservationAllocationCopyWithImpl<$Res>
    implements $StockReservationAllocationCopyWith<$Res> {
  _$StockReservationAllocationCopyWithImpl(this._self, this._then);

  final StockReservationAllocation _self;
  final $Res Function(StockReservationAllocation) _then;

/// Create a copy of StockReservationAllocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stockBalanceId = null,Object? quantity = null,}) {
  return _then(StockReservationAllocation(
stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StockReservationAllocation].
extension StockReservationAllocationPatterns on StockReservationAllocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockReservationAllocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockReservationAllocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockReservationAllocation value)  $default,){
final _that = this;
switch (_that) {
case _StockReservationAllocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockReservationAllocation value)?  $default,){
final _that = this;
switch (_that) {
case _StockReservationAllocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_stockBalanceId, toJson: StockReservationAllocation._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_quantity, toJson: StockReservationAllocation._write_quantity)  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockReservationAllocation() when $default != null:
return $default(_that.stockBalanceId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_stockBalanceId, toJson: StockReservationAllocation._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_quantity, toJson: StockReservationAllocation._write_quantity)  int quantity)  $default,) {final _that = this;
switch (_that) {
case _StockReservationAllocation():
return $default(_that.stockBalanceId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_stockBalanceId, toJson: StockReservationAllocation._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_quantity, toJson: StockReservationAllocation._write_quantity)  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _StockReservationAllocation() when $default != null:
return $default(_that.stockBalanceId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _StockReservationAllocation extends StockReservationAllocation {
  const _StockReservationAllocation({@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_stockBalanceId, toJson: StockReservationAllocation._write_stockBalanceId) required this.stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_quantity, toJson: StockReservationAllocation._write_quantity) required this.quantity}): super(stockBalanceId: stockBalanceId, quantity: quantity);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_stockBalanceId, toJson: StockReservationAllocation._write_stockBalanceId) final  int stockBalanceId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_quantity, toJson: StockReservationAllocation._write_quantity) final  int quantity;

/// Create a copy of StockReservationAllocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockReservationAllocationCopyWith<_StockReservationAllocation> get copyWith => __$StockReservationAllocationCopyWithImpl<_StockReservationAllocation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockReservationAllocation&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stockBalanceId,quantity);
}

@override
String toString() {
    return 'StockReservationAllocation(stockBalanceId: $stockBalanceId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$StockReservationAllocationCopyWith<$Res> implements $StockReservationAllocationCopyWith<$Res> {
  factory _$StockReservationAllocationCopyWith(_StockReservationAllocation value, $Res Function(_StockReservationAllocation) _then) = __$StockReservationAllocationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_stockBalanceId, toJson: StockReservationAllocation._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservationAllocation._read_quantity, toJson: StockReservationAllocation._write_quantity) int quantity
});




}
/// @nodoc
class __$StockReservationAllocationCopyWithImpl<$Res>
    implements _$StockReservationAllocationCopyWith<$Res> {
  __$StockReservationAllocationCopyWithImpl(this._self, this._then);

  final _StockReservationAllocation _self;
  final $Res Function(_StockReservationAllocation) _then;

/// Create a copy of StockReservationAllocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stockBalanceId = null,Object? quantity = null,}) {
  return _then(_StockReservationAllocation(
stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
