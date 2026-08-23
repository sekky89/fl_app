// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'large_list_lab_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LargeListLabState {

 LargeListLoadPhase get phase; int get selectedRecordCount; int get loadedRecordCount; bool get reachedEnd;
/// Create a copy of LargeListLabState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LargeListLabStateCopyWith<LargeListLabState> get copyWith => _$LargeListLabStateCopyWithImpl<LargeListLabState>(this as LargeListLabState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LargeListLabState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.selectedRecordCount, selectedRecordCount) || other.selectedRecordCount == selectedRecordCount)&&(identical(other.loadedRecordCount, loadedRecordCount) || other.loadedRecordCount == loadedRecordCount)&&(identical(other.reachedEnd, reachedEnd) || other.reachedEnd == reachedEnd));
}


@override
int get hashCode => Object.hash(runtimeType,phase,selectedRecordCount,loadedRecordCount,reachedEnd);

@override
String toString() {
  return 'LargeListLabState(phase: $phase, selectedRecordCount: $selectedRecordCount, loadedRecordCount: $loadedRecordCount, reachedEnd: $reachedEnd)';
}


}

/// @nodoc
abstract mixin class $LargeListLabStateCopyWith<$Res>  {
  factory $LargeListLabStateCopyWith(LargeListLabState value, $Res Function(LargeListLabState) _then) = _$LargeListLabStateCopyWithImpl;
@useResult
$Res call({
 LargeListLoadPhase phase, int selectedRecordCount, int loadedRecordCount, bool reachedEnd
});




}
/// @nodoc
class _$LargeListLabStateCopyWithImpl<$Res>
    implements $LargeListLabStateCopyWith<$Res> {
  _$LargeListLabStateCopyWithImpl(this._self, this._then);

  final LargeListLabState _self;
  final $Res Function(LargeListLabState) _then;

/// Create a copy of LargeListLabState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? selectedRecordCount = null,Object? loadedRecordCount = null,Object? reachedEnd = null,}) {
  return _then(LargeListLabState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as LargeListLoadPhase,selectedRecordCount: null == selectedRecordCount ? _self.selectedRecordCount : selectedRecordCount // ignore: cast_nullable_to_non_nullable
as int,loadedRecordCount: null == loadedRecordCount ? _self.loadedRecordCount : loadedRecordCount // ignore: cast_nullable_to_non_nullable
as int,reachedEnd: null == reachedEnd ? _self.reachedEnd : reachedEnd // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LargeListLabState].
extension LargeListLabStatePatterns on LargeListLabState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LargeListLabState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LargeListLabState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LargeListLabState value)  $default,){
final _that = this;
switch (_that) {
case _LargeListLabState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LargeListLabState value)?  $default,){
final _that = this;
switch (_that) {
case _LargeListLabState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LargeListLoadPhase phase,  int selectedRecordCount,  int loadedRecordCount,  bool reachedEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LargeListLabState() when $default != null:
return $default(_that.phase,_that.selectedRecordCount,_that.loadedRecordCount,_that.reachedEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LargeListLoadPhase phase,  int selectedRecordCount,  int loadedRecordCount,  bool reachedEnd)  $default,) {final _that = this;
switch (_that) {
case _LargeListLabState():
return $default(_that.phase,_that.selectedRecordCount,_that.loadedRecordCount,_that.reachedEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LargeListLoadPhase phase,  int selectedRecordCount,  int loadedRecordCount,  bool reachedEnd)?  $default,) {final _that = this;
switch (_that) {
case _LargeListLabState() when $default != null:
return $default(_that.phase,_that.selectedRecordCount,_that.loadedRecordCount,_that.reachedEnd);case _:
  return null;

}
}

}

/// @nodoc


class _LargeListLabState implements LargeListLabState {
  const _LargeListLabState({this.phase = LargeListLoadPhase.idle, this.selectedRecordCount = 3000, this.loadedRecordCount = 0, this.reachedEnd = false});
  

@override@JsonKey() final  LargeListLoadPhase phase;
@override@JsonKey() final  int selectedRecordCount;
@override@JsonKey() final  int loadedRecordCount;
@override@JsonKey() final  bool reachedEnd;

/// Create a copy of LargeListLabState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LargeListLabStateCopyWith<_LargeListLabState> get copyWith => __$LargeListLabStateCopyWithImpl<_LargeListLabState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LargeListLabState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.selectedRecordCount, selectedRecordCount) || other.selectedRecordCount == selectedRecordCount)&&(identical(other.loadedRecordCount, loadedRecordCount) || other.loadedRecordCount == loadedRecordCount)&&(identical(other.reachedEnd, reachedEnd) || other.reachedEnd == reachedEnd));
}


@override
int get hashCode => Object.hash(runtimeType,phase,selectedRecordCount,loadedRecordCount,reachedEnd);

@override
String toString() {
  return 'LargeListLabState(phase: $phase, selectedRecordCount: $selectedRecordCount, loadedRecordCount: $loadedRecordCount, reachedEnd: $reachedEnd)';
}


}

/// @nodoc
abstract mixin class _$LargeListLabStateCopyWith<$Res> implements $LargeListLabStateCopyWith<$Res> {
  factory _$LargeListLabStateCopyWith(_LargeListLabState value, $Res Function(_LargeListLabState) _then) = __$LargeListLabStateCopyWithImpl;
@override @useResult
$Res call({
 LargeListLoadPhase phase, int selectedRecordCount, int loadedRecordCount, bool reachedEnd
});




}
/// @nodoc
class __$LargeListLabStateCopyWithImpl<$Res>
    implements _$LargeListLabStateCopyWith<$Res> {
  __$LargeListLabStateCopyWithImpl(this._self, this._then);

  final _LargeListLabState _self;
  final $Res Function(_LargeListLabState) _then;

/// Create a copy of LargeListLabState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? selectedRecordCount = null,Object? loadedRecordCount = null,Object? reachedEnd = null,}) {
  return _then(_LargeListLabState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as LargeListLoadPhase,selectedRecordCount: null == selectedRecordCount ? _self.selectedRecordCount : selectedRecordCount // ignore: cast_nullable_to_non_nullable
as int,loadedRecordCount: null == loadedRecordCount ? _self.loadedRecordCount : loadedRecordCount // ignore: cast_nullable_to_non_nullable
as int,reachedEnd: null == reachedEnd ? _self.reachedEnd : reachedEnd // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
