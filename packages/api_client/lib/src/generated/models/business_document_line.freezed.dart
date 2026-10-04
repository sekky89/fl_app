// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_document_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessDocumentLine {

 String get documentLineId; int get lineNo; String get ownerPartyId; String get productId; PositiveDecimal get quantity;
/// Create a copy of BusinessDocumentLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessDocumentLineCopyWith<BusinessDocumentLine> get copyWith => _$BusinessDocumentLineCopyWithImpl<BusinessDocumentLine>(this as BusinessDocumentLine, _$identity);

  /// Serializes this BusinessDocumentLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BusinessDocumentLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessDocumentLine&&(identical(other.documentLineId, _this.documentLineId) || other.documentLineId == _this.documentLineId)&&(identical(other.lineNo, _this.lineNo) || other.lineNo == _this.lineNo)&&(identical(other.ownerPartyId, _this.ownerPartyId) || other.ownerPartyId == _this.ownerPartyId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BusinessDocumentLine;
  return Object.hash(runtimeType,_this.documentLineId,_this.lineNo,_this.ownerPartyId,_this.productId,_this.quantity);
}

@override
String toString() {
  final _this = this as BusinessDocumentLine;
  return 'BusinessDocumentLine(documentLineId: ${_this.documentLineId}, lineNo: ${_this.lineNo}, ownerPartyId: ${_this.ownerPartyId}, productId: ${_this.productId}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $BusinessDocumentLineCopyWith<$Res>  {
  factory $BusinessDocumentLineCopyWith(BusinessDocumentLine value, $Res Function(BusinessDocumentLine) _then) = _$BusinessDocumentLineCopyWithImpl;
@useResult
$Res call({
 String documentLineId, int lineNo, String ownerPartyId, String productId, PositiveDecimal quantity
});




}
/// @nodoc
class _$BusinessDocumentLineCopyWithImpl<$Res>
    implements $BusinessDocumentLineCopyWith<$Res> {
  _$BusinessDocumentLineCopyWithImpl(this._self, this._then);

  final BusinessDocumentLine _self;
  final $Res Function(BusinessDocumentLine) _then;

/// Create a copy of BusinessDocumentLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentLineId = null,Object? lineNo = null,Object? ownerPartyId = null,Object? productId = null,Object? quantity = null,}) {
  return _then(BusinessDocumentLine(
documentLineId: null == documentLineId ? _self.documentLineId : documentLineId // ignore: cast_nullable_to_non_nullable
as String,lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessDocumentLine].
extension BusinessDocumentLinePatterns on BusinessDocumentLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessDocumentLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessDocumentLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessDocumentLine value)  $default,){
final _that = this;
switch (_that) {
case _BusinessDocumentLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessDocumentLine value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessDocumentLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String documentLineId,  int lineNo,  String ownerPartyId,  String productId,  PositiveDecimal quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessDocumentLine() when $default != null:
return $default(_that.documentLineId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String documentLineId,  int lineNo,  String ownerPartyId,  String productId,  PositiveDecimal quantity)  $default,) {final _that = this;
switch (_that) {
case _BusinessDocumentLine():
return $default(_that.documentLineId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String documentLineId,  int lineNo,  String ownerPartyId,  String productId,  PositiveDecimal quantity)?  $default,) {final _that = this;
switch (_that) {
case _BusinessDocumentLine() when $default != null:
return $default(_that.documentLineId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessDocumentLine implements BusinessDocumentLine {
  const _BusinessDocumentLine({required this.documentLineId, required this.lineNo, required this.ownerPartyId, required this.productId, required this.quantity});
  factory _BusinessDocumentLine.fromJson(Map<String, dynamic> json) => _$BusinessDocumentLineFromJson(json);

@override final  String documentLineId;
@override final  int lineNo;
@override final  String ownerPartyId;
@override final  String productId;
@override final  PositiveDecimal quantity;

/// Create a copy of BusinessDocumentLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessDocumentLineCopyWith<_BusinessDocumentLine> get copyWith => __$BusinessDocumentLineCopyWithImpl<_BusinessDocumentLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessDocumentLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessDocumentLine&&(identical(other.documentLineId, documentLineId) || other.documentLineId == documentLineId)&&(identical(other.lineNo, lineNo) || other.lineNo == lineNo)&&(identical(other.ownerPartyId, ownerPartyId) || other.ownerPartyId == ownerPartyId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,documentLineId,lineNo,ownerPartyId,productId,quantity);
}

@override
String toString() {
    return 'BusinessDocumentLine(documentLineId: $documentLineId, lineNo: $lineNo, ownerPartyId: $ownerPartyId, productId: $productId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$BusinessDocumentLineCopyWith<$Res> implements $BusinessDocumentLineCopyWith<$Res> {
  factory _$BusinessDocumentLineCopyWith(_BusinessDocumentLine value, $Res Function(_BusinessDocumentLine) _then) = __$BusinessDocumentLineCopyWithImpl;
@override @useResult
$Res call({
 String documentLineId, int lineNo, String ownerPartyId, String productId, PositiveDecimal quantity
});




}
/// @nodoc
class __$BusinessDocumentLineCopyWithImpl<$Res>
    implements _$BusinessDocumentLineCopyWith<$Res> {
  __$BusinessDocumentLineCopyWithImpl(this._self, this._then);

  final _BusinessDocumentLine _self;
  final $Res Function(_BusinessDocumentLine) _then;

/// Create a copy of BusinessDocumentLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentLineId = null,Object? lineNo = null,Object? ownerPartyId = null,Object? productId = null,Object? quantity = null,}) {
  return _then(_BusinessDocumentLine(
documentLineId: null == documentLineId ? _self.documentLineId : documentLineId // ignore: cast_nullable_to_non_nullable
as String,lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}


}

// dart format on
