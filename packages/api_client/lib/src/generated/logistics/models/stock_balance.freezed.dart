// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_balance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockBalance {


/// Create a copy of StockBalance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockBalanceCopyWith<StockBalance> get copyWith => _$StockBalanceCopyWithImpl<StockBalance>(this as StockBalance, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockBalance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockBalance&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.itemVariantId, _this.itemVariantId) || other.itemVariantId == _this.itemVariantId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.reservedQuantity, _this.reservedQuantity) || other.reservedQuantity == _this.reservedQuantity)&&(identical(other.availableQuantity, _this.availableQuantity) || other.availableQuantity == _this.availableQuantity));
}


@override
int get hashCode {
  final _this = this as StockBalance;
  return Object.hash(runtimeType,_this.stockBalanceId,_this.ownerOrgId,_this.itemVariantId,_this.locationId,_this.lotId,_this.stockStatusId,_this.quantity,_this.reservedQuantity,_this.availableQuantity);
}

@override
String toString() {
  final _this = this as StockBalance;
  return 'StockBalance(stockBalanceId: ${_this.stockBalanceId}, ownerOrgId: ${_this.ownerOrgId}, itemVariantId: ${_this.itemVariantId}, locationId: ${_this.locationId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, quantity: ${_this.quantity}, reservedQuantity: ${_this.reservedQuantity}, availableQuantity: ${_this.availableQuantity})';
}


}

/// @nodoc
abstract mixin class $StockBalanceCopyWith<$Res>  {
  factory $StockBalanceCopyWith(StockBalance value, $Res Function(StockBalance) _then) = _$StockBalanceCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockBalanceId, toJson: StockBalance._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_ownerOrgId, toJson: StockBalance._write_ownerOrgId) int ownerOrgId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_itemVariantId, toJson: StockBalance._write_itemVariantId) int itemVariantId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_locationId, toJson: StockBalance._write_locationId) int locationId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_lotId, toJson: StockBalance._write_lotId) int lotId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockStatusId, toJson: StockBalance._write_stockStatusId) int stockStatusId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_quantity, toJson: StockBalance._write_quantity) int quantity,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_reservedQuantity, toJson: StockBalance._write_reservedQuantity) int reservedQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_availableQuantity, toJson: StockBalance._write_availableQuantity) int availableQuantity
});




}
/// @nodoc
class _$StockBalanceCopyWithImpl<$Res>
    implements $StockBalanceCopyWith<$Res> {
  _$StockBalanceCopyWithImpl(this._self, this._then);

  final StockBalance _self;
  final $Res Function(StockBalance) _then;

/// Create a copy of StockBalance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stockBalanceId = null,Object? ownerOrgId = null,Object? itemVariantId = null,Object? locationId = null,Object? lotId = null,Object? stockStatusId = null,Object? quantity = null,Object? reservedQuantity = null,Object? availableQuantity = null,}) {
  return _then(StockBalance(
stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,reservedQuantity: null == reservedQuantity ? _self.reservedQuantity : reservedQuantity // ignore: cast_nullable_to_non_nullable
as int,availableQuantity: null == availableQuantity ? _self.availableQuantity : availableQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StockBalance].
extension StockBalancePatterns on StockBalance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockBalance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockBalance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockBalance value)  $default,){
final _that = this;
switch (_that) {
case _StockBalance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockBalance value)?  $default,){
final _that = this;
switch (_that) {
case _StockBalance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockBalanceId, toJson: StockBalance._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_ownerOrgId, toJson: StockBalance._write_ownerOrgId)  int ownerOrgId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_itemVariantId, toJson: StockBalance._write_itemVariantId)  int itemVariantId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_locationId, toJson: StockBalance._write_locationId)  int locationId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_lotId, toJson: StockBalance._write_lotId)  int lotId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockStatusId, toJson: StockBalance._write_stockStatusId)  int stockStatusId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_quantity, toJson: StockBalance._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_reservedQuantity, toJson: StockBalance._write_reservedQuantity)  int reservedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_availableQuantity, toJson: StockBalance._write_availableQuantity)  int availableQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockBalance() when $default != null:
return $default(_that.stockBalanceId,_that.ownerOrgId,_that.itemVariantId,_that.locationId,_that.lotId,_that.stockStatusId,_that.quantity,_that.reservedQuantity,_that.availableQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockBalanceId, toJson: StockBalance._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_ownerOrgId, toJson: StockBalance._write_ownerOrgId)  int ownerOrgId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_itemVariantId, toJson: StockBalance._write_itemVariantId)  int itemVariantId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_locationId, toJson: StockBalance._write_locationId)  int locationId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_lotId, toJson: StockBalance._write_lotId)  int lotId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockStatusId, toJson: StockBalance._write_stockStatusId)  int stockStatusId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_quantity, toJson: StockBalance._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_reservedQuantity, toJson: StockBalance._write_reservedQuantity)  int reservedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_availableQuantity, toJson: StockBalance._write_availableQuantity)  int availableQuantity)  $default,) {final _that = this;
switch (_that) {
case _StockBalance():
return $default(_that.stockBalanceId,_that.ownerOrgId,_that.itemVariantId,_that.locationId,_that.lotId,_that.stockStatusId,_that.quantity,_that.reservedQuantity,_that.availableQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockBalanceId, toJson: StockBalance._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_ownerOrgId, toJson: StockBalance._write_ownerOrgId)  int ownerOrgId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_itemVariantId, toJson: StockBalance._write_itemVariantId)  int itemVariantId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_locationId, toJson: StockBalance._write_locationId)  int locationId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_lotId, toJson: StockBalance._write_lotId)  int lotId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockStatusId, toJson: StockBalance._write_stockStatusId)  int stockStatusId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_quantity, toJson: StockBalance._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_reservedQuantity, toJson: StockBalance._write_reservedQuantity)  int reservedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_availableQuantity, toJson: StockBalance._write_availableQuantity)  int availableQuantity)?  $default,) {final _that = this;
switch (_that) {
case _StockBalance() when $default != null:
return $default(_that.stockBalanceId,_that.ownerOrgId,_that.itemVariantId,_that.locationId,_that.lotId,_that.stockStatusId,_that.quantity,_that.reservedQuantity,_that.availableQuantity);case _:
  return null;

}
}

}

