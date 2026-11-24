// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_reservation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockReservation {


/// Create a copy of StockReservation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockReservationCopyWith<StockReservation> get copyWith => _$StockReservationCopyWithImpl<StockReservation>(this as StockReservation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockReservation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockReservation&&const DeepCollectionEquality().equals(other.allocations, _this.allocations)&&(identical(other.reservationId, _this.reservationId) || other.reservationId == _this.reservationId)&&(identical(other.voucherDetailId, _this.voucherDetailId) || other.voucherDetailId == _this.voucherDetailId)&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.consumedQuantity, _this.consumedQuantity) || other.consumedQuantity == _this.consumedQuantity)&&(identical(other.released, _this.released) || other.released == _this.released)&&(identical(other.version, _this.version) || other.version == _this.version));
}


@override
int get hashCode {
  final _this = this as StockReservation;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.allocations),_this.reservationId,_this.voucherDetailId,_this.stockBalanceId,_this.quantity,_this.consumedQuantity,_this.released,_this.version);
}

@override
String toString() {
  final _this = this as StockReservation;
  return 'StockReservation(allocations: ${_this.allocations}, reservationId: ${_this.reservationId}, voucherDetailId: ${_this.voucherDetailId}, stockBalanceId: ${_this.stockBalanceId}, quantity: ${_this.quantity}, consumedQuantity: ${_this.consumedQuantity}, released: ${_this.released}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $StockReservationCopyWith<$Res>  {
  factory $StockReservationCopyWith(StockReservation value, $Res Function(StockReservation) _then) = _$StockReservationCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<StockReservationAllocation> allocations,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_reservationId, toJson: StockReservation._write_reservationId) int reservationId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_voucherDetailId, toJson: StockReservation._write_voucherDetailId) int voucherDetailId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_stockBalanceId, toJson: StockReservation._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_quantity, toJson: StockReservation._write_quantity) int quantity,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_consumedQuantity, toJson: StockReservation._write_consumedQuantity) int consumedQuantity,@JsonKey(required: true, disallowNullValue: true) bool released,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_version, toJson: StockReservation._write_version) int version
});




}
/// @nodoc
class _$StockReservationCopyWithImpl<$Res>
    implements $StockReservationCopyWith<$Res> {
  _$StockReservationCopyWithImpl(this._self, this._then);

  final StockReservation _self;
  final $Res Function(StockReservation) _then;

/// Create a copy of StockReservation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allocations = null,Object? reservationId = null,Object? voucherDetailId = null,Object? stockBalanceId = null,Object? quantity = null,Object? consumedQuantity = null,Object? released = null,Object? version = null,}) {
  return _then(StockReservation(
allocations: null == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<StockReservationAllocation>,reservationId: null == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int,voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,consumedQuantity: null == consumedQuantity ? _self.consumedQuantity : consumedQuantity // ignore: cast_nullable_to_non_nullable
as int,released: null == released ? _self.released : released // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StockReservation].
extension StockReservationPatterns on StockReservation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockReservation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockReservation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockReservation value)  $default,){
final _that = this;
switch (_that) {
case _StockReservation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockReservation value)?  $default,){
final _that = this;
switch (_that) {
case _StockReservation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<StockReservationAllocation> allocations, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_reservationId, toJson: StockReservation._write_reservationId)  int reservationId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_voucherDetailId, toJson: StockReservation._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_stockBalanceId, toJson: StockReservation._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_quantity, toJson: StockReservation._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_consumedQuantity, toJson: StockReservation._write_consumedQuantity)  int consumedQuantity, @JsonKey(required: true, disallowNullValue: true)  bool released, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_version, toJson: StockReservation._write_version)  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockReservation() when $default != null:
return $default(_that.allocations,_that.reservationId,_that.voucherDetailId,_that.stockBalanceId,_that.quantity,_that.consumedQuantity,_that.released,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<StockReservationAllocation> allocations, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_reservationId, toJson: StockReservation._write_reservationId)  int reservationId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_voucherDetailId, toJson: StockReservation._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_stockBalanceId, toJson: StockReservation._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_quantity, toJson: StockReservation._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_consumedQuantity, toJson: StockReservation._write_consumedQuantity)  int consumedQuantity, @JsonKey(required: true, disallowNullValue: true)  bool released, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_version, toJson: StockReservation._write_version)  int version)  $default,) {final _that = this;
switch (_that) {
case _StockReservation():
return $default(_that.allocations,_that.reservationId,_that.voucherDetailId,_that.stockBalanceId,_that.quantity,_that.consumedQuantity,_that.released,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  List<StockReservationAllocation> allocations, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_reservationId, toJson: StockReservation._write_reservationId)  int reservationId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_voucherDetailId, toJson: StockReservation._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_stockBalanceId, toJson: StockReservation._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_quantity, toJson: StockReservation._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_consumedQuantity, toJson: StockReservation._write_consumedQuantity)  int consumedQuantity, @JsonKey(required: true, disallowNullValue: true)  bool released, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_version, toJson: StockReservation._write_version)  int version)?  $default,) {final _that = this;
switch (_that) {
case _StockReservation() when $default != null:
return $default(_that.allocations,_that.reservationId,_that.voucherDetailId,_that.stockBalanceId,_that.quantity,_that.consumedQuantity,_that.released,_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _StockReservation extends StockReservation {
  const _StockReservation({@JsonKey(required: true, disallowNullValue: true) required  List<StockReservationAllocation> allocations, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_reservationId, toJson: StockReservation._write_reservationId) required this.reservationId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_voucherDetailId, toJson: StockReservation._write_voucherDetailId) required this.voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_stockBalanceId, toJson: StockReservation._write_stockBalanceId) required this.stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_quantity, toJson: StockReservation._write_quantity) required this.quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_consumedQuantity, toJson: StockReservation._write_consumedQuantity) required this.consumedQuantity, @JsonKey(required: true, disallowNullValue: true) required this.released, @JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_version, toJson: StockReservation._write_version) required this.version}): _allocations = allocations,super(allocations: allocations, reservationId: reservationId, voucherDetailId: voucherDetailId, stockBalanceId: stockBalanceId, quantity: quantity, consumedQuantity: consumedQuantity, released: released, version: version);
  

 final  List<StockReservationAllocation> _allocations;
