// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'startup_controller.dart';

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
mixin _$StartupState {

 StartupPhase get phase; StartupStep? get activeStep; List<StartupStep> get completedSteps; AppConfig? get configuration; AuthenticationState? get authentication; StartupFailure? get failure;
/// Create a copy of StartupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartupStateCopyWith<StartupState> get copyWith => _$StartupStateCopyWithImpl<StartupState>(this as StartupState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StartupState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.activeStep, _this.activeStep) || other.activeStep == _this.activeStep)&&const DeepCollectionEquality().equals(other.completedSteps, _this.completedSteps)&&(identical(other.configuration, _this.configuration) || other.configuration == _this.configuration)&&(identical(other.authentication, _this.authentication) || other.authentication == _this.authentication)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as StartupState;
  return Object.hash(runtimeType,_this.phase,_this.activeStep,const DeepCollectionEquality().hash(_this.completedSteps),_this.configuration,_this.authentication,_this.failure);
}

@override
String toString() {
  final _this = this as StartupState;
  return 'StartupState(phase: ${_this.phase}, activeStep: ${_this.activeStep}, completedSteps: ${_this.completedSteps}, configuration: ${_this.configuration}, authentication: ${_this.authentication}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $StartupStateCopyWith<$Res>  {
  factory $StartupStateCopyWith(StartupState value, $Res Function(StartupState) _then) = _$StartupStateCopyWithImpl;
@useResult
$Res call({
 StartupPhase phase, StartupStep? activeStep, List<StartupStep> completedSteps, AppConfig? configuration, AuthenticationState? authentication, StartupFailure? failure
});


$StartupFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$StartupStateCopyWithImpl<$Res>
    implements $StartupStateCopyWith<$Res> {
  _$StartupStateCopyWithImpl(this._self, this._then);

  final StartupState _self;
  final $Res Function(StartupState) _then;

/// Create a copy of StartupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? activeStep = freezed,Object? completedSteps = null,Object? configuration = freezed,Object? authentication = freezed,Object? failure = freezed,}) {
  return _then(StartupState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as StartupPhase,activeStep: freezed == activeStep ? _self.activeStep : activeStep // ignore: cast_nullable_to_non_nullable
as StartupStep?,completedSteps: null == completedSteps ? _self.completedSteps : completedSteps // ignore: cast_nullable_to_non_nullable
as List<StartupStep>,configuration: freezed == configuration ? _self.configuration : configuration // ignore: cast_nullable_to_non_nullable
as AppConfig?,authentication: freezed == authentication ? _self.authentication : authentication // ignore: cast_nullable_to_non_nullable
as AuthenticationState?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as StartupFailure?,
  ));
}
/// Create a copy of StartupState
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


/// Adds pattern-matching-related methods to [StartupState].
extension StartupStatePatterns on StartupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartupState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartupState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartupState value)  $default,){
final _that = this;
switch (_that) {
case _StartupState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartupState value)?  $default,){
final _that = this;
switch (_that) {
case _StartupState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StartupPhase phase,  StartupStep? activeStep,  List<StartupStep> completedSteps,  AppConfig? configuration,  AuthenticationState? authentication,  StartupFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartupState() when $default != null:
return $default(_that.phase,_that.activeStep,_that.completedSteps,_that.configuration,_that.authentication,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StartupPhase phase,  StartupStep? activeStep,  List<StartupStep> completedSteps,  AppConfig? configuration,  AuthenticationState? authentication,  StartupFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _StartupState():
return $default(_that.phase,_that.activeStep,_that.completedSteps,_that.configuration,_that.authentication,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StartupPhase phase,  StartupStep? activeStep,  List<StartupStep> completedSteps,  AppConfig? configuration,  AuthenticationState? authentication,  StartupFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _StartupState() when $default != null:
return $default(_that.phase,_that.activeStep,_that.completedSteps,_that.configuration,_that.authentication,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _StartupState implements StartupState {
  const _StartupState({this.phase = StartupPhase.idle, this.activeStep,  List<StartupStep> completedSteps = const [], this.configuration, this.authentication, this.failure}): _completedSteps = completedSteps;
  

@override@JsonKey() final  StartupPhase phase;
@override final  StartupStep? activeStep;
 final  List<StartupStep> _completedSteps;
@override@JsonKey() List<StartupStep> get completedSteps {
  if (_completedSteps is EqualUnmodifiableListView) return _completedSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_completedSteps);
}

@override final  AppConfig? configuration;
@override final  AuthenticationState? authentication;
@override final  StartupFailure? failure;

/// Create a copy of StartupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartupStateCopyWith<_StartupState> get copyWith => __$StartupStateCopyWithImpl<_StartupState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartupState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.activeStep, activeStep) || other.activeStep == activeStep)&&const DeepCollectionEquality().equals(other.completedSteps, _completedSteps)&&(identical(other.configuration, configuration) || other.configuration == configuration)&&(identical(other.authentication, authentication) || other.authentication == authentication)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,activeStep,const DeepCollectionEquality().hash(_completedSteps),configuration,authentication,failure);
}

@override
String toString() {
    return 'StartupState(phase: $phase, activeStep: $activeStep, completedSteps: $completedSteps, configuration: $configuration, authentication: $authentication, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$StartupStateCopyWith<$Res> implements $StartupStateCopyWith<$Res> {
  factory _$StartupStateCopyWith(_StartupState value, $Res Function(_StartupState) _then) = __$StartupStateCopyWithImpl;
@override @useResult
$Res call({
 StartupPhase phase, StartupStep? activeStep, List<StartupStep> completedSteps, AppConfig? configuration, AuthenticationState? authentication, StartupFailure? failure
});


@override $StartupFailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$StartupStateCopyWithImpl<$Res>
    implements _$StartupStateCopyWith<$Res> {
  __$StartupStateCopyWithImpl(this._self, this._then);

  final _StartupState _self;
  final $Res Function(_StartupState) _then;

/// Create a copy of StartupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? activeStep = freezed,Object? completedSteps = null,Object? configuration = freezed,Object? authentication = freezed,Object? failure = freezed,}) {
  return _then(_StartupState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as StartupPhase,activeStep: freezed == activeStep ? _self.activeStep : activeStep // ignore: cast_nullable_to_non_nullable
as StartupStep?,completedSteps: null == completedSteps ? _self._completedSteps : completedSteps // ignore: cast_nullable_to_non_nullable
as List<StartupStep>,configuration: freezed == configuration ? _self.configuration : configuration // ignore: cast_nullable_to_non_nullable
as AppConfig?,authentication: freezed == authentication ? _self.authentication : authentication // ignore: cast_nullable_to_non_nullable
as AuthenticationState?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as StartupFailure?,
  ));
}

/// Create a copy of StartupState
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

// dart format on
