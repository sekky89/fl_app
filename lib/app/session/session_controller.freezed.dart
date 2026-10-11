// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StartupFailure {

 StartupStep get step; StartupFailureKind get kind; bool get retryable; bool get canSignOut;
/// Create a copy of StartupFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartupFailureCopyWith<StartupFailure> get copyWith => _$StartupFailureCopyWithImpl<StartupFailure>(this as StartupFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StartupFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupFailure&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.retryable, _this.retryable) || other.retryable == _this.retryable)&&(identical(other.canSignOut, _this.canSignOut) || other.canSignOut == _this.canSignOut));
}


@override
int get hashCode {
  final _this = this as StartupFailure;
  return Object.hash(runtimeType,_this.step,_this.kind,_this.retryable,_this.canSignOut);
}

@override
String toString() {
  final _this = this as StartupFailure;
  return 'StartupFailure(step: ${_this.step}, kind: ${_this.kind}, retryable: ${_this.retryable}, canSignOut: ${_this.canSignOut})';
}


}

/// @nodoc
abstract mixin class $StartupFailureCopyWith<$Res>  {
  factory $StartupFailureCopyWith(StartupFailure value, $Res Function(StartupFailure) _then) = _$StartupFailureCopyWithImpl;
@useResult
$Res call({
 StartupStep step, StartupFailureKind kind, bool retryable, bool canSignOut
});




}
/// @nodoc
class _$StartupFailureCopyWithImpl<$Res>
    implements $StartupFailureCopyWith<$Res> {
  _$StartupFailureCopyWithImpl(this._self, this._then);

  final StartupFailure _self;
  final $Res Function(StartupFailure) _then;

/// Create a copy of StartupFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? kind = null,Object? retryable = null,Object? canSignOut = null,}) {
  return _then(StartupFailure(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as StartupStep,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as StartupFailureKind,retryable: null == retryable ? _self.retryable : retryable // ignore: cast_nullable_to_non_nullable
as bool,canSignOut: null == canSignOut ? _self.canSignOut : canSignOut // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StartupFailure].
extension StartupFailurePatterns on StartupFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartupFailure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartupFailure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartupFailure value)  $default,){
final _that = this;
switch (_that) {
case _StartupFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartupFailure value)?  $default,){
final _that = this;
switch (_that) {
case _StartupFailure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StartupStep step,  StartupFailureKind kind,  bool retryable,  bool canSignOut)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartupFailure() when $default != null:
return $default(_that.step,_that.kind,_that.retryable,_that.canSignOut);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StartupStep step,  StartupFailureKind kind,  bool retryable,  bool canSignOut)  $default,) {final _that = this;
switch (_that) {
case _StartupFailure():
return $default(_that.step,_that.kind,_that.retryable,_that.canSignOut);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StartupStep step,  StartupFailureKind kind,  bool retryable,  bool canSignOut)?  $default,) {final _that = this;
switch (_that) {
case _StartupFailure() when $default != null:
return $default(_that.step,_that.kind,_that.retryable,_that.canSignOut);case _:
  return null;

}
}

}

/// @nodoc


class _StartupFailure implements StartupFailure {
  const _StartupFailure({required this.step, required this.kind, required this.retryable, this.canSignOut = false});
  

@override final  StartupStep step;
@override final  StartupFailureKind kind;
@override final  bool retryable;
@override@JsonKey() final  bool canSignOut;

/// Create a copy of StartupFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartupFailureCopyWith<_StartupFailure> get copyWith => __$StartupFailureCopyWithImpl<_StartupFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartupFailure&&(identical(other.step, step) || other.step == step)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.retryable, retryable) || other.retryable == retryable)&&(identical(other.canSignOut, canSignOut) || other.canSignOut == canSignOut));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,kind,retryable,canSignOut);
}

@override
String toString() {
    return 'StartupFailure(step: $step, kind: $kind, retryable: $retryable, canSignOut: $canSignOut)';
}


}