@override@JsonKey(required: true, disallowNullValue: true) List<StockReservationAllocation> get allocations {
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allocations);
}

@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_reservationId, toJson: StockReservation._write_reservationId) final  int reservationId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_voucherDetailId, toJson: StockReservation._write_voucherDetailId) final  int voucherDetailId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_stockBalanceId, toJson: StockReservation._write_stockBalanceId) final  int stockBalanceId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_quantity, toJson: StockReservation._write_quantity) final  int quantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_consumedQuantity, toJson: StockReservation._write_consumedQuantity) final  int consumedQuantity;
@override@JsonKey(required: true, disallowNullValue: true) final  bool released;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_version, toJson: StockReservation._write_version) final  int version;

/// Create a copy of StockReservation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockReservationCopyWith<_StockReservation> get copyWith => __$StockReservationCopyWithImpl<_StockReservation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockReservation&&const DeepCollectionEquality().equals(other.allocations, _allocations)&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId)&&(identical(other.voucherDetailId, voucherDetailId) || other.voucherDetailId == voucherDetailId)&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.consumedQuantity, consumedQuantity) || other.consumedQuantity == consumedQuantity)&&(identical(other.released, released) || other.released == released)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_allocations),reservationId,voucherDetailId,stockBalanceId,quantity,consumedQuantity,released,version);
}

@override
String toString() {
    return 'StockReservation(allocations: $allocations, reservationId: $reservationId, voucherDetailId: $voucherDetailId, stockBalanceId: $stockBalanceId, quantity: $quantity, consumedQuantity: $consumedQuantity, released: $released, version: $version)';
}


}

/// @nodoc
abstract mixin class _$StockReservationCopyWith<$Res> implements $StockReservationCopyWith<$Res> {
  factory _$StockReservationCopyWith(_StockReservation value, $Res Function(_StockReservation) _then) = __$StockReservationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<StockReservationAllocation> allocations,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_reservationId, toJson: StockReservation._write_reservationId) int reservationId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_voucherDetailId, toJson: StockReservation._write_voucherDetailId) int voucherDetailId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_stockBalanceId, toJson: StockReservation._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_quantity, toJson: StockReservation._write_quantity) int quantity,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_consumedQuantity, toJson: StockReservation._write_consumedQuantity) int consumedQuantity,@JsonKey(required: true, disallowNullValue: true) bool released,@JsonKey(required: true, disallowNullValue: true, fromJson: StockReservation._read_version, toJson: StockReservation._write_version) int version
});




}
/// @nodoc
class __$StockReservationCopyWithImpl<$Res>
    implements _$StockReservationCopyWith<$Res> {
  __$StockReservationCopyWithImpl(this._self, this._then);

  final _StockReservation _self;
  final $Res Function(_StockReservation) _then;

/// Create a copy of StockReservation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allocations = null,Object? reservationId = null,Object? voucherDetailId = null,Object? stockBalanceId = null,Object? quantity = null,Object? consumedQuantity = null,Object? released = null,Object? version = null,}) {
  return _then(_StockReservation(
allocations: null == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<StockReservationAllocation>,reservationId: null == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int,voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,consumedQuantity: null == consumedQuantity ? _self.consumedQuantity : consumedQuantity // ignore: cast_nullable_to_non_nullable
as int,released: null == released ? _self.released : released // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
