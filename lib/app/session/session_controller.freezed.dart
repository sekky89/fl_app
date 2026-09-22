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
mixin _$SessionState {

 SessionStatus get status; LoginSessionId? get sessionId; SessionConfiguration? get configuration; List<ConfigurationIssue> get issues;
/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionStateCopyWith<SessionState> get copyWith => _$SessionStateCopyWithImpl<SessionState>(this as SessionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.configuration, _this.configuration) || other.configuration == _this.configuration)&&const DeepCollectionEquality().equals(other.issues, _this.issues));
}


@override
int get hashCode {
  final _this = this as SessionState;
  return Object.hash(runtimeType,_this.status,_this.sessionId,_this.configuration,const DeepCollectionEquality().hash(_this.issues));
}

@override
String toString() {
  final _this = this as SessionState;
  return 'SessionState(status: ${_this.status}, sessionId: ${_this.sessionId}, configuration: ${_this.configuration}, issues: ${_this.issues})';
}


}

/// @nodoc
abstract mixin class $SessionStateCopyWith<$Res>  {
  factory $SessionStateCopyWith(SessionState value, $Res Function(SessionState) _then) = _$SessionStateCopyWithImpl;
@useResult
$Res call({
 SessionStatus status, LoginSessionId sessionId, SessionConfiguration configuration, List<ConfigurationIssue> issues
});


$SessionConfigurationCopyWith<$Res>? get configuration;

}
/// @nodoc
class _$SessionStateCopyWithImpl<$Res>
    implements $SessionStateCopyWith<$Res> {
  _$SessionStateCopyWithImpl(this._self, this._then);

  final SessionState _self;
  final $Res Function(SessionState) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? sessionId = null,Object? configuration = null,Object? issues = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,sessionId: null == sessionId ? _self.sessionId! : sessionId // ignore: cast_nullable_to_non_nullable
as LoginSessionId,configuration: null == configuration ? _self.configuration! : configuration // ignore: cast_nullable_to_non_nullable
as SessionConfiguration,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<ConfigurationIssue>,
  ));
}
/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionConfigurationCopyWith<$Res>? get configuration {
    if (_self.configuration == null) {
    return null;
  }

  return $SessionConfigurationCopyWith<$Res>(_self.configuration!, (value) {
    return _then(_self.copyWith(configuration: value));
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SessionSplash value)?  splash,TResult Function( SessionUnauthenticated value)?  unauthenticated,TResult Function( SessionLoading value)?  loading,TResult Function( SessionReady value)?  ready,TResult Function( SessionConfigurationError value)?  configurationError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SessionSplash() when splash != null:
return splash(_that);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case SessionLoading() when loading != null:
return loading(_that);case SessionReady() when ready != null:
return ready(_that);case SessionConfigurationError() when configurationError != null:
return configurationError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SessionSplash value)  splash,required TResult Function( SessionUnauthenticated value)  unauthenticated,required TResult Function( SessionLoading value)  loading,required TResult Function( SessionReady value)  ready,required TResult Function( SessionConfigurationError value)  configurationError,}){
final _that = this;
switch (_that) {
case SessionSplash():
return splash(_that);case SessionUnauthenticated():
return unauthenticated(_that);case SessionLoading():
return loading(_that);case SessionReady():
return ready(_that);case SessionConfigurationError():
return configurationError(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SessionSplash value)?  splash,TResult? Function( SessionUnauthenticated value)?  unauthenticated,TResult? Function( SessionLoading value)?  loading,TResult? Function( SessionReady value)?  ready,TResult? Function( SessionConfigurationError value)?  configurationError,}){
final _that = this;
switch (_that) {
case SessionSplash() when splash != null:
return splash(_that);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that);case SessionLoading() when loading != null:
return loading(_that);case SessionReady() when ready != null:
return ready(_that);case SessionConfigurationError() when configurationError != null:
return configurationError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration,  List<ConfigurationIssue> issues)?  splash,TResult Function( SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration,  List<ConfigurationIssue> issues)?  unauthenticated,TResult Function( SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration,  List<ConfigurationIssue> issues)?  loading,TResult Function( LoginSessionId sessionId,  SessionConfiguration configuration,  SessionStatus status,  List<ConfigurationIssue> issues)?  ready,TResult Function( List<ConfigurationIssue> issues,  SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration)?  configurationError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SessionSplash() when splash != null:
return splash(_that.status,_that.sessionId,_that.configuration,_that.issues);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.status,_that.sessionId,_that.configuration,_that.issues);case SessionLoading() when loading != null:
return loading(_that.status,_that.sessionId,_that.configuration,_that.issues);case SessionReady() when ready != null:
return ready(_that.sessionId,_that.configuration,_that.status,_that.issues);case SessionConfigurationError() when configurationError != null:
return configurationError(_that.issues,_that.status,_that.sessionId,_that.configuration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration,  List<ConfigurationIssue> issues)  splash,required TResult Function( SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration,  List<ConfigurationIssue> issues)  unauthenticated,required TResult Function( SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration,  List<ConfigurationIssue> issues)  loading,required TResult Function( LoginSessionId sessionId,  SessionConfiguration configuration,  SessionStatus status,  List<ConfigurationIssue> issues)  ready,required TResult Function( List<ConfigurationIssue> issues,  SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration)  configurationError,}) {final _that = this;
switch (_that) {
case SessionSplash():
return splash(_that.status,_that.sessionId,_that.configuration,_that.issues);case SessionUnauthenticated():
return unauthenticated(_that.status,_that.sessionId,_that.configuration,_that.issues);case SessionLoading():
return loading(_that.status,_that.sessionId,_that.configuration,_that.issues);case SessionReady():
return ready(_that.sessionId,_that.configuration,_that.status,_that.issues);case SessionConfigurationError():
return configurationError(_that.issues,_that.status,_that.sessionId,_that.configuration);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration,  List<ConfigurationIssue> issues)?  splash,TResult? Function( SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration,  List<ConfigurationIssue> issues)?  unauthenticated,TResult? Function( SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration,  List<ConfigurationIssue> issues)?  loading,TResult? Function( LoginSessionId sessionId,  SessionConfiguration configuration,  SessionStatus status,  List<ConfigurationIssue> issues)?  ready,TResult? Function( List<ConfigurationIssue> issues,  SessionStatus status,  LoginSessionId? sessionId,  SessionConfiguration? configuration)?  configurationError,}) {final _that = this;
switch (_that) {
case SessionSplash() when splash != null:
return splash(_that.status,_that.sessionId,_that.configuration,_that.issues);case SessionUnauthenticated() when unauthenticated != null:
return unauthenticated(_that.status,_that.sessionId,_that.configuration,_that.issues);case SessionLoading() when loading != null:
return loading(_that.status,_that.sessionId,_that.configuration,_that.issues);case SessionReady() when ready != null:
return ready(_that.sessionId,_that.configuration,_that.status,_that.issues);case SessionConfigurationError() when configurationError != null:
return configurationError(_that.issues,_that.status,_that.sessionId,_that.configuration);case _:
  return null;

}
}

}

