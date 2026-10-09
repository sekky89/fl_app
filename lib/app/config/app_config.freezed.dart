// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppConfig {

 AppFlavor get flavor; Uri get apiBaseUrl; String get auth0Domain; String get auth0ClientId; String get auth0Audience; String get auth0OrganizationId;
/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppConfigCopyWith<AppConfig> get copyWith => _$AppConfigCopyWithImpl<AppConfig>(this as AppConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppConfig&&(identical(other.flavor, _this.flavor) || other.flavor == _this.flavor)&&(identical(other.apiBaseUrl, _this.apiBaseUrl) || other.apiBaseUrl == _this.apiBaseUrl)&&(identical(other.auth0Domain, _this.auth0Domain) || other.auth0Domain == _this.auth0Domain)&&(identical(other.auth0ClientId, _this.auth0ClientId) || other.auth0ClientId == _this.auth0ClientId)&&(identical(other.auth0Audience, _this.auth0Audience) || other.auth0Audience == _this.auth0Audience)&&(identical(other.auth0OrganizationId, _this.auth0OrganizationId) || other.auth0OrganizationId == _this.auth0OrganizationId));
}


@override
int get hashCode {
  final _this = this as AppConfig;
  return Object.hash(runtimeType,_this.flavor,_this.apiBaseUrl,_this.auth0Domain,_this.auth0ClientId,_this.auth0Audience,_this.auth0OrganizationId);
}

@override
String toString() {
  final _this = this as AppConfig;
  return 'AppConfig(flavor: ${_this.flavor}, apiBaseUrl: ${_this.apiBaseUrl}, auth0Domain: ${_this.auth0Domain}, auth0ClientId: ${_this.auth0ClientId}, auth0Audience: ${_this.auth0Audience}, auth0OrganizationId: ${_this.auth0OrganizationId})';
}


}

/// @nodoc
abstract mixin class $AppConfigCopyWith<$Res>  {
  factory $AppConfigCopyWith(AppConfig value, $Res Function(AppConfig) _then) = _$AppConfigCopyWithImpl;
@useResult
$Res call({
 AppFlavor flavor, Uri apiBaseUrl, String auth0Domain, String auth0ClientId, String auth0Audience, String auth0OrganizationId
});




}
/// @nodoc
class _$AppConfigCopyWithImpl<$Res>
    implements $AppConfigCopyWith<$Res> {
  _$AppConfigCopyWithImpl(this._self, this._then);

  final AppConfig _self;
  final $Res Function(AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flavor = null,Object? apiBaseUrl = null,Object? auth0Domain = null,Object? auth0ClientId = null,Object? auth0Audience = null,Object? auth0OrganizationId = null,}) {
  return _then(AppConfig(
flavor: null == flavor ? _self.flavor : flavor // ignore: cast_nullable_to_non_nullable
as AppFlavor,apiBaseUrl: null == apiBaseUrl ? _self.apiBaseUrl : apiBaseUrl // ignore: cast_nullable_to_non_nullable
as Uri,auth0Domain: null == auth0Domain ? _self.auth0Domain : auth0Domain // ignore: cast_nullable_to_non_nullable
as String,auth0ClientId: null == auth0ClientId ? _self.auth0ClientId : auth0ClientId // ignore: cast_nullable_to_non_nullable
as String,auth0Audience: null == auth0Audience ? _self.auth0Audience : auth0Audience // ignore: cast_nullable_to_non_nullable
as String,auth0OrganizationId: null == auth0OrganizationId ? _self.auth0OrganizationId : auth0OrganizationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AppConfig].
extension AppConfigPatterns on AppConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppConfig value)  $default,){
final _that = this;
switch (_that) {
case _AppConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppFlavor flavor,  Uri apiBaseUrl,  String auth0Domain,  String auth0ClientId,  String auth0Audience,  String auth0OrganizationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.flavor,_that.apiBaseUrl,_that.auth0Domain,_that.auth0ClientId,_that.auth0Audience,_that.auth0OrganizationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppFlavor flavor,  Uri apiBaseUrl,  String auth0Domain,  String auth0ClientId,  String auth0Audience,  String auth0OrganizationId)  $default,) {final _that = this;
switch (_that) {
case _AppConfig():
return $default(_that.flavor,_that.apiBaseUrl,_that.auth0Domain,_that.auth0ClientId,_that.auth0Audience,_that.auth0OrganizationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppFlavor flavor,  Uri apiBaseUrl,  String auth0Domain,  String auth0ClientId,  String auth0Audience,  String auth0OrganizationId)?  $default,) {final _that = this;
switch (_that) {
case _AppConfig() when $default != null:
return $default(_that.flavor,_that.apiBaseUrl,_that.auth0Domain,_that.auth0ClientId,_that.auth0Audience,_that.auth0OrganizationId);case _:
  return null;

}
}

}

