// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_posting_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockPostingLine {

 int get lineNo; StockPostingLineAccountKind get accountKind; String get ownerPartyId; String get productId; String? get lotId; String? get locationId; SignedDecimal get quantityDelta;
/// Create a copy of StockPostingLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockPostingLineCopyWith<StockPostingLine> get copyWith => _$StockPostingLineCopyWithImpl<StockPostingLine>(this as StockPostingLine, _$identity);

  /// Serializes this StockPostingLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StockPostingLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockPostingLine&&(identical(other.lineNo, _this.lineNo) || other.lineNo == _this.lineNo)&&(identical(other.accountKind, _this.accountKind) || other.accountKind == _this.accountKind)&&(identical(other.ownerPartyId, _this.ownerPartyId) || other.ownerPartyId == _this.ownerPartyId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.quantityDelta, _this.quantityDelta) || other.quantityDelta == _this.quantityDelta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StockPostingLine;
  return Object.hash(runtimeType,_this.lineNo,_this.accountKind,_this.ownerPartyId,_this.productId,_this.lotId,_this.locationId,_this.quantityDelta);
}

@override
String toString() {
  final _this = this as StockPostingLine;
  return 'StockPostingLine(lineNo: ${_this.lineNo}, accountKind: ${_this.accountKind}, ownerPartyId: ${_this.ownerPartyId}, productId: ${_this.productId}, lotId: ${_this.lotId}, locationId: ${_this.locationId}, quantityDelta: ${_this.quantityDelta})';
}


}

/// @nodoc
abstract mixin class $StockPostingLineCopyWith<$Res>  {
  factory $StockPostingLineCopyWith(StockPostingLine value, $Res Function(StockPostingLine) _then) = _$StockPostingLineCopyWithImpl;
@useResult
$Res call({
 int lineNo, StockPostingLineAccountKind accountKind, String ownerPartyId, String productId, String? lotId, String? locationId, SignedDecimal quantityDelta
});




}
/// @nodoc
class _$StockPostingLineCopyWithImpl<$Res>
    implements $StockPostingLineCopyWith<$Res> {
  _$StockPostingLineCopyWithImpl(this._self, this._then);

  final StockPostingLine _self;
  final $Res Function(StockPostingLine) _then;

/// Create a copy of StockPostingLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lineNo = null,Object? accountKind = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? locationId = freezed,Object? quantityDelta = null,}) {
  return _then(StockPostingLine(
lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,accountKind: null == accountKind ? _self.accountKind : accountKind // ignore: cast_nullable_to_non_nullable
as StockPostingLineAccountKind,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,quantityDelta: null == quantityDelta ? _self.quantityDelta : quantityDelta // ignore: cast_nullable_to_non_nullable
as SignedDecimal,
  ));
}

}


/// Adds pattern-matching-related methods to [StockPostingLine].
extension StockPostingLinePatterns on StockPostingLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockPostingLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockPostingLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockPostingLine value)  $default,){
final _that = this;
switch (_that) {
case _StockPostingLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockPostingLine value)?  $default,){
final _that = this;
switch (_that) {
case _StockPostingLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int lineNo,  StockPostingLineAccountKind accountKind,  String ownerPartyId,  String productId,  String? lotId,  String? locationId,  SignedDecimal quantityDelta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockPostingLine() when $default != null:
return $default(_that.lineNo,_that.accountKind,_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.quantityDelta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int lineNo,  StockPostingLineAccountKind accountKind,  String ownerPartyId,  String productId,  String? lotId,  String? locationId,  SignedDecimal quantityDelta)  $default,) {final _that = this;
switch (_that) {
case _StockPostingLine():
return $default(_that.lineNo,_that.accountKind,_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.quantityDelta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int lineNo,  StockPostingLineAccountKind accountKind,  String ownerPartyId,  String productId,  String? lotId,  String? locationId,  SignedDecimal quantityDelta)?  $default,) {final _that = this;
switch (_that) {
case _StockPostingLine() when $default != null:
return $default(_that.lineNo,_that.accountKind,_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.quantityDelta);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockPostingLine implements StockPostingLine {
  const _StockPostingLine({required this.lineNo, required this.accountKind, required this.ownerPartyId, required this.productId, required this.lotId, required this.locationId, required this.quantityDelta});
  factory _StockPostingLine.fromJson(Map<String, dynamic> json) => _$StockPostingLineFromJson(json);

@override final  int lineNo;
@override final  StockPostingLineAccountKind accountKind;
@override final  String ownerPartyId;
@override final  String productId;
@override final  String? lotId;
@override final  String? locationId;
@override final  SignedDecimal quantityDelta;

/// Create a copy of StockPostingLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockPostingLineCopyWith<_StockPostingLine> get copyWith => __$StockPostingLineCopyWithImpl<_StockPostingLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockPostingLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockPostingLine&&(identical(other.lineNo, lineNo) || other.lineNo == lineNo)&&(identical(other.accountKind, accountKind) || other.accountKind == accountKind)&&(identical(other.ownerPartyId, ownerPartyId) || other.ownerPartyId == ownerPartyId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.quantityDelta, quantityDelta) || other.quantityDelta == quantityDelta));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lineNo,accountKind,ownerPartyId,productId,lotId,locationId,quantityDelta);
}

@override
String toString() {
    return 'StockPostingLine(lineNo: $lineNo, accountKind: $accountKind, ownerPartyId: $ownerPartyId, productId: $productId, lotId: $lotId, locationId: $locationId, quantityDelta: $quantityDelta)';
}


}

/// @nodoc
abstract mixin class _$StockPostingLineCopyWith<$Res> implements $StockPostingLineCopyWith<$Res> {
  factory _$StockPostingLineCopyWith(_StockPostingLine value, $Res Function(_StockPostingLine) _then) = __$StockPostingLineCopyWithImpl;
@override @useResult
$Res call({
 int lineNo, StockPostingLineAccountKind accountKind, String ownerPartyId, String productId, String? lotId, String? locationId, SignedDecimal quantityDelta
});




}
/// @nodoc
class __$StockPostingLineCopyWithImpl<$Res>
    implements _$StockPostingLineCopyWith<$Res> {
  __$StockPostingLineCopyWithImpl(this._self, this._then);

  final _StockPostingLine _self;
  final $Res Function(_StockPostingLine) _then;

/// Create a copy of StockPostingLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lineNo = null,Object? accountKind = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? locationId = freezed,Object? quantityDelta = null,}) {
  return _then(_StockPostingLine(
lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,accountKind: null == accountKind ? _self.accountKind : accountKind // ignore: cast_nullable_to_non_nullable
as StockPostingLineAccountKind,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,locationId: freezed == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String?,quantityDelta: null == quantityDelta ? _self.quantityDelta : quantityDelta // ignore: cast_nullable_to_non_nullable
as SignedDecimal,
  ));
}


}

// dart format on
