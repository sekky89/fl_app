// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_identifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductIdentifier {

 String get productIdentifierId; String get productId; String get scheme; String get code; String? get scopePartyId;
/// Create a copy of ProductIdentifier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductIdentifierCopyWith<ProductIdentifier> get copyWith => _$ProductIdentifierCopyWithImpl<ProductIdentifier>(this as ProductIdentifier, _$identity);

  /// Serializes this ProductIdentifier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductIdentifier;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductIdentifier&&(identical(other.productIdentifierId, _this.productIdentifierId) || other.productIdentifierId == _this.productIdentifierId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.scheme, _this.scheme) || other.scheme == _this.scheme)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.scopePartyId, _this.scopePartyId) || other.scopePartyId == _this.scopePartyId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductIdentifier;
  return Object.hash(runtimeType,_this.productIdentifierId,_this.productId,_this.scheme,_this.code,_this.scopePartyId);
}

@override
String toString() {
  final _this = this as ProductIdentifier;
  return 'ProductIdentifier(productIdentifierId: ${_this.productIdentifierId}, productId: ${_this.productId}, scheme: ${_this.scheme}, code: ${_this.code}, scopePartyId: ${_this.scopePartyId})';
}


}

/// @nodoc
abstract mixin class $ProductIdentifierCopyWith<$Res>  {
  factory $ProductIdentifierCopyWith(ProductIdentifier value, $Res Function(ProductIdentifier) _then) = _$ProductIdentifierCopyWithImpl;
@useResult
$Res call({
 String productIdentifierId, String productId, String scheme, String code, String? scopePartyId
});




}
/// @nodoc
class _$ProductIdentifierCopyWithImpl<$Res>
    implements $ProductIdentifierCopyWith<$Res> {
  _$ProductIdentifierCopyWithImpl(this._self, this._then);

  final ProductIdentifier _self;
  final $Res Function(ProductIdentifier) _then;

/// Create a copy of ProductIdentifier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productIdentifierId = null,Object? productId = null,Object? scheme = null,Object? code = null,Object? scopePartyId = freezed,}) {
  return _then(ProductIdentifier(
productIdentifierId: null == productIdentifierId ? _self.productIdentifierId : productIdentifierId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,scheme: null == scheme ? _self.scheme : scheme // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,scopePartyId: freezed == scopePartyId ? _self.scopePartyId : scopePartyId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductIdentifier].
extension ProductIdentifierPatterns on ProductIdentifier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductIdentifier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductIdentifier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductIdentifier value)  $default,){
final _that = this;
switch (_that) {
case _ProductIdentifier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductIdentifier value)?  $default,){
final _that = this;
switch (_that) {
case _ProductIdentifier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productIdentifierId,  String productId,  String scheme,  String code,  String? scopePartyId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductIdentifier() when $default != null:
return $default(_that.productIdentifierId,_that.productId,_that.scheme,_that.code,_that.scopePartyId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productIdentifierId,  String productId,  String scheme,  String code,  String? scopePartyId)  $default,) {final _that = this;
switch (_that) {
case _ProductIdentifier():
return $default(_that.productIdentifierId,_that.productId,_that.scheme,_that.code,_that.scopePartyId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productIdentifierId,  String productId,  String scheme,  String code,  String? scopePartyId)?  $default,) {final _that = this;
switch (_that) {
case _ProductIdentifier() when $default != null:
return $default(_that.productIdentifierId,_that.productId,_that.scheme,_that.code,_that.scopePartyId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductIdentifier implements ProductIdentifier {
  const _ProductIdentifier({required this.productIdentifierId, required this.productId, required this.scheme, required this.code, required this.scopePartyId});
  factory _ProductIdentifier.fromJson(Map<String, dynamic> json) => _$ProductIdentifierFromJson(json);

@override final  String productIdentifierId;
@override final  String productId;
@override final  String scheme;
@override final  String code;
@override final  String? scopePartyId;

/// Create a copy of ProductIdentifier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductIdentifierCopyWith<_ProductIdentifier> get copyWith => __$ProductIdentifierCopyWithImpl<_ProductIdentifier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductIdentifierToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductIdentifier&&(identical(other.productIdentifierId, productIdentifierId) || other.productIdentifierId == productIdentifierId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.scheme, scheme) || other.scheme == scheme)&&(identical(other.code, code) || other.code == code)&&(identical(other.scopePartyId, scopePartyId) || other.scopePartyId == scopePartyId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productIdentifierId,productId,scheme,code,scopePartyId);
}

@override
String toString() {
    return 'ProductIdentifier(productIdentifierId: $productIdentifierId, productId: $productId, scheme: $scheme, code: $code, scopePartyId: $scopePartyId)';
}


}

/// @nodoc
abstract mixin class _$ProductIdentifierCopyWith<$Res> implements $ProductIdentifierCopyWith<$Res> {
  factory _$ProductIdentifierCopyWith(_ProductIdentifier value, $Res Function(_ProductIdentifier) _then) = __$ProductIdentifierCopyWithImpl;
@override @useResult
$Res call({
 String productIdentifierId, String productId, String scheme, String code, String? scopePartyId
});




}
/// @nodoc
class __$ProductIdentifierCopyWithImpl<$Res>
    implements _$ProductIdentifierCopyWith<$Res> {
  __$ProductIdentifierCopyWithImpl(this._self, this._then);

  final _ProductIdentifier _self;
  final $Res Function(_ProductIdentifier) _then;

/// Create a copy of ProductIdentifier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productIdentifierId = null,Object? productId = null,Object? scheme = null,Object? code = null,Object? scopePartyId = freezed,}) {
  return _then(_ProductIdentifier(
productIdentifierId: null == productIdentifierId ? _self.productIdentifierId : productIdentifierId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,scheme: null == scheme ? _self.scheme : scheme // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,scopePartyId: freezed == scopePartyId ? _self.scopePartyId : scopePartyId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
