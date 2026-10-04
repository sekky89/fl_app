// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_count_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InventoryCountLine {

 String get countLineId; String get ownerPartyId; String get productId; String? get lotId; String get locationId; NonnegativeDecimal get countedQuantity; int get baselinePostingSequence; Decimal get baselineQuantity; int get version;
/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryCountLineCopyWith<InventoryCountLine> get copyWith => _$InventoryCountLineCopyWithImpl<InventoryCountLine>(this as InventoryCountLine, _$identity);

  /// Serializes this InventoryCountLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InventoryCountLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryCountLine&&(identical(other.countLineId, _this.countLineId) || other.countLineId == _this.countLineId)&&(identical(other.ownerPartyId, _this.ownerPartyId) || other.ownerPartyId == _this.ownerPartyId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.countedQuantity, _this.countedQuantity) || other.countedQuantity == _this.countedQuantity)&&(identical(other.baselinePostingSequence, _this.baselinePostingSequence) || other.baselinePostingSequence == _this.baselinePostingSequence)&&(identical(other.baselineQuantity, _this.baselineQuantity) || other.baselineQuantity == _this.baselineQuantity)&&(identical(other.version, _this.version) || other.version == _this.version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InventoryCountLine;
  return Object.hash(runtimeType,_this.countLineId,_this.ownerPartyId,_this.productId,_this.lotId,_this.locationId,_this.countedQuantity,_this.baselinePostingSequence,_this.baselineQuantity,_this.version);
}