/// @nodoc


class SessionSplash implements SessionState {
  const SessionSplash({this.status = SessionStatus.splash, this.sessionId, this.configuration,  List<ConfigurationIssue> issues = const []}): _issues = issues;
  

@override@JsonKey() final  SessionStatus status;
@override final  LoginSessionId? sessionId;
@override final  SessionConfiguration? configuration;
 final  List<ConfigurationIssue> _issues;
@override@JsonKey() List<ConfigurationIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionSplashCopyWith<SessionSplash> get copyWith => _$SessionSplashCopyWithImpl<SessionSplash>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionSplash&&(identical(other.status, status) || other.status == status)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.configuration, configuration) || other.configuration == configuration)&&const DeepCollectionEquality().equals(other.issues, _issues));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,sessionId,configuration,const DeepCollectionEquality().hash(_issues));
}

@override
String toString() {
    return 'SessionState.splash(status: $status, sessionId: $sessionId, configuration: $configuration, issues: $issues)';
}


}

/// @nodoc
abstract mixin class $SessionSplashCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionSplashCopyWith(SessionSplash value, $Res Function(SessionSplash) _then) = _$SessionSplashCopyWithImpl;
@override @useResult
$Res call({
 SessionStatus status, LoginSessionId? sessionId, SessionConfiguration? configuration, List<ConfigurationIssue> issues
});