/// @nodoc
abstract mixin class _$StartupFailureCopyWith<$Res> implements $StartupFailureCopyWith<$Res> {
  factory _$StartupFailureCopyWith(_StartupFailure value, $Res Function(_StartupFailure) _then) = __$StartupFailureCopyWithImpl;
@override @useResult
$Res call({
 StartupStep step, StartupFailureKind kind, bool retryable, bool canSignOut
});




}
/// @nodoc
class __$StartupFailureCopyWithImpl<$Res>
    implements _$StartupFailureCopyWith<$Res> {
  __$StartupFailureCopyWithImpl(this._self, this._then);

  final _StartupFailure _self;
  final $Res Function(_StartupFailure) _then;

/// Create a copy of StartupFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? kind = null,Object? retryable = null,Object? canSignOut = null,}) {
  return _then(_StartupFailure(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as StartupStep,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as StartupFailureKind,retryable: null == retryable ? _self.retryable : retryable // ignore: cast_nullable_to_non_nullable
as bool,canSignOut: null == canSignOut ? _self.canSignOut : canSignOut // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$SessionState {

 AppConfig? get appConfig;
/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionStateCopyWith<SessionState> get copyWith => _$SessionStateCopyWithImpl<SessionState>(this as SessionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionState&&(identical(other.appConfig, _this.appConfig) || other.appConfig == _this.appConfig));
}


@override
int get hashCode {
  final _this = this as SessionState;
  return Object.hash(runtimeType,_this.appConfig);
}

@override
String toString() {
  final _this = this as SessionState;
  return 'SessionState(appConfig: ${_this.appConfig})';
}


}

/// @nodoc
abstract mixin class $SessionStateCopyWith<$Res>  {
  factory $SessionStateCopyWith(SessionState value, $Res Function(SessionState) _then) = _$SessionStateCopyWithImpl;
@useResult
$Res call({
 AppConfig appConfig
});


$AppConfigCopyWith<$Res>? get appConfig;

}
/// @nodoc
class _$SessionStateCopyWithImpl<$Res>
    implements $SessionStateCopyWith<$Res> {
  _$SessionStateCopyWithImpl(this._self, this._then);

  final SessionState _self;
  final $Res Function(SessionState) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appConfig = null,}) {
  return _then(_self.copyWith(
appConfig: null == appConfig ? _self.appConfig! : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig,
  ));
}
/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res>? get appConfig {
    if (_self.appConfig == null) {
    return null;
  }

  return $AppConfigCopyWith<$Res>(_self.appConfig!, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionState].
extension SessionStatePatterns on SessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SessionBootstrap value)?  bootstrap,TResult Function( SessionUnauthenticated value)?  unauthenticated,TResult Function( SessionLoading value)?  loading,TResult Function( SessionReady value)?  ready,TResult Function( SessionLoadError value)?  loadError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SessionBootstrap() when bootstrap != null:
return bootstrap(_that);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case SessionLoading() when loading != null:
return loading(_that);case SessionReady() when ready != null:
return ready(_that);case SessionLoadError() when loadError != null:
return loadError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SessionBootstrap value)  bootstrap,required TResult Function( SessionUnauthenticated value)  unauthenticated,required TResult Function( SessionLoading value)  loading,required TResult Function( SessionReady value)  ready,required TResult Function( SessionLoadError value)  loadError,}){
final _that = this;
switch (_that) {
case SessionBootstrap():
return bootstrap(_that);case SessionUnauthenticated():
return unauthenticated(_that);case SessionLoading():
return loading(_that);case SessionReady():
return ready(_that);case SessionLoadError():
return loadError(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SessionBootstrap value)?  bootstrap,TResult? Function( SessionUnauthenticated value)?  unauthenticated,TResult? Function( SessionLoading value)?  loading,TResult? Function( SessionReady value)?  ready,TResult? Function( SessionLoadError value)?  loadError,}){
final _that = this;
switch (_that) {
case SessionBootstrap() when bootstrap != null:
return bootstrap(_that);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case SessionLoading() when loading != null:
return loading(_that);case SessionReady() when ready != null:
return ready(_that);case SessionLoadError() when loadError != null:
return loadError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AppConfig? appConfig,  StartupStep? activeStep,  StartupFailure? failure)?  bootstrap,TResult Function( AppConfig appConfig,  AuthenticationFailureKind? authenticationFailure)?  unauthenticated,TResult Function( AppConfig appConfig)?  loading,TResult Function( AppConfig appConfig,  SessionConfiguration configuration)?  ready,TResult Function( AppConfig appConfig,  SessionLoadFailureKind kind,  List<ConfigurationIssue> issues)?  loadError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SessionBootstrap() when bootstrap != null:
return bootstrap(_that.appConfig,_that.activeStep,_that.failure);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.appConfig,_that.authenticationFailure);case SessionLoading() when loading != null:
return loading(_that.appConfig);case SessionReady() when ready != null:
return ready(_that.appConfig,_that.configuration);case SessionLoadError() when loadError != null:
return loadError(_that.appConfig,_that.kind,_that.issues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AppConfig? appConfig,  StartupStep? activeStep,  StartupFailure? failure)  bootstrap,required TResult Function( AppConfig appConfig,  AuthenticationFailureKind? authenticationFailure)  unauthenticated,required TResult Function( AppConfig appConfig)  loading,required TResult Function( AppConfig appConfig,  SessionConfiguration configuration)  ready,required TResult Function( AppConfig appConfig,  SessionLoadFailureKind kind,  List<ConfigurationIssue> issues)  loadError,}) {final _that = this;
switch (_that) {
case SessionBootstrap():
return bootstrap(_that.appConfig,_that.activeStep,_that.failure);case SessionUnauthenticated():
return unauthenticated(_that.appConfig,_that.authenticationFailure);case SessionLoading():
return loading(_that.appConfig);case SessionReady():
return ready(_that.appConfig,_that.configuration);case SessionLoadError():
return loadError(_that.appConfig,_that.kind,_that.issues);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AppConfig? appConfig,  StartupStep? activeStep,  StartupFailure? failure)?  bootstrap,TResult? Function( AppConfig appConfig,  AuthenticationFailureKind? authenticationFailure)?  unauthenticated,TResult? Function( AppConfig appConfig)?  loading,TResult? Function( AppConfig appConfig,  SessionConfiguration configuration)?  ready,TResult? Function( AppConfig appConfig,  SessionLoadFailureKind kind,  List<ConfigurationIssue> issues)?  loadError,}) {final _that = this;
switch (_that) {
case SessionBootstrap() when bootstrap != null:
return bootstrap(_that.appConfig,_that.activeStep,_that.failure);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.appConfig,_that.authenticationFailure);case SessionLoading() when loading != null:
return loading(_that.appConfig);case SessionReady() when ready != null:
return ready(_that.appConfig,_that.configuration);case SessionLoadError() when loadError != null:
return loadError(_that.appConfig,_that.kind,_that.issues);case _:
  return null;

}
}

}

