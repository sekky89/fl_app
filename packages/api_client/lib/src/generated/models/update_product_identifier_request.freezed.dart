// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_product_identifier_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateProductIdentifierRequest {

 String? get productId; String? get scheme; String? get code; String? get scopePartyId;
/// Create a copy of UpdateProductIdentifierRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProductIdentifierRequestCopyWith<UpdateProductIdentifierRequest> get copyWith => _$UpdateProductIdentifierRequestCopyWithImpl<UpdateProductIdentifierRequest>(this as UpdateProductIdentifierRequest, _$identity);

  /// Serializes this UpdateProductIdentifierRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateProductIdentifierRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductIdentifierRequest&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.scheme, _this.scheme) || other.scheme == _this.scheme)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.scopePartyId, _this.scopePartyId) || other.scopePartyId == _this.scopePartyId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateProductIdentifierRequest;
  return Object.hash(runtimeType,_this.productId,_this.scheme,_this.code,_this.scopePartyId);
}

@override
String toString() {
  final _this = this as UpdateProductIdentifierRequest;
  return 'UpdateProductIdentifierRequest(productId: ${_this.productId}, scheme: ${_this.scheme}, code: ${_this.code}, scopePartyId: ${_this.scopePartyId})';
}


}

/// @nodoc
abstract mixin class $UpdateProductIdentifierRequestCopyWith<$Res>  {
  factory $UpdateProductIdentifierRequestCopyWith(UpdateProductIdentifierRequest value, $Res Function(UpdateProductIdentifierRequest) _then) = _$UpdateProductIdentifierRequestCopyWithImpl;
@useResult
$Res call({
 String? productId, String? scheme, String? code, String? scopePartyId
});




}
/// @nodoc
class _$UpdateProductIdentifierRequestCopyWithImpl<$Res>
    implements $UpdateProductIdentifierRequestCopyWith<$Res> {
  _$UpdateProductIdentifierRequestCopyWithImpl(this._self, this._then);

  final UpdateProductIdentifierRequest _self;
  final $Res Function(UpdateProductIdentifierRequest) _then;

/// Create a copy of UpdateProductIdentifierRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = freezed,Object? scheme = freezed,Object? code = freezed,Object? scopePartyId = freezed,}) {
  return _then(UpdateProductIdentifierRequest(
productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,scheme: freezed == scheme ? _self.scheme : scheme // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,scopePartyId: freezed == scopePartyId ? _self.scopePartyId : scopePartyId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateProductIdentifierRequest].
extension UpdateProductIdentifierRequestPatterns on UpdateProductIdentifierRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateProductIdentifierRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProductIdentifierRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateProductIdentifierRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateProductIdentifierRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateProductIdentifierRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateProductIdentifierRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? productId,  String? scheme,  String? code,  String? scopePartyId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProductIdentifierRequest() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? productId,  String? scheme,  String? code,  String? scopePartyId)  $default,) {final _that = this;
switch (_that) {
case _UpdateProductIdentifierRequest():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? productId,  String? scheme,  String? code,  String? scopePartyId)?  $default,) {final _that = this;
switch (_that) {
case _UpdateProductIdentifierRequest() when $default != null:
return $default(_that.productId,_that.scheme,_that.code,_that.scopePartyId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateProductIdentifierRequest implements UpdateProductIdentifierRequest {
  const _UpdateProductIdentifierRequest({this.productId, this.scheme, this.code, this.scopePartyId});
  factory _UpdateProductIdentifierRequest.fromJson(Map<String, dynamic> json) => _$UpdateProductIdentifierRequestFromJson(json);

@override final  String? productId;
@override final  String? scheme;
@override final  String? code;
@override final  String? scopePartyId;

/// Create a copy of UpdateProductIdentifierRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProductIdentifierRequestCopyWith<_UpdateProductIdentifierRequest> get copyWith => __$UpdateProductIdentifierRequestCopyWithImpl<_UpdateProductIdentifierRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateProductIdentifierRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductIdentifierRequest&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.scheme, scheme) || other.scheme == scheme)&&(identical(other.code, code) || other.code == code)&&(identical(other.scopePartyId, scopePartyId) || other.scopePartyId == scopePartyId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productId,scheme,code,scopePartyId);
}

@override
String toString() {
    return 'UpdateProductIdentifierRequest(productId: $productId, scheme: $scheme, code: $code, scopePartyId: $scopePartyId)';
}


}

/// @nodoc
abstract mixin class _$UpdateProductIdentifierRequestCopyWith<$Res> implements $UpdateProductIdentifierRequestCopyWith<$Res> {
  factory _$UpdateProductIdentifierRequestCopyWith(_UpdateProductIdentifierRequest value, $Res Function(_UpdateProductIdentifierRequest) _then) = __$UpdateProductIdentifierRequestCopyWithImpl;
@override @useResult
$Res call({
 String? productId, String? scheme, String? code, String? scopePartyId
});




}
/// @nodoc
class __$UpdateProductIdentifierRequestCopyWithImpl<$Res>
    implements _$UpdateProductIdentifierRequestCopyWith<$Res> {
  __$UpdateProductIdentifierRequestCopyWithImpl(this._self, this._then);

  final _UpdateProductIdentifierRequest _self;
  final $Res Function(_UpdateProductIdentifierRequest) _then;

/// Create a copy of UpdateProductIdentifierRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = freezed,Object? scheme = freezed,Object? code = freezed,Object? scopePartyId = freezed,}) {
  return _then(_UpdateProductIdentifierRequest(
productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String?,scheme: freezed == scheme ? _self.scheme : scheme // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,scopePartyId: freezed == scopePartyId ? _self.scopePartyId : scopePartyId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