@override $SessionConfigurationCopyWith<$Res>? get configuration;

}
/// @nodoc
class _$SessionSplashCopyWithImpl<$Res>
    implements $SessionSplashCopyWith<$Res> {
  _$SessionSplashCopyWithImpl(this._self, this._then);

  final SessionSplash _self;
  final $Res Function(SessionSplash) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? sessionId = freezed,Object? configuration = freezed,Object? issues = null,}) {
  return _then(SessionSplash(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as LoginSessionId?,configuration: freezed == configuration ? _self.configuration : configuration // ignore: cast_nullable_to_non_nullable
as SessionConfiguration?,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<ConfigurationIssue>,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionConfigurationCopyWith<$Res>? get configuration {
    if (_self.configuration == null) {
    return null;
  }

  return $SessionConfigurationCopyWith<$Res>(_self.configuration!, (value) {
    return _then(_self.copyWith(configuration: value));
  });
}
}

/// @nodoc


class SessionUnauthenticated implements SessionState {
  const SessionUnauthenticated({this.status = SessionStatus.unauthenticated, this.sessionId, this.configuration,  List<ConfigurationIssue> issues = const []}): _issues = issues;
  

@override@JsonKey() final  SessionStatus status;
@override final  LoginSessionId? sessionId;
@override final  SessionConfiguration? configuration;
 final  List<ConfigurationIssue> _issues;
@override@JsonKey() List<ConfigurationIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionUnauthenticatedCopyWith<SessionUnauthenticated> get copyWith => _$SessionUnauthenticatedCopyWithImpl<SessionUnauthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionUnauthenticated&&(identical(other.status, status) || other.status == status)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.configuration, configuration) || other.configuration == configuration)&&const DeepCollectionEquality().equals(other.issues, _issues));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,sessionId,configuration,const DeepCollectionEquality().hash(_issues));
}

@override
String toString() {
    return 'SessionState.unauthenticated(status: $status, sessionId: $sessionId, configuration: $configuration, issues: $issues)';
}


}

/// @nodoc
abstract mixin class $SessionUnauthenticatedCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionUnauthenticatedCopyWith(SessionUnauthenticated value, $Res Function(SessionUnauthenticated) _then) = _$SessionUnauthenticatedCopyWithImpl;
@override @useResult
$Res call({
 SessionStatus status, LoginSessionId? sessionId, SessionConfiguration? configuration, List<ConfigurationIssue> issues
});


@override $SessionConfigurationCopyWith<$Res>? get configuration;

}
/// @nodoc
class _$SessionUnauthenticatedCopyWithImpl<$Res>
    implements $SessionUnauthenticatedCopyWith<$Res> {
  _$SessionUnauthenticatedCopyWithImpl(this._self, this._then);

  final SessionUnauthenticated _self;
  final $Res Function(SessionUnauthenticated) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? sessionId = freezed,Object? configuration = freezed,Object? issues = null,}) {
  return _then(SessionUnauthenticated(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as LoginSessionId?,configuration: freezed == configuration ? _self.configuration : configuration // ignore: cast_nullable_to_non_nullable
as SessionConfiguration?,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<ConfigurationIssue>,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionConfigurationCopyWith<$Res>? get configuration {
    if (_self.configuration == null) {
    return null;
  }

  return $SessionConfigurationCopyWith<$Res>(_self.configuration!, (value) {
    return _then(_self.copyWith(configuration: value));
  });
}
}

/// @nodoc


class SessionLoading implements SessionState {
  const SessionLoading({this.status = SessionStatus.loading, this.sessionId, this.configuration,  List<ConfigurationIssue> issues = const []}): _issues = issues;
  

@override@JsonKey() final  SessionStatus status;
@override final  LoginSessionId? sessionId;
@override final  SessionConfiguration? configuration;
 final  List<ConfigurationIssue> _issues;
@override@JsonKey() List<ConfigurationIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionLoadingCopyWith<SessionLoading> get copyWith => _$SessionLoadingCopyWithImpl<SessionLoading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionLoading&&(identical(other.status, status) || other.status == status)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.configuration, configuration) || other.configuration == configuration)&&const DeepCollectionEquality().equals(other.issues, _issues));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,sessionId,configuration,const DeepCollectionEquality().hash(_issues));
}

@override
String toString() {
    return 'SessionState.loading(status: $status, sessionId: $sessionId, configuration: $configuration, issues: $issues)';
}


}

/// @nodoc
abstract mixin class $SessionLoadingCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionLoadingCopyWith(SessionLoading value, $Res Function(SessionLoading) _then) = _$SessionLoadingCopyWithImpl;
@override @useResult
$Res call({
 SessionStatus status, LoginSessionId? sessionId, SessionConfiguration? configuration, List<ConfigurationIssue> issues
});