/// @nodoc


class _StockBalance extends StockBalance {
  const _StockBalance({@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockBalanceId, toJson: StockBalance._write_stockBalanceId) required this.stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_ownerOrgId, toJson: StockBalance._write_ownerOrgId) required this.ownerOrgId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_itemVariantId, toJson: StockBalance._write_itemVariantId) required this.itemVariantId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_locationId, toJson: StockBalance._write_locationId) required this.locationId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_lotId, toJson: StockBalance._write_lotId) required this.lotId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockStatusId, toJson: StockBalance._write_stockStatusId) required this.stockStatusId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_quantity, toJson: StockBalance._write_quantity) required this.quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_reservedQuantity, toJson: StockBalance._write_reservedQuantity) required this.reservedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_availableQuantity, toJson: StockBalance._write_availableQuantity) required this.availableQuantity}): super(stockBalanceId: stockBalanceId, ownerOrgId: ownerOrgId, itemVariantId: itemVariantId, locationId: locationId, lotId: lotId, stockStatusId: stockStatusId, quantity: quantity, reservedQuantity: reservedQuantity, availableQuantity: availableQuantity);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockBalanceId, toJson: StockBalance._write_stockBalanceId) final  int stockBalanceId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_ownerOrgId, toJson: StockBalance._write_ownerOrgId) final  int ownerOrgId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_itemVariantId, toJson: StockBalance._write_itemVariantId) final  int itemVariantId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_locationId, toJson: StockBalance._write_locationId) final  int locationId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_lotId, toJson: StockBalance._write_lotId) final  int lotId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockStatusId, toJson: StockBalance._write_stockStatusId) final  int stockStatusId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_quantity, toJson: StockBalance._write_quantity) final  int quantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_reservedQuantity, toJson: StockBalance._write_reservedQuantity) final  int reservedQuantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_availableQuantity, toJson: StockBalance._write_availableQuantity) final  int availableQuantity;

/// Create a copy of StockBalance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockBalanceCopyWith<_StockBalance> get copyWith => __$StockBalanceCopyWithImpl<_StockBalance>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockBalance&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.reservedQuantity, reservedQuantity) || other.reservedQuantity == reservedQuantity)&&(identical(other.availableQuantity, availableQuantity) || other.availableQuantity == availableQuantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stockBalanceId,ownerOrgId,itemVariantId,locationId,lotId,stockStatusId,quantity,reservedQuantity,availableQuantity);
}

@override
String toString() {
    return 'StockBalance(stockBalanceId: $stockBalanceId, ownerOrgId: $ownerOrgId, itemVariantId: $itemVariantId, locationId: $locationId, lotId: $lotId, stockStatusId: $stockStatusId, quantity: $quantity, reservedQuantity: $reservedQuantity, availableQuantity: $availableQuantity)';
}


}

/// @nodoc
abstract mixin class _$StockBalanceCopyWith<$Res> implements $StockBalanceCopyWith<$Res> {
  factory _$StockBalanceCopyWith(_StockBalance value, $Res Function(_StockBalance) _then) = __$StockBalanceCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockBalanceId, toJson: StockBalance._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_ownerOrgId, toJson: StockBalance._write_ownerOrgId) int ownerOrgId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_itemVariantId, toJson: StockBalance._write_itemVariantId) int itemVariantId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_locationId, toJson: StockBalance._write_locationId) int locationId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_lotId, toJson: StockBalance._write_lotId) int lotId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_stockStatusId, toJson: StockBalance._write_stockStatusId) int stockStatusId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_quantity, toJson: StockBalance._write_quantity) int quantity,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_reservedQuantity, toJson: StockBalance._write_reservedQuantity) int reservedQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: StockBalance._read_availableQuantity, toJson: StockBalance._write_availableQuantity) int availableQuantity
});




}
/// @nodoc
class __$StockBalanceCopyWithImpl<$Res>
    implements _$StockBalanceCopyWith<$Res> {
  __$StockBalanceCopyWithImpl(this._self, this._then);

  final _StockBalance _self;
  final $Res Function(_StockBalance) _then;

/// Create a copy of StockBalance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stockBalanceId = null,Object? ownerOrgId = null,Object? itemVariantId = null,Object? locationId = null,Object? lotId = null,Object? stockStatusId = null,Object? quantity = null,Object? reservedQuantity = null,Object? availableQuantity = null,}) {
  return _then(_StockBalance(
stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,reservedQuantity: null == reservedQuantity ? _self.reservedQuantity : reservedQuantity // ignore: cast_nullable_to_non_nullable
as int,availableQuantity: null == availableQuantity ? _self.availableQuantity : availableQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