/// @nodoc


class SessionBootstrap implements SessionState {
  const SessionBootstrap({this.appConfig, this.activeStep, this.failure});
  

@override final  AppConfig? appConfig;
 final  StartupStep? activeStep;
 final  StartupFailure? failure;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionBootstrapCopyWith<SessionBootstrap> get copyWith => _$SessionBootstrapCopyWithImpl<SessionBootstrap>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionBootstrap&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig)&&(identical(other.activeStep, activeStep) || other.activeStep == activeStep)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appConfig,activeStep,failure);
}

@override
String toString() {
    return 'SessionState.bootstrap(appConfig: $appConfig, activeStep: $activeStep, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SessionBootstrapCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionBootstrapCopyWith(SessionBootstrap value, $Res Function(SessionBootstrap) _then) = _$SessionBootstrapCopyWithImpl;
@override @useResult
$Res call({
 AppConfig? appConfig, StartupStep? activeStep, StartupFailure? failure
});


@override $AppConfigCopyWith<$Res>? get appConfig;$StartupFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$SessionBootstrapCopyWithImpl<$Res>
    implements $SessionBootstrapCopyWith<$Res> {
  _$SessionBootstrapCopyWithImpl(this._self, this._then);

  final SessionBootstrap _self;
  final $Res Function(SessionBootstrap) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appConfig = freezed,Object? activeStep = freezed,Object? failure = freezed,}) {
  return _then(SessionBootstrap(
appConfig: freezed == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig?,activeStep: freezed == activeStep ? _self.activeStep : activeStep // ignore: cast_nullable_to_non_nullable
as StartupStep?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as StartupFailure?,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res>? get appConfig {
    if (_self.appConfig == null) {
    return null;
  }

  return $AppConfigCopyWith<$Res>(_self.appConfig!, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StartupFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $StartupFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class SessionUnauthenticated implements SessionState {
  const SessionUnauthenticated({required this.appConfig, this.authenticationFailure});
  

@override final  AppConfig appConfig;
 final  AuthenticationFailureKind? authenticationFailure;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionUnauthenticatedCopyWith<SessionUnauthenticated> get copyWith => _$SessionUnauthenticatedCopyWithImpl<SessionUnauthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionUnauthenticated&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig)&&(identical(other.authenticationFailure, authenticationFailure) || other.authenticationFailure == authenticationFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appConfig,authenticationFailure);
}

@override
String toString() {
    return 'SessionState.unauthenticated(appConfig: $appConfig, authenticationFailure: $authenticationFailure)';
}


}

/// @nodoc
abstract mixin class $SessionUnauthenticatedCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionUnauthenticatedCopyWith(SessionUnauthenticated value, $Res Function(SessionUnauthenticated) _then) = _$SessionUnauthenticatedCopyWithImpl;
@override @useResult
$Res call({
 AppConfig appConfig, AuthenticationFailureKind? authenticationFailure
});


@override $AppConfigCopyWith<$Res> get appConfig;

}
/// @nodoc
class _$SessionUnauthenticatedCopyWithImpl<$Res>
    implements $SessionUnauthenticatedCopyWith<$Res> {
  _$SessionUnauthenticatedCopyWithImpl(this._self, this._then);

  final SessionUnauthenticated _self;
  final $Res Function(SessionUnauthenticated) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appConfig = null,Object? authenticationFailure = freezed,}) {
  return _then(SessionUnauthenticated(
appConfig: null == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig,authenticationFailure: freezed == authenticationFailure ? _self.authenticationFailure : authenticationFailure // ignore: cast_nullable_to_non_nullable
as AuthenticationFailureKind?,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res> get appConfig {
  
  return $AppConfigCopyWith<$Res>(_self.appConfig, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}
}

/// @nodoc


class SessionLoading implements SessionState {
  const SessionLoading({required this.appConfig});
  

@override final  AppConfig appConfig;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionLoadingCopyWith<SessionLoading> get copyWith => _$SessionLoadingCopyWithImpl<SessionLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionLoading&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appConfig);
}

@override
String toString() {
    return 'SessionState.loading(appConfig: $appConfig)';
}


}

/// @nodoc
abstract mixin class $SessionLoadingCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionLoadingCopyWith(SessionLoading value, $Res Function(SessionLoading) _then) = _$SessionLoadingCopyWithImpl;
@override @useResult
$Res call({
 AppConfig appConfig
});


@override $AppConfigCopyWith<$Res> get appConfig;

}
/// @nodoc
class _$SessionLoadingCopyWithImpl<$Res>
    implements $SessionLoadingCopyWith<$Res> {
  _$SessionLoadingCopyWithImpl(this._self, this._then);

  final SessionLoading _self;
  final $Res Function(SessionLoading) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appConfig = null,}) {
  return _then(SessionLoading(
appConfig: null == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res> get appConfig {
  
  return $AppConfigCopyWith<$Res>(_self.appConfig, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}
}

/// @nodoc


class SessionReady implements SessionState {
  const SessionReady({required this.appConfig, required this.configuration});
  

@override final  AppConfig appConfig;
 final  SessionConfiguration configuration;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionReadyCopyWith<SessionReady> get copyWith => _$SessionReadyCopyWithImpl<SessionReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionReady&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig)&&(identical(other.configuration, configuration) || other.configuration == configuration));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appConfig,configuration);
}

