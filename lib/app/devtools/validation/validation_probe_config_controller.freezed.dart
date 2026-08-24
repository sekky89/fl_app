// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'validation_probe_config_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValidationProbeConfig {

 InventoryDataProfile get activeDataProfile; InventoryDataProfile get pendingDataProfile; SendOutcomeFixture get activeSendOutcome; SendOutcomeFixture get pendingSendOutcome; InventoryDataSource get activeDataSource; InventoryDataSource get pendingDataSource; String get activeApiBaseUrl; String get pendingApiBaseUrl;
/// Create a copy of ValidationProbeConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidationProbeConfigCopyWith<ValidationProbeConfig> get copyWith => _$ValidationProbeConfigCopyWithImpl<ValidationProbeConfig>(this as ValidationProbeConfig, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidationProbeConfig&&(identical(other.activeDataProfile, activeDataProfile) || other.activeDataProfile == activeDataProfile)&&(identical(other.pendingDataProfile, pendingDataProfile) || other.pendingDataProfile == pendingDataProfile)&&(identical(other.activeSendOutcome, activeSendOutcome) || other.activeSendOutcome == activeSendOutcome)&&(identical(other.pendingSendOutcome, pendingSendOutcome) || other.pendingSendOutcome == pendingSendOutcome)&&(identical(other.activeDataSource, activeDataSource) || other.activeDataSource == activeDataSource)&&(identical(other.pendingDataSource, pendingDataSource) || other.pendingDataSource == pendingDataSource)&&(identical(other.activeApiBaseUrl, activeApiBaseUrl) || other.activeApiBaseUrl == activeApiBaseUrl)&&(identical(other.pendingApiBaseUrl, pendingApiBaseUrl) || other.pendingApiBaseUrl == pendingApiBaseUrl));
}


@override
int get hashCode => Object.hash(runtimeType,activeDataProfile,pendingDataProfile,activeSendOutcome,pendingSendOutcome,activeDataSource,pendingDataSource,activeApiBaseUrl,pendingApiBaseUrl);

@override
String toString() {
  return 'ValidationProbeConfig(activeDataProfile: $activeDataProfile, pendingDataProfile: $pendingDataProfile, activeSendOutcome: $activeSendOutcome, pendingSendOutcome: $pendingSendOutcome, activeDataSource: $activeDataSource, pendingDataSource: $pendingDataSource, activeApiBaseUrl: $activeApiBaseUrl, pendingApiBaseUrl: $pendingApiBaseUrl)';
}


}