/// @nodoc


class _AppConfig implements AppConfig {
  const _AppConfig({required this.flavor, required this.apiBaseUrl, required this.auth0Domain, required this.auth0ClientId, this.auth0Audience = '', this.auth0OrganizationId = ''});
  

@override final  AppFlavor flavor;
@override final  Uri apiBaseUrl;
@override final  String auth0Domain;
@override final  String auth0ClientId;
@override@JsonKey() final  String auth0Audience;
@override@JsonKey() final  String auth0OrganizationId;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppConfigCopyWith<_AppConfig> get copyWith => __$AppConfigCopyWithImpl<_AppConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppConfig&&(identical(other.flavor, flavor) || other.flavor == flavor)&&(identical(other.apiBaseUrl, apiBaseUrl) || other.apiBaseUrl == apiBaseUrl)&&(identical(other.auth0Domain, auth0Domain) || other.auth0Domain == auth0Domain)&&(identical(other.auth0ClientId, auth0ClientId) || other.auth0ClientId == auth0ClientId)&&(identical(other.auth0Audience, auth0Audience) || other.auth0Audience == auth0Audience)&&(identical(other.auth0OrganizationId, auth0OrganizationId) || other.auth0OrganizationId == auth0OrganizationId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,flavor,apiBaseUrl,auth0Domain,auth0ClientId,auth0Audience,auth0OrganizationId);
}

@override
String toString() {
    return 'AppConfig(flavor: $flavor, apiBaseUrl: $apiBaseUrl, auth0Domain: $auth0Domain, auth0ClientId: $auth0ClientId, auth0Audience: $auth0Audience, auth0OrganizationId: $auth0OrganizationId)';
}


}

/// @nodoc
abstract mixin class _$AppConfigCopyWith<$Res> implements $AppConfigCopyWith<$Res> {
  factory _$AppConfigCopyWith(_AppConfig value, $Res Function(_AppConfig) _then) = __$AppConfigCopyWithImpl;
@override @useResult
$Res call({
 AppFlavor flavor, Uri apiBaseUrl, String auth0Domain, String auth0ClientId, String auth0Audience, String auth0OrganizationId
});




}
/// @nodoc
class __$AppConfigCopyWithImpl<$Res>
    implements _$AppConfigCopyWith<$Res> {
  __$AppConfigCopyWithImpl(this._self, this._then);

  final _AppConfig _self;
  final $Res Function(_AppConfig) _then;

/// Create a copy of AppConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flavor = null,Object? apiBaseUrl = null,Object? auth0Domain = null,Object? auth0ClientId = null,Object? auth0Audience = null,Object? auth0OrganizationId = null,}) {
  return _then(_AppConfig(
flavor: null == flavor ? _self.flavor : flavor // ignore: cast_nullable_to_non_nullable
as AppFlavor,apiBaseUrl: null == apiBaseUrl ? _self.apiBaseUrl : apiBaseUrl // ignore: cast_nullable_to_non_nullable
as Uri,auth0Domain: null == auth0Domain ? _self.auth0Domain : auth0Domain // ignore: cast_nullable_to_non_nullable
as String,auth0ClientId: null == auth0ClientId ? _self.auth0ClientId : auth0ClientId // ignore: cast_nullable_to_non_nullable
as String,auth0Audience: null == auth0Audience ? _self.auth0Audience : auth0Audience // ignore: cast_nullable_to_non_nullable
as String,auth0OrganizationId: null == auth0OrganizationId ? _self.auth0OrganizationId : auth0OrganizationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