@override
String toString() {
    return 'SessionState.ready(appConfig: $appConfig, configuration: $configuration)';
}


}

/// @nodoc
abstract mixin class $SessionReadyCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionReadyCopyWith(SessionReady value, $Res Function(SessionReady) _then) = _$SessionReadyCopyWithImpl;
@override @useResult
$Res call({
 AppConfig appConfig, SessionConfiguration configuration
});


@override $AppConfigCopyWith<$Res> get appConfig;$SessionConfigurationCopyWith<$Res> get configuration;

}
/// @nodoc
class _$SessionReadyCopyWithImpl<$Res>
    implements $SessionReadyCopyWith<$Res> {
  _$SessionReadyCopyWithImpl(this._self, this._then);

  final SessionReady _self;
  final $Res Function(SessionReady) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appConfig = null,Object? configuration = null,}) {
  return _then(SessionReady(
appConfig: null == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig,configuration: null == configuration ? _self.configuration : configuration // ignore: cast_nullable_to_non_nullable
as SessionConfiguration,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res> get appConfig {
  
  return $AppConfigCopyWith<$Res>(_self.appConfig, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionConfigurationCopyWith<$Res> get configuration {
  
  return $SessionConfigurationCopyWith<$Res>(_self.configuration, (value) {
    return _then(_self.copyWith(configuration: value));
  });
}
}

/// @nodoc


class SessionLoadError implements SessionState {
  const SessionLoadError({required this.appConfig, required this.kind,  List<ConfigurationIssue> issues = const []}): _issues = issues;
  

@override final  AppConfig appConfig;
 final  SessionLoadFailureKind kind;
 final  List<ConfigurationIssue> _issues;
@JsonKey() List<ConfigurationIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionLoadErrorCopyWith<SessionLoadError> get copyWith => _$SessionLoadErrorCopyWithImpl<SessionLoadError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionLoadError&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.issues, _issues));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appConfig,kind,const DeepCollectionEquality().hash(_issues));
}

@override
String toString() {
    return 'SessionState.loadError(appConfig: $appConfig, kind: $kind, issues: $issues)';
}


}

/// @nodoc
abstract mixin class $SessionLoadErrorCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionLoadErrorCopyWith(SessionLoadError value, $Res Function(SessionLoadError) _then) = _$SessionLoadErrorCopyWithImpl;
@override @useResult
$Res call({
 AppConfig appConfig, SessionLoadFailureKind kind, List<ConfigurationIssue> issues
});


