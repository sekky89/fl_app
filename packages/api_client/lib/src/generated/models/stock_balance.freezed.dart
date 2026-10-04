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

 String get ownerPartyId; String get productId; String? get lotId; String get locationId; Decimal get quantity; int get asOfPostingSequence;
/// Create a copy of StockBalance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockBalanceCopyWith<StockBalance> get copyWith => _$StockBalanceCopyWithImpl<StockBalance>(this as StockBalance, _$identity);

  /// Serializes this StockBalance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StockBalance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockBalance&&(identical(other.ownerPartyId, _this.ownerPartyId) || other.ownerPartyId == _this.ownerPartyId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.asOfPostingSequence, _this.asOfPostingSequence) || other.asOfPostingSequence == _this.asOfPostingSequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StockBalance;
  return Object.hash(runtimeType,_this.ownerPartyId,_this.productId,_this.lotId,_this.locationId,_this.quantity,_this.asOfPostingSequence);
}

@override
String toString() {
  final _this = this as StockBalance;
  return 'StockBalance(ownerPartyId: ${_this.ownerPartyId}, productId: ${_this.productId}, lotId: ${_this.lotId}, locationId: ${_this.locationId}, quantity: ${_this.quantity}, asOfPostingSequence: ${_this.asOfPostingSequence})';
}


}

/// @nodoc
abstract mixin class $StockBalanceCopyWith<$Res>  {
  factory $StockBalanceCopyWith(StockBalance value, $Res Function(StockBalance) _then) = _$StockBalanceCopyWithImpl;
@useResult
$Res call({
 String ownerPartyId, String productId, String? lotId, String locationId, Decimal quantity, int asOfPostingSequence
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
@pragma('vm:prefer-inline') @override $Res call({Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? locationId = null,Object? quantity = null,Object? asOfPostingSequence = null,}) {
  return _then(StockBalance(
ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,asOfPostingSequence: null == asOfPostingSequence ? _self.asOfPostingSequence : asOfPostingSequence // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ownerPartyId,  String productId,  String? lotId,  String locationId,  Decimal quantity,  int asOfPostingSequence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockBalance() when $default != null:
return $default(_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.quantity,_that.asOfPostingSequence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ownerPartyId,  String productId,  String? lotId,  String locationId,  Decimal quantity,  int asOfPostingSequence)  $default,) {final _that = this;
switch (_that) {
case _StockBalance():
return $default(_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.quantity,_that.asOfPostingSequence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ownerPartyId,  String productId,  String? lotId,  String locationId,  Decimal quantity,  int asOfPostingSequence)?  $default,) {final _that = this;
switch (_that) {
case _StockBalance() when $default != null:
return $default(_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.quantity,_that.asOfPostingSequence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockBalance implements StockBalance {
  const _StockBalance({required this.ownerPartyId, required this.productId, required this.lotId, required this.locationId, required this.quantity, required this.asOfPostingSequence});
  factory _StockBalance.fromJson(Map<String, dynamic> json) => _$StockBalanceFromJson(json);

@override final  String ownerPartyId;
@override final  String productId;
@override final  String? lotId;
@override final  String locationId;
@override final  Decimal quantity;
@override final  int asOfPostingSequence;

/// Create a copy of StockBalance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockBalanceCopyWith<_StockBalance> get copyWith => __$StockBalanceCopyWithImpl<_StockBalance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockBalanceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockBalance&&(identical(other.ownerPartyId, ownerPartyId) || other.ownerPartyId == ownerPartyId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.asOfPostingSequence, asOfPostingSequence) || other.asOfPostingSequence == asOfPostingSequence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ownerPartyId,productId,lotId,locationId,quantity,asOfPostingSequence);
}

@override
String toString() {
    return 'StockBalance(ownerPartyId: $ownerPartyId, productId: $productId, lotId: $lotId, locationId: $locationId, quantity: $quantity, asOfPostingSequence: $asOfPostingSequence)';
}


}

/// @nodoc
abstract mixin class _$StockBalanceCopyWith<$Res> implements $StockBalanceCopyWith<$Res> {
  factory _$StockBalanceCopyWith(_StockBalance value, $Res Function(_StockBalance) _then) = __$StockBalanceCopyWithImpl;
@override @useResult
$Res call({
 String ownerPartyId, String productId, String? lotId, String locationId, Decimal quantity, int asOfPostingSequence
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
@override @pragma('vm:prefer-inline') $Res call({Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? locationId = null,Object? quantity = null,Object? asOfPostingSequence = null,}) {
  return _then(_StockBalance(
ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as Decimal,asOfPostingSequence: null == asOfPostingSequence ? _self.asOfPostingSequence : asOfPostingSequence // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
