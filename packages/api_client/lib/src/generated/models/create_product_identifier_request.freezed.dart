// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_product_identifier_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateProductIdentifierRequest {

 String get productId; String get scheme; String get code; String? get scopePartyId;
/// Create a copy of CreateProductIdentifierRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateProductIdentifierRequestCopyWith<CreateProductIdentifierRequest> get copyWith => _$CreateProductIdentifierRequestCopyWithImpl<CreateProductIdentifierRequest>(this as CreateProductIdentifierRequest, _$identity);

  /// Serializes this CreateProductIdentifierRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateProductIdentifierRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateProductIdentifierRequest&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.scheme, _this.scheme) || other.scheme == _this.scheme)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.scopePartyId, _this.scopePartyId) || other.scopePartyId == _this.scopePartyId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateProductIdentifierRequest;
  return Object.hash(runtimeType,_this.productId,_this.scheme,_this.code,_this.scopePartyId);
}

@override
String toString() {
  final _this = this as CreateProductIdentifierRequest;
  return 'CreateProductIdentifierRequest(productId: ${_this.productId}, scheme: ${_this.scheme}, code: ${_this.code}, scopePartyId: ${_this.scopePartyId})';
}


}

/// @nodoc
abstract mixin class $CreateProductIdentifierRequestCopyWith<$Res>  {
  factory $CreateProductIdentifierRequestCopyWith(CreateProductIdentifierRequest value, $Res Function(CreateProductIdentifierRequest) _then) = _$CreateProductIdentifierRequestCopyWithImpl;
@useResult
$Res call({
 String productId, String scheme, String code, String? scopePartyId
});




}
/// @nodoc
class _$CreateProductIdentifierRequestCopyWithImpl<$Res>
    implements $CreateProductIdentifierRequestCopyWith<$Res> {
  _$CreateProductIdentifierRequestCopyWithImpl(this._self, this._then);

  final CreateProductIdentifierRequest _self;
  final $Res Function(CreateProductIdentifierRequest) _then;

/// Create a copy of CreateProductIdentifierRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? scheme = null,Object? code = null,Object? scopePartyId = freezed,}) {
  return _then(CreateProductIdentifierRequest(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,scheme: null == scheme ? _self.scheme : scheme // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,scopePartyId: freezed == scopePartyId ? _self.scopePartyId : scopePartyId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateProductIdentifierRequest].
extension CreateProductIdentifierRequestPatterns on CreateProductIdentifierRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateProductIdentifierRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateProductIdentifierRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateProductIdentifierRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateProductIdentifierRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateProductIdentifierRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateProductIdentifierRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String scheme,  String code,  String? scopePartyId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateProductIdentifierRequest() when $default != null:
return $default(_that.productId,_that.scheme,_that.code,_that.scopePartyId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String scheme,  String code,  String? scopePartyId)  $default,) {final _that = this;
switch (_that) {
case _CreateProductIdentifierRequest():
return $default(_that.productId,_that.scheme,_that.code,_that.scopePartyId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String scheme,  String code,  String? scopePartyId)?  $default,) {final _that = this;
switch (_that) {
case _CreateProductIdentifierRequest() when $default != null:
return $default(_that.productId,_that.scheme,_that.code,_that.scopePartyId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateProductIdentifierRequest implements CreateProductIdentifierRequest {
  const _CreateProductIdentifierRequest({required this.productId, required this.scheme, required this.code, this.scopePartyId});
  factory _CreateProductIdentifierRequest.fromJson(Map<String, dynamic> json) => _$CreateProductIdentifierRequestFromJson(json);

@override final  String productId;
@override final  String scheme;
@override final  String code;
@override final  String? scopePartyId;

/// Create a copy of CreateProductIdentifierRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateProductIdentifierRequestCopyWith<_CreateProductIdentifierRequest> get copyWith => __$CreateProductIdentifierRequestCopyWithImpl<_CreateProductIdentifierRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateProductIdentifierRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateProductIdentifierRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.scheme, scheme) || other.scheme == scheme)&&(identical(other.code, code) || other.code == code)&&(identical(other.scopePartyId, scopePartyId) || other.scopePartyId == scopePartyId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,scheme,code,scopePartyId);
}

@override
String toString() {
    return 'CreateProductIdentifierRequest(productId: $productId, scheme: $scheme, code: $code, scopePartyId: $scopePartyId)';
}


}

/// @nodoc
abstract mixin class _$CreateProductIdentifierRequestCopyWith<$Res> implements $CreateProductIdentifierRequestCopyWith<$Res> {
  factory _$CreateProductIdentifierRequestCopyWith(_CreateProductIdentifierRequest value, $Res Function(_CreateProductIdentifierRequest) _then) = __$CreateProductIdentifierRequestCopyWithImpl;
@override @useResult
$Res call({
 String productId, String scheme, String code, String? scopePartyId
});




}
/// @nodoc
class __$CreateProductIdentifierRequestCopyWithImpl<$Res>
    implements _$CreateProductIdentifierRequestCopyWith<$Res> {
  __$CreateProductIdentifierRequestCopyWithImpl(this._self, this._then);

  final _CreateProductIdentifierRequest _self;
  final $Res Function(_CreateProductIdentifierRequest) _then;

/// Create a copy of CreateProductIdentifierRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? scheme = null,Object? code = null,Object? scopePartyId = freezed,}) {
  return _then(_CreateProductIdentifierRequest(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,scheme: null == scheme ? _self.scheme : scheme // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,scopePartyId: freezed == scopePartyId ? _self.scopePartyId : scopePartyId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