@override
String toString() {
  final _this = this as InventoryCountLine;
  return 'InventoryCountLine(countLineId: ${_this.countLineId}, ownerPartyId: ${_this.ownerPartyId}, productId: ${_this.productId}, lotId: ${_this.lotId}, locationId: ${_this.locationId}, countedQuantity: ${_this.countedQuantity}, baselinePostingSequence: ${_this.baselinePostingSequence}, baselineQuantity: ${_this.baselineQuantity}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $InventoryCountLineCopyWith<$Res>  {
  factory $InventoryCountLineCopyWith(InventoryCountLine value, $Res Function(InventoryCountLine) _then) = _$InventoryCountLineCopyWithImpl;
@useResult
$Res call({
 String countLineId, String ownerPartyId, String productId, String? lotId, String locationId, NonnegativeDecimal countedQuantity, int baselinePostingSequence, Decimal baselineQuantity, int version
});




}
/// @nodoc
class _$InventoryCountLineCopyWithImpl<$Res>
    implements $InventoryCountLineCopyWith<$Res> {
  _$InventoryCountLineCopyWithImpl(this._self, this._then);

  final InventoryCountLine _self;
  final $Res Function(InventoryCountLine) _then;

/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? countLineId = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? locationId = null,Object? countedQuantity = null,Object? baselinePostingSequence = null,Object? baselineQuantity = null,Object? version = null,}) {
  return _then(InventoryCountLine(
countLineId: null == countLineId ? _self.countLineId : countLineId // ignore: cast_nullable_to_non_nullable
as String,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,countedQuantity: null == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as NonnegativeDecimal,baselinePostingSequence: null == baselinePostingSequence ? _self.baselinePostingSequence : baselinePostingSequence // ignore: cast_nullable_to_non_nullable
as int,baselineQuantity: null == baselineQuantity ? _self.baselineQuantity : baselineQuantity // ignore: cast_nullable_to_non_nullable
as Decimal,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryCountLine].
extension InventoryCountLinePatterns on InventoryCountLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryCountLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryCountLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryCountLine value)  $default,){
final _that = this;
switch (_that) {
case _InventoryCountLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryCountLine value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryCountLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String countLineId,  String ownerPartyId,  String productId,  String? lotId,  String locationId,  NonnegativeDecimal countedQuantity,  int baselinePostingSequence,  Decimal baselineQuantity,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryCountLine() when $default != null:
return $default(_that.countLineId,_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.countedQuantity,_that.baselinePostingSequence,_that.baselineQuantity,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String countLineId,  String ownerPartyId,  String productId,  String? lotId,  String locationId,  NonnegativeDecimal countedQuantity,  int baselinePostingSequence,  Decimal baselineQuantity,  int version)  $default,) {final _that = this;
switch (_that) {
case _InventoryCountLine():
return $default(_that.countLineId,_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.countedQuantity,_that.baselinePostingSequence,_that.baselineQuantity,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String countLineId,  String ownerPartyId,  String productId,  String? lotId,  String locationId,  NonnegativeDecimal countedQuantity,  int baselinePostingSequence,  Decimal baselineQuantity,  int version)?  $default,) {final _that = this;
switch (_that) {
case _InventoryCountLine() when $default != null:
return $default(_that.countLineId,_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.countedQuantity,_that.baselinePostingSequence,_that.baselineQuantity,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InventoryCountLine implements InventoryCountLine {
  const _InventoryCountLine({required this.countLineId, required this.ownerPartyId, required this.productId, required this.lotId, required this.locationId, required this.countedQuantity, required this.baselinePostingSequence, required this.baselineQuantity, required this.version});
  factory _InventoryCountLine.fromJson(Map<String, dynamic> json) => _$InventoryCountLineFromJson(json);

@override final  String countLineId;
@override final  String ownerPartyId;
@override final  String productId;
@override final  String? lotId;
@override final  String locationId;
@override final  NonnegativeDecimal countedQuantity;
@override final  int baselinePostingSequence;
@override final  Decimal baselineQuantity;
@override final  int version;

/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryCountLineCopyWith<_InventoryCountLine> get copyWith => __$InventoryCountLineCopyWithImpl<_InventoryCountLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InventoryCountLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryCountLine&&(identical(other.countLineId, countLineId) || other.countLineId == countLineId)&&(identical(other.ownerPartyId, ownerPartyId) || other.ownerPartyId == ownerPartyId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.countedQuantity, countedQuantity) || other.countedQuantity == countedQuantity)&&(identical(other.baselinePostingSequence, baselinePostingSequence) || other.baselinePostingSequence == baselinePostingSequence)&&(identical(other.baselineQuantity, baselineQuantity) || other.baselineQuantity == baselineQuantity)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,countLineId,ownerPartyId,productId,lotId,locationId,countedQuantity,baselinePostingSequence,baselineQuantity,version);
}

@override
String toString() {
    return 'InventoryCountLine(countLineId: $countLineId, ownerPartyId: $ownerPartyId, productId: $productId, lotId: $lotId, locationId: $locationId, countedQuantity: $countedQuantity, baselinePostingSequence: $baselinePostingSequence, baselineQuantity: $baselineQuantity, version: $version)';
}


}

/// @nodoc
abstract mixin class _$InventoryCountLineCopyWith<$Res> implements $InventoryCountLineCopyWith<$Res> {
  factory _$InventoryCountLineCopyWith(_InventoryCountLine value, $Res Function(_InventoryCountLine) _then) = __$InventoryCountLineCopyWithImpl;
@override @useResult
$Res call({
 String countLineId, String ownerPartyId, String productId, String? lotId, String locationId, NonnegativeDecimal countedQuantity, int baselinePostingSequence, Decimal baselineQuantity, int version
});




}
/// @nodoc
class __$InventoryCountLineCopyWithImpl<$Res>
    implements _$InventoryCountLineCopyWith<$Res> {
  __$InventoryCountLineCopyWithImpl(this._self, this._then);

  final _InventoryCountLine _self;
  final $Res Function(_InventoryCountLine) _then;

/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? countLineId = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? locationId = null,Object? countedQuantity = null,Object? baselinePostingSequence = null,Object? baselineQuantity = null,Object? version = null,}) {
  return _then(_InventoryCountLine(
countLineId: null == countLineId ? _self.countLineId : countLineId // ignore: cast_nullable_to_non_nullable
as String,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,countedQuantity: null == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as NonnegativeDecimal,baselinePostingSequence: null == baselinePostingSequence ? _self.baselinePostingSequence : baselinePostingSequence // ignore: cast_nullable_to_non_nullable
as int,baselineQuantity: null == baselineQuantity ? _self.baselineQuantity : baselineQuantity // ignore: cast_nullable_to_non_nullable
as Decimal,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