/// @nodoc
abstract mixin class $ValidationProbeConfigCopyWith<$Res>  {
  factory $ValidationProbeConfigCopyWith(ValidationProbeConfig value, $Res Function(ValidationProbeConfig) _then) = _$ValidationProbeConfigCopyWithImpl;
@useResult
$Res call({
 InventoryDataProfile activeDataProfile, InventoryDataProfile pendingDataProfile, SendOutcomeFixture activeSendOutcome, SendOutcomeFixture pendingSendOutcome, InventoryDataSource activeDataSource, InventoryDataSource pendingDataSource, String activeApiBaseUrl, String pendingApiBaseUrl
});




}
/// @nodoc
class _$ValidationProbeConfigCopyWithImpl<$Res>
    implements $ValidationProbeConfigCopyWith<$Res> {
  _$ValidationProbeConfigCopyWithImpl(this._self, this._then);

  final ValidationProbeConfig _self;
  final $Res Function(ValidationProbeConfig) _then;

/// Create a copy of ValidationProbeConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? activeDataProfile = null,Object? pendingDataProfile = null,Object? activeSendOutcome = null,Object? pendingSendOutcome = null,Object? activeDataSource = null,Object? pendingDataSource = null,Object? activeApiBaseUrl = null,Object? pendingApiBaseUrl = null,}) {
  return _then(ValidationProbeConfig(
activeDataProfile: null == activeDataProfile ? _self.activeDataProfile : activeDataProfile // ignore: cast_nullable_to_non_nullable
as InventoryDataProfile,pendingDataProfile: null == pendingDataProfile ? _self.pendingDataProfile : pendingDataProfile // ignore: cast_nullable_to_non_nullable
as InventoryDataProfile,activeSendOutcome: null == activeSendOutcome ? _self.activeSendOutcome : activeSendOutcome // ignore: cast_nullable_to_non_nullable
as SendOutcomeFixture,pendingSendOutcome: null == pendingSendOutcome ? _self.pendingSendOutcome : pendingSendOutcome // ignore: cast_nullable_to_non_nullable
as SendOutcomeFixture,activeDataSource: null == activeDataSource ? _self.activeDataSource : activeDataSource // ignore: cast_nullable_to_non_nullable
as InventoryDataSource,pendingDataSource: null == pendingDataSource ? _self.pendingDataSource : pendingDataSource // ignore: cast_nullable_to_non_nullable
as InventoryDataSource,activeApiBaseUrl: null == activeApiBaseUrl ? _self.activeApiBaseUrl : activeApiBaseUrl // ignore: cast_nullable_to_non_nullable
as String,pendingApiBaseUrl: null == pendingApiBaseUrl ? _self.pendingApiBaseUrl : pendingApiBaseUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ValidationProbeConfig].
extension ValidationProbeConfigPatterns on ValidationProbeConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValidationProbeConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValidationProbeConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValidationProbeConfig value)  $default,){
final _that = this;
switch (_that) {
case _ValidationProbeConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValidationProbeConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ValidationProbeConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventoryDataProfile activeDataProfile,  InventoryDataProfile pendingDataProfile,  SendOutcomeFixture activeSendOutcome,  SendOutcomeFixture pendingSendOutcome,  InventoryDataSource activeDataSource,  InventoryDataSource pendingDataSource,  String activeApiBaseUrl,  String pendingApiBaseUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ValidationProbeConfig() when $default != null:
return $default(_that.activeDataProfile,_that.pendingDataProfile,_that.activeSendOutcome,_that.pendingSendOutcome,_that.activeDataSource,_that.pendingDataSource,_that.activeApiBaseUrl,_that.pendingApiBaseUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventoryDataProfile activeDataProfile,  InventoryDataProfile pendingDataProfile,  SendOutcomeFixture activeSendOutcome,  SendOutcomeFixture pendingSendOutcome,  InventoryDataSource activeDataSource,  InventoryDataSource pendingDataSource,  String activeApiBaseUrl,  String pendingApiBaseUrl)  $default,) {final _that = this;
switch (_that) {
case _ValidationProbeConfig():
return $default(_that.activeDataProfile,_that.pendingDataProfile,_that.activeSendOutcome,_that.pendingSendOutcome,_that.activeDataSource,_that.pendingDataSource,_that.activeApiBaseUrl,_that.pendingApiBaseUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventoryDataProfile activeDataProfile,  InventoryDataProfile pendingDataProfile,  SendOutcomeFixture activeSendOutcome,  SendOutcomeFixture pendingSendOutcome,  InventoryDataSource activeDataSource,  InventoryDataSource pendingDataSource,  String activeApiBaseUrl,  String pendingApiBaseUrl)?  $default,) {final _that = this;
switch (_that) {
case _ValidationProbeConfig() when $default != null:
return $default(_that.activeDataProfile,_that.pendingDataProfile,_that.activeSendOutcome,_that.pendingSendOutcome,_that.activeDataSource,_that.pendingDataSource,_that.activeApiBaseUrl,_that.pendingApiBaseUrl);case _:
  return null;

}
}

}

/// @nodoc


class _ValidationProbeConfig extends ValidationProbeConfig {
  const _ValidationProbeConfig({this.activeDataProfile = InventoryDataProfile.small, this.pendingDataProfile = InventoryDataProfile.small, this.activeSendOutcome = SendOutcomeFixture.onlineSuccess, this.pendingSendOutcome = SendOutcomeFixture.onlineSuccess, this.activeDataSource = InventoryDataSource.fixture, this.pendingDataSource = InventoryDataSource.fixture, this.activeApiBaseUrl = 'http://127.0.0.1:8080', this.pendingApiBaseUrl = 'http://127.0.0.1:8080'}): super._();
  

@override@JsonKey() final  InventoryDataProfile activeDataProfile;
@override@JsonKey() final  InventoryDataProfile pendingDataProfile;
@override@JsonKey() final  SendOutcomeFixture activeSendOutcome;
@override@JsonKey() final  SendOutcomeFixture pendingSendOutcome;
@override@JsonKey() final  InventoryDataSource activeDataSource;
@override@JsonKey() final  InventoryDataSource pendingDataSource;
@override@JsonKey() final  String activeApiBaseUrl;
@override@JsonKey() final  String pendingApiBaseUrl;

/// Create a copy of ValidationProbeConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValidationProbeConfigCopyWith<_ValidationProbeConfig> get copyWith => __$ValidationProbeConfigCopyWithImpl<_ValidationProbeConfig>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValidationProbeConfig&&(identical(other.activeDataProfile, activeDataProfile) || other.activeDataProfile == activeDataProfile)&&(identical(other.pendingDataProfile, pendingDataProfile) || other.pendingDataProfile == pendingDataProfile)&&(identical(other.activeSendOutcome, activeSendOutcome) || other.activeSendOutcome == activeSendOutcome)&&(identical(other.pendingSendOutcome, pendingSendOutcome) || other.pendingSendOutcome == pendingSendOutcome)&&(identical(other.activeDataSource, activeDataSource) || other.activeDataSource == activeDataSource)&&(identical(other.pendingDataSource, pendingDataSource) || other.pendingDataSource == pendingDataSource)&&(identical(other.activeApiBaseUrl, activeApiBaseUrl) || other.activeApiBaseUrl == activeApiBaseUrl)&&(identical(other.pendingApiBaseUrl, pendingApiBaseUrl) || other.pendingApiBaseUrl == pendingApiBaseUrl));
}


@override
int get hashCode => Object.hash(runtimeType,activeDataProfile,pendingDataProfile,activeSendOutcome,pendingSendOutcome,activeDataSource,pendingDataSource,activeApiBaseUrl,pendingApiBaseUrl);

@override
String toString() {
  return 'ValidationProbeConfig(activeDataProfile: $activeDataProfile, pendingDataProfile: $pendingDataProfile, activeSendOutcome: $activeSendOutcome, pendingSendOutcome: $pendingSendOutcome, activeDataSource: $activeDataSource, pendingDataSource: $pendingDataSource, activeApiBaseUrl: $activeApiBaseUrl, pendingApiBaseUrl: $pendingApiBaseUrl)';
}


}

