// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth0_configuration.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Auth0Configuration {

 String get domain; String get clientId; String? get audience; String? get organizationId; String? get webRedirectUrl; String? get webReturnToUrl; bool get useHttpsCallback;
/// Create a copy of Auth0Configuration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Auth0ConfigurationCopyWith<Auth0Configuration> get copyWith => _$Auth0ConfigurationCopyWithImpl<Auth0Configuration>(this as Auth0Configuration, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Auth0Configuration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Auth0Configuration&&const DeepCollectionEquality().equals(other.scopes, _this.scopes)&&(identical(other.domain, _this.domain) || other.domain == _this.domain)&&(identical(other.clientId, _this.clientId) || other.clientId == _this.clientId)&&(identical(other.audience, _this.audience) || other.audience == _this.audience)&&(identical(other.organizationId, _this.organizationId) || other.organizationId == _this.organizationId)&&(identical(other.webRedirectUrl, _this.webRedirectUrl) || other.webRedirectUrl == _this.webRedirectUrl)&&(identical(other.webReturnToUrl, _this.webReturnToUrl) || other.webReturnToUrl == _this.webReturnToUrl)&&(identical(other.useHttpsCallback, _this.useHttpsCallback) || other.useHttpsCallback == _this.useHttpsCallback));
}


@override
int get hashCode {
  final _this = this as Auth0Configuration;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.scopes),_this.domain,_this.clientId,_this.audience,_this.organizationId,_this.webRedirectUrl,_this.webReturnToUrl,_this.useHttpsCallback);
}

@override
String toString() {
  final _this = this as Auth0Configuration;
  return 'Auth0Configuration(scopes: ${_this.scopes}, domain: ${_this.domain}, clientId: ${_this.clientId}, audience: ${_this.audience}, organizationId: ${_this.organizationId}, webRedirectUrl: ${_this.webRedirectUrl}, webReturnToUrl: ${_this.webReturnToUrl}, useHttpsCallback: ${_this.useHttpsCallback})';
}


}

