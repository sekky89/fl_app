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

 List<StockReservationAllocation> get allocations; int get reservationId; int get voucherDetailId; int get stockBalanceId; int get quantity; int get consumedQuantity; bool get released; int get version;
/// Create a copy of StockReservation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockReservationCopyWith<StockReservation> get copyWith => _$StockReservationCopyWithImpl<StockReservation>(this as StockReservation, _$identity);

  /// Serializes this StockReservation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StockReservation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockReservation&&const DeepCollectionEquality().equals(other.allocations, _this.allocations)&&(identical(other.reservationId, _this.reservationId) || other.reservationId == _this.reservationId)&&(identical(other.voucherDetailId, _this.voucherDetailId) || other.voucherDetailId == _this.voucherDetailId)&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.consumedQuantity, _this.consumedQuantity) || other.consumedQuantity == _this.consumedQuantity)&&(identical(other.released, _this.released) || other.released == _this.released)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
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
 List<StockReservationAllocation> allocations, int reservationId, int voucherDetailId, int stockBalanceId, int quantity, int consumedQuantity, bool released, int version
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StockReservationAllocation> allocations,  int reservationId,  int voucherDetailId,  int stockBalanceId,  int quantity,  int consumedQuantity,  bool released,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StockReservationAllocation> allocations,  int reservationId,  int voucherDetailId,  int stockBalanceId,  int quantity,  int consumedQuantity,  bool released,  int version)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StockReservationAllocation> allocations,  int reservationId,  int voucherDetailId,  int stockBalanceId,  int quantity,  int consumedQuantity,  bool released,  int version)?  $default,) {final _that = this;
switch (_that) {
case _StockReservation() when $default != null:
return $default(_that.allocations,_that.reservationId,_that.voucherDetailId,_that.stockBalanceId,_that.quantity,_that.consumedQuantity,_that.released,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockReservation implements StockReservation {
  const _StockReservation({required  List<StockReservationAllocation> allocations, required this.reservationId, required this.voucherDetailId, required this.stockBalanceId, required this.quantity, required this.consumedQuantity, required this.released, required this.version}): _allocations = allocations;
  factory _StockReservation.fromJson(Map<String, dynamic> json) => _$StockReservationFromJson(json);

 final  List<StockReservationAllocation> _allocations;
@override List<StockReservationAllocation> get allocations {
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allocations);
}

@override final  int reservationId;
@override final  int voucherDetailId;
@override final  int stockBalanceId;
@override final  int quantity;
@override final  int consumedQuantity;
@override final  bool released;
@override final  int version;

/// Create a copy of StockReservation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockReservationCopyWith<_StockReservation> get copyWith => __$StockReservationCopyWithImpl<_StockReservation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockReservationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockReservation&&const DeepCollectionEquality().equals(other.allocations, _allocations)&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId)&&(identical(other.voucherDetailId, voucherDetailId) || other.voucherDetailId == voucherDetailId)&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.consumedQuantity, consumedQuantity) || other.consumedQuantity == consumedQuantity)&&(identical(other.released, released) || other.released == released)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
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
 List<StockReservationAllocation> allocations, int reservationId, int voucherDetailId, int stockBalanceId, int quantity, int consumedQuantity, bool released, int version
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