/// @nodoc
abstract mixin class _$ValidationProbeConfigCopyWith<$Res> implements $ValidationProbeConfigCopyWith<$Res> {
  factory _$ValidationProbeConfigCopyWith(_ValidationProbeConfig value, $Res Function(_ValidationProbeConfig) _then) = __$ValidationProbeConfigCopyWithImpl;
@override @useResult
$Res call({
 InventoryDataProfile activeDataProfile, InventoryDataProfile pendingDataProfile, SendOutcomeFixture activeSendOutcome, SendOutcomeFixture pendingSendOutcome, InventoryDataSource activeDataSource, InventoryDataSource pendingDataSource, String activeApiBaseUrl, String pendingApiBaseUrl
});




}
/// @nodoc
class __$ValidationProbeConfigCopyWithImpl<$Res>
    implements _$ValidationProbeConfigCopyWith<$Res> {
  __$ValidationProbeConfigCopyWithImpl(this._self, this._then);

  final _ValidationProbeConfig _self;
  final $Res Function(_ValidationProbeConfig) _then;

/// Create a copy of ValidationProbeConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? activeDataProfile = null,Object? pendingDataProfile = null,Object? activeSendOutcome = null,Object? pendingSendOutcome = null,Object? activeDataSource = null,Object? pendingDataSource = null,Object? activeApiBaseUrl = null,Object? pendingApiBaseUrl = null,}) {
  return _then(_ValidationProbeConfig(
activeDataProfile: null == activeDataProfile ? _self.activeDataProfile : activeDataProfile // ignore: cast_nullable_to_non_nullable
as InventoryDataProfile,pendingDataProfile: null == pendingDataProfile ? _self.pendingDataProfile : pendingDataProfile // ignore: cast_nullable_to_non_nullable
as InventoryDataProfile,activeSendOutcome: null == activeSendOutcome ? _self.activeSendOutcome : activeSendOutcome // ignore: cast_nullable_to_non_nullable
as SendOutcomeFixture,pendingSendOutcome: null == pendingSendOutcome ? _self.pendingSendOutcome : pendingSendOutcome // ignore: cast_nullable_to_non_nullable
as SendOutcomeFixture,activeDataSource: null == activeDataSource ? _self.activeDataSource : activeDataSource // ignore: cast_nullable_to_non_nullable
as InventoryDataSource,pendingDataSource: null == pendingDataSource ? _self.pendingDataSource : pendingDataSource // ignore: cast_nullable_to_non_nullable
as InventoryDataSource,activeApiBaseUrl: null == activeApiBaseUrl ? _self.activeApiBaseUrl : activeApiBaseUrl // ignore: cast_nullable_to_non_nullable
as String,pendingApiBaseUrl: null == pendingApiBaseUrl ? _self.pendingApiBaseUrl : pendingApiBaseUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