@override $AppConfigCopyWith<$Res> get appConfig;

}
/// @nodoc
class _$SessionLoadErrorCopyWithImpl<$Res>
    implements $SessionLoadErrorCopyWith<$Res> {
  _$SessionLoadErrorCopyWithImpl(this._self, this._then);

  final SessionLoadError _self;
  final $Res Function(SessionLoadError) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appConfig = null,Object? kind = null,Object? issues = null,}) {
  return _then(SessionLoadError(
appConfig: null == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SessionLoadFailureKind,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<ConfigurationIssue>,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res> get appConfig {
  
  return $AppConfigCopyWith<$Res>(_self.appConfig, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}
}

/// @nodoc
mixin _$BootstrapState {

 AppConfig? get appConfig;
/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BootstrapStateCopyWith<BootstrapState> get copyWith => _$BootstrapStateCopyWithImpl<BootstrapState>(this as BootstrapState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BootstrapState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BootstrapState&&(identical(other.appConfig, _this.appConfig) || other.appConfig == _this.appConfig));
}


@override
int get hashCode {
  final _this = this as BootstrapState;
  return Object.hash(runtimeType,_this.appConfig);
}

@override
String toString() {
  final _this = this as BootstrapState;
  return 'BootstrapState(appConfig: ${_this.appConfig})';
}


}

/// @nodoc
abstract mixin class $BootstrapStateCopyWith<$Res>  {
  factory $BootstrapStateCopyWith(BootstrapState value, $Res Function(BootstrapState) _then) = _$BootstrapStateCopyWithImpl;
@useResult
$Res call({
 AppConfig appConfig
});


$AppConfigCopyWith<$Res>? get appConfig;

}
/// @nodoc
class _$BootstrapStateCopyWithImpl<$Res>
    implements $BootstrapStateCopyWith<$Res> {
  _$BootstrapStateCopyWithImpl(this._self, this._then);

  final BootstrapState _self;
  final $Res Function(BootstrapState) _then;

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? appConfig = null,}) {
  return _then(_self.copyWith(
appConfig: null == appConfig ? _self.appConfig! : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig,
  ));
}
/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res>? get appConfig {
    if (_self.appConfig == null) {
    return null;
  }

  return $AppConfigCopyWith<$Res>(_self.appConfig!, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}
}


/// Adds pattern-matching-related methods to [BootstrapState].
extension BootstrapStatePatterns on BootstrapState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BootstrapInProgress value)?  bootstrap,TResult Function( BootstrapUnauthenticated value)?  unauthenticated,TResult Function( BootstrapAuthenticating value)?  authenticating,TResult Function( BootstrapAuthenticated value)?  authenticated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BootstrapInProgress() when bootstrap != null:
return bootstrap(_that);case BootstrapUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case BootstrapAuthenticating() when authenticating != null:
return authenticating(_that);case BootstrapAuthenticated() when authenticated != null:
return authenticated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BootstrapInProgress value)  bootstrap,required TResult Function( BootstrapUnauthenticated value)  unauthenticated,required TResult Function( BootstrapAuthenticating value)  authenticating,required TResult Function( BootstrapAuthenticated value)  authenticated,}){
final _that = this;
switch (_that) {
case BootstrapInProgress():
return bootstrap(_that);case BootstrapUnauthenticated():
return unauthenticated(_that);case BootstrapAuthenticating():
return authenticating(_that);case BootstrapAuthenticated():
return authenticated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BootstrapInProgress value)?  bootstrap,TResult? Function( BootstrapUnauthenticated value)?  unauthenticated,TResult? Function( BootstrapAuthenticating value)?  authenticating,TResult? Function( BootstrapAuthenticated value)?  authenticated,}){
final _that = this;
switch (_that) {
case BootstrapInProgress() when bootstrap != null:
return bootstrap(_that);case BootstrapUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case BootstrapAuthenticating() when authenticating != null:
return authenticating(_that);case BootstrapAuthenticated() when authenticated != null:
return authenticated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AppConfig? appConfig,  StartupStep? activeStep,  StartupFailure? failure)?  bootstrap,TResult Function( AppConfig appConfig,  AuthenticationFailureKind? authenticationFailure)?  unauthenticated,TResult Function( AppConfig appConfig)?  authenticating,TResult Function( AppConfig appConfig)?  authenticated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BootstrapInProgress() when bootstrap != null:
return bootstrap(_that.appConfig,_that.activeStep,_that.failure);case BootstrapUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.appConfig,_that.authenticationFailure);case BootstrapAuthenticating() when authenticating != null:
return authenticating(_that.appConfig);case BootstrapAuthenticated() when authenticated != null:
return authenticated(_that.appConfig);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AppConfig? appConfig,  StartupStep? activeStep,  StartupFailure? failure)  bootstrap,required TResult Function( AppConfig appConfig,  AuthenticationFailureKind? authenticationFailure)  unauthenticated,required TResult Function( AppConfig appConfig)  authenticating,required TResult Function( AppConfig appConfig)  authenticated,}) {final _that = this;
switch (_that) {
case BootstrapInProgress():
return bootstrap(_that.appConfig,_that.activeStep,_that.failure);case BootstrapUnauthenticated():
return unauthenticated(_that.appConfig,_that.authenticationFailure);case BootstrapAuthenticating():
return authenticating(_that.appConfig);case BootstrapAuthenticated():
return authenticated(_that.appConfig);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AppConfig? appConfig,  StartupStep? activeStep,  StartupFailure? failure)?  bootstrap,TResult? Function( AppConfig appConfig,  AuthenticationFailureKind? authenticationFailure)?  unauthenticated,TResult? Function( AppConfig appConfig)?  authenticating,TResult? Function( AppConfig appConfig)?  authenticated,}) {final _that = this;
switch (_that) {
case BootstrapInProgress() when bootstrap != null:
return bootstrap(_that.appConfig,_that.activeStep,_that.failure);case BootstrapUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.appConfig,_that.authenticationFailure);case BootstrapAuthenticating() when authenticating != null:
return authenticating(_that.appConfig);case BootstrapAuthenticated() when authenticated != null:
return authenticated(_that.appConfig);case _:
  return null;

}
}

}

