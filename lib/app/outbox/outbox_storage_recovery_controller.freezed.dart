// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outbox_storage_recovery_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutboxStorageRecoveryState {

 OutboxStorageRecoveryPhase get phase; OutboxStorageRecoveryFailure? get failure;
/// Create a copy of OutboxStorageRecoveryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxStorageRecoveryStateCopyWith<OutboxStorageRecoveryState> get copyWith => _$OutboxStorageRecoveryStateCopyWithImpl<OutboxStorageRecoveryState>(this as OutboxStorageRecoveryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutboxStorageRecoveryState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,phase,failure);

@override
String toString() {
  return 'OutboxStorageRecoveryState(phase: $phase, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OutboxStorageRecoveryStateCopyWith<$Res>  {
  factory $OutboxStorageRecoveryStateCopyWith(OutboxStorageRecoveryState value, $Res Function(OutboxStorageRecoveryState) _then) = _$OutboxStorageRecoveryStateCopyWithImpl;
@useResult
$Res call({
 OutboxStorageRecoveryPhase phase, OutboxStorageRecoveryFailure? failure
});




}
/// @nodoc
class _$OutboxStorageRecoveryStateCopyWithImpl<$Res>
    implements $OutboxStorageRecoveryStateCopyWith<$Res> {
  _$OutboxStorageRecoveryStateCopyWithImpl(this._self, this._then);

  final OutboxStorageRecoveryState _self;
  final $Res Function(OutboxStorageRecoveryState) _then;

/// Create a copy of OutboxStorageRecoveryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? failure = freezed,}) {
  return _then(OutboxStorageRecoveryState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as OutboxStorageRecoveryPhase,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as OutboxStorageRecoveryFailure?,
  ));
}

}


/// Adds pattern-matching-related methods to [OutboxStorageRecoveryState].
extension OutboxStorageRecoveryStatePatterns on OutboxStorageRecoveryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutboxStorageRecoveryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutboxStorageRecoveryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutboxStorageRecoveryState value)  $default,){
final _that = this;
switch (_that) {
case _OutboxStorageRecoveryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutboxStorageRecoveryState value)?  $default,){
final _that = this;
switch (_that) {
case _OutboxStorageRecoveryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OutboxStorageRecoveryPhase phase,  OutboxStorageRecoveryFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutboxStorageRecoveryState() when $default != null:
return $default(_that.phase,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OutboxStorageRecoveryPhase phase,  OutboxStorageRecoveryFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _OutboxStorageRecoveryState():
return $default(_that.phase,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OutboxStorageRecoveryPhase phase,  OutboxStorageRecoveryFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _OutboxStorageRecoveryState() when $default != null:
return $default(_that.phase,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _OutboxStorageRecoveryState implements OutboxStorageRecoveryState {
  const _OutboxStorageRecoveryState({this.phase = OutboxStorageRecoveryPhase.checking, this.failure});
  

@override@JsonKey() final  OutboxStorageRecoveryPhase phase;
@override final  OutboxStorageRecoveryFailure? failure;

/// Create a copy of OutboxStorageRecoveryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxStorageRecoveryStateCopyWith<_OutboxStorageRecoveryState> get copyWith => __$OutboxStorageRecoveryStateCopyWithImpl<_OutboxStorageRecoveryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutboxStorageRecoveryState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,phase,failure);

@override
String toString() {
  return 'OutboxStorageRecoveryState(phase: $phase, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$OutboxStorageRecoveryStateCopyWith<$Res> implements $OutboxStorageRecoveryStateCopyWith<$Res> {
  factory _$OutboxStorageRecoveryStateCopyWith(_OutboxStorageRecoveryState value, $Res Function(_OutboxStorageRecoveryState) _then) = __$OutboxStorageRecoveryStateCopyWithImpl;
@override @useResult
$Res call({
 OutboxStorageRecoveryPhase phase, OutboxStorageRecoveryFailure? failure
});




}
/// @nodoc
class __$OutboxStorageRecoveryStateCopyWithImpl<$Res>
    implements _$OutboxStorageRecoveryStateCopyWith<$Res> {
  __$OutboxStorageRecoveryStateCopyWithImpl(this._self, this._then);

  final _OutboxStorageRecoveryState _self;
  final $Res Function(_OutboxStorageRecoveryState) _then;

/// Create a copy of OutboxStorageRecoveryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? failure = freezed,}) {
  return _then(_OutboxStorageRecoveryState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as OutboxStorageRecoveryPhase,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as OutboxStorageRecoveryFailure?,
  ));
}


}

// dart format on