/// @nodoc
abstract mixin class $Auth0ConfigurationCopyWith<$Res>  {
  factory $Auth0ConfigurationCopyWith(Auth0Configuration value, $Res Function(Auth0Configuration) _then) = _$Auth0ConfigurationCopyWithImpl;
@useResult
$Res call({
 String domain, String clientId, String? audience, String? organizationId, String? webRedirectUrl, String? webReturnToUrl, bool useHttpsCallback, Set<String> scopes
});




}
/// @nodoc
class _$Auth0ConfigurationCopyWithImpl<$Res>
    implements $Auth0ConfigurationCopyWith<$Res> {
  _$Auth0ConfigurationCopyWithImpl(this._self, this._then);

  final Auth0Configuration _self;
  final $Res Function(Auth0Configuration) _then;

/// Create a copy of Auth0Configuration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? domain = null,Object? clientId = null,Object? audience = freezed,Object? organizationId = freezed,Object? webRedirectUrl = freezed,Object? webReturnToUrl = freezed,Object? useHttpsCallback = null,Object? scopes = null,}) {
  return _then(Auth0Configuration(
domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,webRedirectUrl: freezed == webRedirectUrl ? _self.webRedirectUrl : webRedirectUrl // ignore: cast_nullable_to_non_nullable
as String?,webReturnToUrl: freezed == webReturnToUrl ? _self.webReturnToUrl : webReturnToUrl // ignore: cast_nullable_to_non_nullable
as String?,useHttpsCallback: null == useHttpsCallback ? _self.useHttpsCallback : useHttpsCallback // ignore: cast_nullable_to_non_nullable
as bool,scopes: null == scopes ? _self.scopes : scopes // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Auth0Configuration].
extension Auth0ConfigurationPatterns on Auth0Configuration {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Auth0Configuration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Auth0Configuration() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Auth0Configuration value)  $default,){
final _that = this;
switch (_that) {
case _Auth0Configuration():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Auth0Configuration value)?  $default,){
final _that = this;
switch (_that) {
case _Auth0Configuration() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String domain,  String clientId,  String? audience,  String? organizationId,  String? webRedirectUrl,  String? webReturnToUrl,  bool useHttpsCallback,  Set<String> scopes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Auth0Configuration() when $default != null:
return $default(_that.domain,_that.clientId,_that.audience,_that.organizationId,_that.webRedirectUrl,_that.webReturnToUrl,_that.useHttpsCallback,_that.scopes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String domain,  String clientId,  String? audience,  String? organizationId,  String? webRedirectUrl,  String? webReturnToUrl,  bool useHttpsCallback,  Set<String> scopes)  $default,) {final _that = this;
switch (_that) {
case _Auth0Configuration():
return $default(_that.domain,_that.clientId,_that.audience,_that.organizationId,_that.webRedirectUrl,_that.webReturnToUrl,_that.useHttpsCallback,_that.scopes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String domain,  String clientId,  String? audience,  String? organizationId,  String? webRedirectUrl,  String? webReturnToUrl,  bool useHttpsCallback,  Set<String> scopes)?  $default,) {final _that = this;
switch (_that) {
case _Auth0Configuration() when $default != null:
return $default(_that.domain,_that.clientId,_that.audience,_that.organizationId,_that.webRedirectUrl,_that.webReturnToUrl,_that.useHttpsCallback,_that.scopes);case _:
  return null;

}
}

}

/// @nodoc


class _Auth0Configuration extends Auth0Configuration {
   _Auth0Configuration({required this.domain, required this.clientId, this.audience, this.organizationId, this.webRedirectUrl, this.webReturnToUrl, this.useHttpsCallback = true,  Set<String> scopes = const {'openid', 'profile', 'email', 'offline_access'}}): super._(scopes: scopes);
  

@override final  String domain;
@override final  String clientId;
@override final  String? audience;
@override final  String? organizationId;
@override final  String? webRedirectUrl;
@override final  String? webReturnToUrl;
@override@JsonKey() final  bool useHttpsCallback;

/// Create a copy of Auth0Configuration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Auth0ConfigurationCopyWith<_Auth0Configuration> get copyWith => __$Auth0ConfigurationCopyWithImpl<_Auth0Configuration>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Auth0Configuration&&(identical(other.domain, domain) || other.domain == domain)&&(identical(other.clientId, clientId) || other.clientId == clientId)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.webRedirectUrl, webRedirectUrl) || other.webRedirectUrl == webRedirectUrl)&&(identical(other.webReturnToUrl, webReturnToUrl) || other.webReturnToUrl == webReturnToUrl)&&(identical(other.useHttpsCallback, useHttpsCallback) || other.useHttpsCallback == useHttpsCallback)&&const DeepCollectionEquality().equals(other.scopes, scopes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,domain,clientId,audience,organizationId,webRedirectUrl,webReturnToUrl,useHttpsCallback,const DeepCollectionEquality().hash(scopes));
}

@override
String toString() {
    return 'Auth0Configuration(domain: $domain, clientId: $clientId, audience: $audience, organizationId: $organizationId, webRedirectUrl: $webRedirectUrl, webReturnToUrl: $webReturnToUrl, useHttpsCallback: $useHttpsCallback, scopes: $scopes)';
}


}

/// @nodoc
abstract mixin class _$Auth0ConfigurationCopyWith<$Res> implements $Auth0ConfigurationCopyWith<$Res> {
  factory _$Auth0ConfigurationCopyWith(_Auth0Configuration value, $Res Function(_Auth0Configuration) _then) = __$Auth0ConfigurationCopyWithImpl;
@override @useResult
$Res call({
 String domain, String clientId, String? audience, String? organizationId, String? webRedirectUrl, String? webReturnToUrl, bool useHttpsCallback, Set<String> scopes
});




}
/// @nodoc
class __$Auth0ConfigurationCopyWithImpl<$Res>
    implements _$Auth0ConfigurationCopyWith<$Res> {
  __$Auth0ConfigurationCopyWithImpl(this._self, this._then);

  final _Auth0Configuration _self;
  final $Res Function(_Auth0Configuration) _then;

/// Create a copy of Auth0Configuration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? domain = null,Object? clientId = null,Object? audience = freezed,Object? organizationId = freezed,Object? webRedirectUrl = freezed,Object? webReturnToUrl = freezed,Object? useHttpsCallback = null,Object? scopes = null,}) {
  return _then(_Auth0Configuration(
domain: null == domain ? _self.domain : domain // ignore: cast_nullable_to_non_nullable
as String,clientId: null == clientId ? _self.clientId : clientId // ignore: cast_nullable_to_non_nullable
as String,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,webRedirectUrl: freezed == webRedirectUrl ? _self.webRedirectUrl : webRedirectUrl // ignore: cast_nullable_to_non_nullable
as String?,webReturnToUrl: freezed == webReturnToUrl ? _self.webReturnToUrl : webReturnToUrl // ignore: cast_nullable_to_non_nullable
as String?,useHttpsCallback: null == useHttpsCallback ? _self.useHttpsCallback : useHttpsCallback // ignore: cast_nullable_to_non_nullable
as bool,scopes: null == scopes ? _self.scopes : scopes // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