/// @nodoc


class BootstrapInProgress implements BootstrapState {
  const BootstrapInProgress({this.appConfig, this.activeStep, this.failure});
  

@override final  AppConfig? appConfig;
 final  StartupStep? activeStep;
 final  StartupFailure? failure;

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BootstrapInProgressCopyWith<BootstrapInProgress> get copyWith => _$BootstrapInProgressCopyWithImpl<BootstrapInProgress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BootstrapInProgress&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig)&&(identical(other.activeStep, activeStep) || other.activeStep == activeStep)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appConfig,activeStep,failure);
}

@override
String toString() {
    return 'BootstrapState.bootstrap(appConfig: $appConfig, activeStep: $activeStep, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $BootstrapInProgressCopyWith<$Res> implements $BootstrapStateCopyWith<$Res> {
  factory $BootstrapInProgressCopyWith(BootstrapInProgress value, $Res Function(BootstrapInProgress) _then) = _$BootstrapInProgressCopyWithImpl;
@override @useResult
$Res call({
 AppConfig? appConfig, StartupStep? activeStep, StartupFailure? failure
});


@override $AppConfigCopyWith<$Res>? get appConfig;$StartupFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$BootstrapInProgressCopyWithImpl<$Res>
    implements $BootstrapInProgressCopyWith<$Res> {
  _$BootstrapInProgressCopyWithImpl(this._self, this._then);

  final BootstrapInProgress _self;
  final $Res Function(BootstrapInProgress) _then;

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appConfig = freezed,Object? activeStep = freezed,Object? failure = freezed,}) {
  return _then(BootstrapInProgress(
appConfig: freezed == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig?,activeStep: freezed == activeStep ? _self.activeStep : activeStep // ignore: cast_nullable_to_non_nullable
as StartupStep?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as StartupFailure?,
  ));
}

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res>? get appConfig {
    if (_self.appConfig == null) {
    return null;
  }

  return $AppConfigCopyWith<$Res>(_self.appConfig!, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StartupFailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $StartupFailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class BootstrapUnauthenticated implements BootstrapState {
  const BootstrapUnauthenticated({required this.appConfig, this.authenticationFailure});
  

@override final  AppConfig appConfig;
 final  AuthenticationFailureKind? authenticationFailure;

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BootstrapUnauthenticatedCopyWith<BootstrapUnauthenticated> get copyWith => _$BootstrapUnauthenticatedCopyWithImpl<BootstrapUnauthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BootstrapUnauthenticated&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig)&&(identical(other.authenticationFailure, authenticationFailure) || other.authenticationFailure == authenticationFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appConfig,authenticationFailure);
}

@override
String toString() {
    return 'BootstrapState.unauthenticated(appConfig: $appConfig, authenticationFailure: $authenticationFailure)';
}


}

/// @nodoc
abstract mixin class $BootstrapUnauthenticatedCopyWith<$Res> implements $BootstrapStateCopyWith<$Res> {
  factory $BootstrapUnauthenticatedCopyWith(BootstrapUnauthenticated value, $Res Function(BootstrapUnauthenticated) _then) = _$BootstrapUnauthenticatedCopyWithImpl;
@override @useResult
$Res call({
 AppConfig appConfig, AuthenticationFailureKind? authenticationFailure
});


@override $AppConfigCopyWith<$Res> get appConfig;

}
/// @nodoc
class _$BootstrapUnauthenticatedCopyWithImpl<$Res>
    implements $BootstrapUnauthenticatedCopyWith<$Res> {
  _$BootstrapUnauthenticatedCopyWithImpl(this._self, this._then);

  final BootstrapUnauthenticated _self;
  final $Res Function(BootstrapUnauthenticated) _then;

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appConfig = null,Object? authenticationFailure = freezed,}) {
  return _then(BootstrapUnauthenticated(
appConfig: null == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig,authenticationFailure: freezed == authenticationFailure ? _self.authenticationFailure : authenticationFailure // ignore: cast_nullable_to_non_nullable
as AuthenticationFailureKind?,
  ));
}

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res> get appConfig {
  
  return $AppConfigCopyWith<$Res>(_self.appConfig, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}
}

/// @nodoc