@override $SessionConfigurationCopyWith<$Res>? get configuration;

}
/// @nodoc
class _$SessionLoadingCopyWithImpl<$Res>
    implements $SessionLoadingCopyWith<$Res> {
  _$SessionLoadingCopyWithImpl(this._self, this._then);

  final SessionLoading _self;
  final $Res Function(SessionLoading) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? sessionId = freezed,Object? configuration = freezed,Object? issues = null,}) {
  return _then(SessionLoading(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as LoginSessionId?,configuration: freezed == configuration ? _self.configuration : configuration // ignore: cast_nullable_to_non_nullable
as SessionConfiguration?,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<ConfigurationIssue>,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionConfigurationCopyWith<$Res>? get configuration {
    if (_self.configuration == null) {
    return null;
  }

  return $SessionConfigurationCopyWith<$Res>(_self.configuration!, (value) {
    return _then(_self.copyWith(configuration: value));
  });
}
}

/// @nodoc


class SessionReady implements SessionState {
  const SessionReady(this.sessionId, this.configuration, {this.status = SessionStatus.ready,  List<ConfigurationIssue> issues = const []}): _issues = issues;
  

@override final  LoginSessionId sessionId;
@override final  SessionConfiguration configuration;
@override@JsonKey() final  SessionStatus status;
 final  List<ConfigurationIssue> _issues;
@override@JsonKey() List<ConfigurationIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}


/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionReadyCopyWith<SessionReady> get copyWith => _$SessionReadyCopyWithImpl<SessionReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionReady&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.configuration, configuration) || other.configuration == configuration)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.issues, _issues));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,configuration,status,const DeepCollectionEquality().hash(_issues));
}

@override
String toString() {
    return 'SessionState.ready(sessionId: $sessionId, configuration: $configuration, status: $status, issues: $issues)';
}


}

/// @nodoc
abstract mixin class $SessionReadyCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionReadyCopyWith(SessionReady value, $Res Function(SessionReady) _then) = _$SessionReadyCopyWithImpl;
@override @useResult
$Res call({
 LoginSessionId sessionId, SessionConfiguration configuration, SessionStatus status, List<ConfigurationIssue> issues
});


@override $SessionConfigurationCopyWith<$Res> get configuration;

}
/// @nodoc
class _$SessionReadyCopyWithImpl<$Res>
    implements $SessionReadyCopyWith<$Res> {
  _$SessionReadyCopyWithImpl(this._self, this._then);

  final SessionReady _self;
  final $Res Function(SessionReady) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? configuration = null,Object? status = null,Object? issues = null,}) {
  return _then(SessionReady(
null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as LoginSessionId,null == configuration ? _self.configuration : configuration // ignore: cast_nullable_to_non_nullable
as SessionConfiguration,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,issues: null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<ConfigurationIssue>,
  ));
}

/// Create a copy of SessionState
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


class SessionConfigurationError implements SessionState {
  const SessionConfigurationError( List<ConfigurationIssue> issues, {this.status = SessionStatus.configurationError, this.sessionId, this.configuration}): _issues = issues;
  

 final  List<ConfigurationIssue> _issues;
@override List<ConfigurationIssue> get issues {
  if (_issues is EqualUnmodifiableListView) return _issues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_issues);
}

@override@JsonKey() final  SessionStatus status;
@override final  LoginSessionId? sessionId;
@override final  SessionConfiguration? configuration;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionConfigurationErrorCopyWith<SessionConfigurationError> get copyWith => _$SessionConfigurationErrorCopyWithImpl<SessionConfigurationError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionConfigurationError&&const DeepCollectionEquality().equals(other.issues, _issues)&&(identical(other.status, status) || other.status == status)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.configuration, configuration) || other.configuration == configuration));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_issues),status,sessionId,configuration);
}

@override
String toString() {
    return 'SessionState.configurationError(issues: $issues, status: $status, sessionId: $sessionId, configuration: $configuration)';
}


}

/// @nodoc
abstract mixin class $SessionConfigurationErrorCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory $SessionConfigurationErrorCopyWith(SessionConfigurationError value, $Res Function(SessionConfigurationError) _then) = _$SessionConfigurationErrorCopyWithImpl;
@override @useResult
$Res call({
 List<ConfigurationIssue> issues, SessionStatus status, LoginSessionId? sessionId, SessionConfiguration? configuration
});


@override $SessionConfigurationCopyWith<$Res>? get configuration;

}
/// @nodoc
class _$SessionConfigurationErrorCopyWithImpl<$Res>
    implements $SessionConfigurationErrorCopyWith<$Res> {
  _$SessionConfigurationErrorCopyWithImpl(this._self, this._then);

  final SessionConfigurationError _self;
  final $Res Function(SessionConfigurationError) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? issues = null,Object? status = null,Object? sessionId = freezed,Object? configuration = freezed,}) {
  return _then(SessionConfigurationError(
null == issues ? _self._issues : issues // ignore: cast_nullable_to_non_nullable
as List<ConfigurationIssue>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SessionStatus,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as LoginSessionId?,configuration: freezed == configuration ? _self.configuration : configuration // ignore: cast_nullable_to_non_nullable
as SessionConfiguration?,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionConfigurationCopyWith<$Res>? get configuration {
    if (_self.configuration == null) {
    return null;
  }

  return $SessionConfigurationCopyWith<$Res>(_self.configuration!, (value) {
    return _then(_self.copyWith(configuration: value));
  });
}
}

// dart format on
