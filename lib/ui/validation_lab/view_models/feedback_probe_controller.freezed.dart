// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feedback_probe_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeedbackProbeState {

 FeedbackProbePhase get phase; FeedbackProbeFixture get fixture; Duration get elapsed; String? get failureType;
/// Create a copy of FeedbackProbeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedbackProbeStateCopyWith<FeedbackProbeState> get copyWith => _$FeedbackProbeStateCopyWithImpl<FeedbackProbeState>(this as FeedbackProbeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedbackProbeState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.fixture, fixture) || other.fixture == fixture)&&(identical(other.elapsed, elapsed) || other.elapsed == elapsed)&&(identical(other.failureType, failureType) || other.failureType == failureType));
}


@override
int get hashCode => Object.hash(runtimeType,phase,fixture,elapsed,failureType);

@override
String toString() {
  return 'FeedbackProbeState(phase: $phase, fixture: $fixture, elapsed: $elapsed, failureType: $failureType)';
}


}

/// @nodoc
abstract mixin class $FeedbackProbeStateCopyWith<$Res>  {
  factory $FeedbackProbeStateCopyWith(FeedbackProbeState value, $Res Function(FeedbackProbeState) _then) = _$FeedbackProbeStateCopyWithImpl;
@useResult
$Res call({
 FeedbackProbePhase phase, FeedbackProbeFixture fixture, Duration elapsed, String? failureType
});




}
/// @nodoc
class _$FeedbackProbeStateCopyWithImpl<$Res>
    implements $FeedbackProbeStateCopyWith<$Res> {
  _$FeedbackProbeStateCopyWithImpl(this._self, this._then);

  final FeedbackProbeState _self;
  final $Res Function(FeedbackProbeState) _then;

/// Create a copy of FeedbackProbeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? fixture = null,Object? elapsed = null,Object? failureType = freezed,}) {
  return _then(_self.copyWith(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as FeedbackProbePhase,fixture: null == fixture ? _self.fixture : fixture // ignore: cast_nullable_to_non_nullable
as FeedbackProbeFixture,elapsed: null == elapsed ? _self.elapsed : elapsed // ignore: cast_nullable_to_non_nullable
as Duration,failureType: freezed == failureType ? _self.failureType : failureType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedbackProbeState].
extension FeedbackProbeStatePatterns on FeedbackProbeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedbackProbeState value)?  $default,{TResult Function( _FeedbackProbeStateIdle value)?  idle,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedbackProbeState() when $default != null:
return $default(_that);case _FeedbackProbeStateIdle() when idle != null:
return idle(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedbackProbeState value)  $default,{required TResult Function( _FeedbackProbeStateIdle value)  idle,}){
final _that = this;
switch (_that) {
case _FeedbackProbeState():
return $default(_that);case _FeedbackProbeStateIdle():
return idle(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedbackProbeState value)?  $default,{TResult? Function( _FeedbackProbeStateIdle value)?  idle,}){
final _that = this;
switch (_that) {
case _FeedbackProbeState() when $default != null:
return $default(_that);case _FeedbackProbeStateIdle() when idle != null:
return idle(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FeedbackProbePhase phase,  FeedbackProbeFixture fixture,  Duration elapsed,  String? failureType)?  $default,{TResult Function( FeedbackProbePhase phase,  FeedbackProbeFixture fixture,  Duration elapsed,  String? failureType)?  idle,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedbackProbeState() when $default != null:
return $default(_that.phase,_that.fixture,_that.elapsed,_that.failureType);case _FeedbackProbeStateIdle() when idle != null:
return idle(_that.phase,_that.fixture,_that.elapsed,_that.failureType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FeedbackProbePhase phase,  FeedbackProbeFixture fixture,  Duration elapsed,  String? failureType)  $default,{required TResult Function( FeedbackProbePhase phase,  FeedbackProbeFixture fixture,  Duration elapsed,  String? failureType)  idle,}) {final _that = this;
switch (_that) {
case _FeedbackProbeState():
return $default(_that.phase,_that.fixture,_that.elapsed,_that.failureType);case _FeedbackProbeStateIdle():
return idle(_that.phase,_that.fixture,_that.elapsed,_that.failureType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FeedbackProbePhase phase,  FeedbackProbeFixture fixture,  Duration elapsed,  String? failureType)?  $default,{TResult? Function( FeedbackProbePhase phase,  FeedbackProbeFixture fixture,  Duration elapsed,  String? failureType)?  idle,}) {final _that = this;
switch (_that) {
case _FeedbackProbeState() when $default != null:
return $default(_that.phase,_that.fixture,_that.elapsed,_that.failureType);case _FeedbackProbeStateIdle() when idle != null:
return idle(_that.phase,_that.fixture,_that.elapsed,_that.failureType);case _:
  return null;

}
}

}

/// @nodoc


class _FeedbackProbeState extends FeedbackProbeState {
  const _FeedbackProbeState({required this.phase, required this.fixture, required this.elapsed, this.failureType}): super._();
  

@override final  FeedbackProbePhase phase;
@override final  FeedbackProbeFixture fixture;
@override final  Duration elapsed;
@override final  String? failureType;

/// Create a copy of FeedbackProbeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedbackProbeStateCopyWith<_FeedbackProbeState> get copyWith => __$FeedbackProbeStateCopyWithImpl<_FeedbackProbeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedbackProbeState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.fixture, fixture) || other.fixture == fixture)&&(identical(other.elapsed, elapsed) || other.elapsed == elapsed)&&(identical(other.failureType, failureType) || other.failureType == failureType));
}


@override
int get hashCode => Object.hash(runtimeType,phase,fixture,elapsed,failureType);

@override
String toString() {
  return 'FeedbackProbeState(phase: $phase, fixture: $fixture, elapsed: $elapsed, failureType: $failureType)';
}


}

/// @nodoc
abstract mixin class _$FeedbackProbeStateCopyWith<$Res> implements $FeedbackProbeStateCopyWith<$Res> {
  factory _$FeedbackProbeStateCopyWith(_FeedbackProbeState value, $Res Function(_FeedbackProbeState) _then) = __$FeedbackProbeStateCopyWithImpl;
@override @useResult
$Res call({
 FeedbackProbePhase phase, FeedbackProbeFixture fixture, Duration elapsed, String? failureType
});




}
/// @nodoc
class __$FeedbackProbeStateCopyWithImpl<$Res>
    implements _$FeedbackProbeStateCopyWith<$Res> {
  __$FeedbackProbeStateCopyWithImpl(this._self, this._then);

  final _FeedbackProbeState _self;
  final $Res Function(_FeedbackProbeState) _then;

/// Create a copy of FeedbackProbeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? fixture = null,Object? elapsed = null,Object? failureType = freezed,}) {
  return _then(_FeedbackProbeState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as FeedbackProbePhase,fixture: null == fixture ? _self.fixture : fixture // ignore: cast_nullable_to_non_nullable
as FeedbackProbeFixture,elapsed: null == elapsed ? _self.elapsed : elapsed // ignore: cast_nullable_to_non_nullable
as Duration,failureType: freezed == failureType ? _self.failureType : failureType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _FeedbackProbeStateIdle extends FeedbackProbeState {
  const _FeedbackProbeStateIdle({this.phase = FeedbackProbePhase.idle, this.fixture = FeedbackProbeFixture.audioAndHaptic, this.elapsed = Duration.zero, this.failureType}): super._();
  

@override@JsonKey() final  FeedbackProbePhase phase;
@override@JsonKey() final  FeedbackProbeFixture fixture;
@override@JsonKey() final  Duration elapsed;
@override final  String? failureType;

/// Create a copy of FeedbackProbeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedbackProbeStateIdleCopyWith<_FeedbackProbeStateIdle> get copyWith => __$FeedbackProbeStateIdleCopyWithImpl<_FeedbackProbeStateIdle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedbackProbeStateIdle&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.fixture, fixture) || other.fixture == fixture)&&(identical(other.elapsed, elapsed) || other.elapsed == elapsed)&&(identical(other.failureType, failureType) || other.failureType == failureType));
}


@override
int get hashCode => Object.hash(runtimeType,phase,fixture,elapsed,failureType);

@override
String toString() {
  return 'FeedbackProbeState.idle(phase: $phase, fixture: $fixture, elapsed: $elapsed, failureType: $failureType)';
}


}

/// @nodoc
abstract mixin class _$FeedbackProbeStateIdleCopyWith<$Res> implements $FeedbackProbeStateCopyWith<$Res> {
  factory _$FeedbackProbeStateIdleCopyWith(_FeedbackProbeStateIdle value, $Res Function(_FeedbackProbeStateIdle) _then) = __$FeedbackProbeStateIdleCopyWithImpl;
@override @useResult
$Res call({
 FeedbackProbePhase phase, FeedbackProbeFixture fixture, Duration elapsed, String? failureType
});




}
/// @nodoc
class __$FeedbackProbeStateIdleCopyWithImpl<$Res>
    implements _$FeedbackProbeStateIdleCopyWith<$Res> {
  __$FeedbackProbeStateIdleCopyWithImpl(this._self, this._then);

  final _FeedbackProbeStateIdle _self;
  final $Res Function(_FeedbackProbeStateIdle) _then;

/// Create a copy of FeedbackProbeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? fixture = null,Object? elapsed = null,Object? failureType = freezed,}) {
  return _then(_FeedbackProbeStateIdle(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as FeedbackProbePhase,fixture: null == fixture ? _self.fixture : fixture // ignore: cast_nullable_to_non_nullable
as FeedbackProbeFixture,elapsed: null == elapsed ? _self.elapsed : elapsed // ignore: cast_nullable_to_non_nullable
as Duration,failureType: freezed == failureType ? _self.failureType : failureType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