class BootstrapAuthenticating implements BootstrapState {
  const BootstrapAuthenticating({required this.appConfig});
  

@override final  AppConfig appConfig;

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BootstrapAuthenticatingCopyWith<BootstrapAuthenticating> get copyWith => _$BootstrapAuthenticatingCopyWithImpl<BootstrapAuthenticating>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BootstrapAuthenticating&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appConfig);
}

@override
String toString() {
    return 'BootstrapState.authenticating(appConfig: $appConfig)';
}


}

/// @nodoc
abstract mixin class $BootstrapAuthenticatingCopyWith<$Res> implements $BootstrapStateCopyWith<$Res> {
  factory $BootstrapAuthenticatingCopyWith(BootstrapAuthenticating value, $Res Function(BootstrapAuthenticating) _then) = _$BootstrapAuthenticatingCopyWithImpl;
@override @useResult
$Res call({
 AppConfig appConfig
});


@override $AppConfigCopyWith<$Res> get appConfig;

}
/// @nodoc
class _$BootstrapAuthenticatingCopyWithImpl<$Res>
    implements $BootstrapAuthenticatingCopyWith<$Res> {
  _$BootstrapAuthenticatingCopyWithImpl(this._self, this._then);

  final BootstrapAuthenticating _self;
  final $Res Function(BootstrapAuthenticating) _then;

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appConfig = null,}) {
  return _then(BootstrapAuthenticating(
appConfig: null == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig,
  ));
}

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res> get appConfig {
  
  return $AppConfigCopyWith<$Res>(_self.appConfig, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}
}

/// @nodoc


class BootstrapAuthenticated implements BootstrapState {
  const BootstrapAuthenticated({required this.appConfig});
  

@override final  AppConfig appConfig;

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BootstrapAuthenticatedCopyWith<BootstrapAuthenticated> get copyWith => _$BootstrapAuthenticatedCopyWithImpl<BootstrapAuthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BootstrapAuthenticated&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig));
}


@override
int get hashCode {
    return Object.hash(runtimeType,appConfig);
}

@override
String toString() {
    return 'BootstrapState.authenticated(appConfig: $appConfig)';
}


}

/// @nodoc
abstract mixin class $BootstrapAuthenticatedCopyWith<$Res> implements $BootstrapStateCopyWith<$Res> {
  factory $BootstrapAuthenticatedCopyWith(BootstrapAuthenticated value, $Res Function(BootstrapAuthenticated) _then) = _$BootstrapAuthenticatedCopyWithImpl;
@override @useResult
$Res call({
 AppConfig appConfig
});


@override $AppConfigCopyWith<$Res> get appConfig;

}
/// @nodoc
class _$BootstrapAuthenticatedCopyWithImpl<$Res>
    implements $BootstrapAuthenticatedCopyWith<$Res> {
  _$BootstrapAuthenticatedCopyWithImpl(this._self, this._then);

  final BootstrapAuthenticated _self;
  final $Res Function(BootstrapAuthenticated) _then;

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? appConfig = null,}) {
  return _then(BootstrapAuthenticated(
appConfig: null == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig,
  ));
}

/// Create a copy of BootstrapState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppConfigCopyWith<$Res> get appConfig {
  
  return $AppConfigCopyWith<$Res>(_self.appConfig, (value) {
    return _then(_self.copyWith(appConfig: value));
  });
}
}

/// @nodoc
mixin _$LoginSessionState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSessionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoginSessionState()';
}


}

/// @nodoc
class $LoginSessionStateCopyWith<$Res>  {
$LoginSessionStateCopyWith(LoginSessionState _, $Res Function(LoginSessionState) __);
}


/// Adds pattern-matching-related methods to [LoginSessionState].
extension LoginSessionStatePatterns on LoginSessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginSessionInactive value)?  inactive,TResult Function( LoginSessionReady value)?  ready,TResult Function( LoginSessionLoadError value)?  loadError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginSessionInactive() when inactive != null:
return inactive(_that);case LoginSessionReady() when ready != null:
return ready(_that);case LoginSessionLoadError() when loadError != null:
return loadError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginSessionInactive value)  inactive,required TResult Function( LoginSessionReady value)  ready,required TResult Function( LoginSessionLoadError value)  loadError,}){
final _that = this;
switch (_that) {
case LoginSessionInactive():
return inactive(_that);case LoginSessionReady():
return ready(_that);case LoginSessionLoadError():
return loadError(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginSessionInactive value)?  inactive,TResult? Function( LoginSessionReady value)?  ready,TResult? Function( LoginSessionLoadError value)?  loadError,}){
final _that = this;
switch (_that) {
case LoginSessionInactive() when inactive != null:
return inactive(_that);case LoginSessionReady() when ready != null:
return ready(_that);case LoginSessionLoadError() when loadError != null:
return loadError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  inactive,TResult Function( SessionConfiguration configuration)?  ready,TResult Function( SessionLoadFailureKind kind,  List<ConfigurationIssue> issues)?  loadError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginSessionInactive() when inactive != null:
return inactive();case LoginSessionReady() when ready != null:
return ready(_that.configuration);case LoginSessionLoadError() when loadError != null:
return loadError(_that.kind,_that.issues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  inactive,required TResult Function( SessionConfiguration configuration)  ready,required TResult Function( SessionLoadFailureKind kind,  List<ConfigurationIssue> issues)  loadError,}) {final _that = this;
switch (_that) {
case LoginSessionInactive():
return inactive();case LoginSessionReady():
return ready(_that.configuration);case LoginSessionLoadError():
return loadError(_that.kind,_that.issues);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  inactive,TResult? Function( SessionConfiguration configuration)?  ready,TResult? Function( SessionLoadFailureKind kind,  List<ConfigurationIssue> issues)?  loadError,}) {final _that = this;
switch (_that) {
case LoginSessionInactive() when inactive != null:
return inactive();case LoginSessionReady() when ready != null:
return ready(_that.configuration);case LoginSessionLoadError() when loadError != null:
return loadError(_that.kind,_that.issues);case _:
  return null;

}
}

}

/// @nodoc


class LoginSessionInactive implements LoginSessionState {
  const LoginSessionInactive();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSessionInactive);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LoginSessionState.inactive()';
}


}




/// @nodoc


class LoginSessionReady implements LoginSessionState {
  const LoginSessionReady(this.configuration);
  

 final  SessionConfiguration configuration;

/// Create a copy of LoginSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginSessionReadyCopyWith<LoginSessionReady> get copyWith => _$LoginSessionReadyCopyWithImpl<LoginSessionReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSessionReady&&(identical(other.configuration, configuration) || other.configuration == configuration));
}


@override
int get hashCode {
    return Object.hash(runtimeType,configuration);
}

@override
String toString() {
    return 'LoginSessionState.ready(configuration: $configuration)';
}


}

/// @nodoc
abstract mixin class $LoginSessionReadyCopyWith<$Res> implements $LoginSessionStateCopyWith<$Res> {
  factory $LoginSessionReadyCopyWith(LoginSessionReady value, $Res Function(LoginSessionReady) _then) = _$LoginSessionReadyCopyWithImpl;
@useResult
$Res call({
 SessionConfiguration configuration
});


$SessionConfigurationCopyWith<$Res> get configuration;

}
/// @nodoc
class _$LoginSessionReadyCopyWithImpl<$Res>
    implements $LoginSessionReadyCopyWith<$Res> {
  _$LoginSessionReadyCopyWithImpl(this._self, this._then);

  final LoginSessionReady _self;
  final $Res Function(LoginSessionReady) _then;

/// Create a copy of LoginSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? configuration = null,}) {
  return _then(LoginSessionReady(
null == configuration ? _self.configuration : configuration // ignore: cast_nullable_to_non_nullable
as SessionConfiguration,
  ));
}

/// Create a copy of LoginSessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionConfigurationCopyWith<$Res> get configuration {
  
  return $SessionConfigurationCopyWith<$Res>(_self.configuration, (value) {
    return _then(_self.copyWith(configuration: value));
  });
}
}

/// @nodoc


class LoginSessionLoadError implements LoginSessionState {
  const LoginSessionLoadError({required this.kind,  List<ConfigurationIssue> issues = const []}): _issues = issues;
  

 final  SessionLoadFailureKind kind;
 final  List<ConfigurationIssue> _issues;
@JsonKey() List<ConfigurationIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of LoginSessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginSessionLoadErrorCopyWith<LoginSessionLoadError> get copyWith => _$LoginSessionLoadErrorCopyWithImpl<LoginSessionLoadError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginSessionLoadError&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.issues, _issues));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,const DeepCollectionEquality().hash(_issues));
}

@override
String toString() {
    return 'LoginSessionState.loadError(kind: $kind, issues: $issues)';
}


}

/// @nodoc
abstract mixin class $LoginSessionLoadErrorCopyWith<$Res> implements $LoginSessionStateCopyWith<$Res> {
  factory $LoginSessionLoadErrorCopyWith(LoginSessionLoadError value, $Res Function(LoginSessionLoadError) _then) = _$LoginSessionLoadErrorCopyWithImpl;
@useResult
$Res call({
 SessionLoadFailureKind kind, List<ConfigurationIssue> issues
});




}
/// @nodoc
class _$LoginSessionLoadErrorCopyWithImpl<$Res>
    implements $LoginSessionLoadErrorCopyWith<$Res> {
  _$LoginSessionLoadErrorCopyWithImpl(this._self, this._then);

  final LoginSessionLoadError _self;
  final $Res Function(LoginSessionLoadError) _then;

/// Create a copy of LoginSessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? issues = null,}) {
  return _then(LoginSessionLoadError(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SessionLoadFailureKind,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<ConfigurationIssue>,
  ));
}


}

// dart format on
