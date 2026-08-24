// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'large_list_lab_page_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LargeListLabPageState {

 LargeListLoadPhase get phase; int get selectedRecordCount; int get loadedRecordCount; bool get reachedEnd;
/// Create a copy of LargeListLabPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LargeListLabPageStateCopyWith<LargeListLabPageState> get copyWith => _$LargeListLabPageStateCopyWithImpl<LargeListLabPageState>(this as LargeListLabPageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LargeListLabPageState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.selectedRecordCount, selectedRecordCount) || other.selectedRecordCount == selectedRecordCount)&&(identical(other.loadedRecordCount, loadedRecordCount) || other.loadedRecordCount == loadedRecordCount)&&(identical(other.reachedEnd, reachedEnd) || other.reachedEnd == reachedEnd));
}


@override
int get hashCode => Object.hash(runtimeType,phase,selectedRecordCount,loadedRecordCount,reachedEnd);

@override
String toString() {
  return 'LargeListLabPageState(phase: $phase, selectedRecordCount: $selectedRecordCount, loadedRecordCount: $loadedRecordCount, reachedEnd: $reachedEnd)';
}


}

/// @nodoc
abstract mixin class $LargeListLabPageStateCopyWith<$Res>  {
  factory $LargeListLabPageStateCopyWith(LargeListLabPageState value, $Res Function(LargeListLabPageState) _then) = _$LargeListLabPageStateCopyWithImpl;
@useResult
$Res call({
 LargeListLoadPhase phase, int selectedRecordCount, int loadedRecordCount, bool reachedEnd
});




}
/// @nodoc
class _$LargeListLabPageStateCopyWithImpl<$Res>
    implements $LargeListLabPageStateCopyWith<$Res> {
  _$LargeListLabPageStateCopyWithImpl(this._self, this._then);

  final LargeListLabPageState _self;
  final $Res Function(LargeListLabPageState) _then;

/// Create a copy of LargeListLabPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? selectedRecordCount = null,Object? loadedRecordCount = null,Object? reachedEnd = null,}) {
  return _then(LargeListLabPageState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as LargeListLoadPhase,selectedRecordCount: null == selectedRecordCount ? _self.selectedRecordCount : selectedRecordCount // ignore: cast_nullable_to_non_nullable
as int,loadedRecordCount: null == loadedRecordCount ? _self.loadedRecordCount : loadedRecordCount // ignore: cast_nullable_to_non_nullable
as int,reachedEnd: null == reachedEnd ? _self.reachedEnd : reachedEnd // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LargeListLabPageState].
extension LargeListLabPageStatePatterns on LargeListLabPageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LargeListLabPageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LargeListLabPageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LargeListLabPageState value)  $default,){
final _that = this;
switch (_that) {
case _LargeListLabPageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LargeListLabPageState value)?  $default,){
final _that = this;
switch (_that) {
case _LargeListLabPageState() when $default != null:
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
case _LargeListLabPageState() when $default != null:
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
case _LargeListLabPageState():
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
case _LargeListLabPageState() when $default != null:
return $default(_that.phase,_that.selectedRecordCount,_that.loadedRecordCount,_that.reachedEnd);case _:
  return null;

}
}

}

/// @nodoc


class _LargeListLabPageState implements LargeListLabPageState {
  const _LargeListLabPageState({this.phase = LargeListLoadPhase.idle, this.selectedRecordCount = 3000, this.loadedRecordCount = 0, this.reachedEnd = false});
  

@override@JsonKey() final  LargeListLoadPhase phase;
@override@JsonKey() final  int selectedRecordCount;
@override@JsonKey() final  int loadedRecordCount;
@override@JsonKey() final  bool reachedEnd;

/// Create a copy of LargeListLabPageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LargeListLabPageStateCopyWith<_LargeListLabPageState> get copyWith => __$LargeListLabPageStateCopyWithImpl<_LargeListLabPageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LargeListLabPageState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.selectedRecordCount, selectedRecordCount) || other.selectedRecordCount == selectedRecordCount)&&(identical(other.loadedRecordCount, loadedRecordCount) || other.loadedRecordCount == loadedRecordCount)&&(identical(other.reachedEnd, reachedEnd) || other.reachedEnd == reachedEnd));
}


@override
int get hashCode => Object.hash(runtimeType,phase,selectedRecordCount,loadedRecordCount,reachedEnd);

@override
String toString() {
  return 'LargeListLabPageState(phase: $phase, selectedRecordCount: $selectedRecordCount, loadedRecordCount: $loadedRecordCount, reachedEnd: $reachedEnd)';
}


}

/// @nodoc
abstract mixin class _$LargeListLabPageStateCopyWith<$Res> implements $LargeListLabPageStateCopyWith<$Res> {
  factory _$LargeListLabPageStateCopyWith(_LargeListLabPageState value, $Res Function(_LargeListLabPageState) _then) = __$LargeListLabPageStateCopyWithImpl;
@override @useResult
$Res call({
 LargeListLoadPhase phase, int selectedRecordCount, int loadedRecordCount, bool reachedEnd
});




}
/// @nodoc
class __$LargeListLabPageStateCopyWithImpl<$Res>
    implements _$LargeListLabPageStateCopyWith<$Res> {
  __$LargeListLabPageStateCopyWithImpl(this._self, this._then);

  final _LargeListLabPageState _self;
  final $Res Function(_LargeListLabPageState) _then;

/// Create a copy of LargeListLabPageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? selectedRecordCount = null,Object? loadedRecordCount = null,Object? reachedEnd = null,}) {
  return _then(_LargeListLabPageState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as LargeListLoadPhase,selectedRecordCount: null == selectedRecordCount ? _self.selectedRecordCount : selectedRecordCount // ignore: cast_nullable_to_non_nullable
as int,loadedRecordCount: null == loadedRecordCount ? _self.loadedRecordCount : loadedRecordCount // ignore: cast_nullable_to_non_nullable
as int,reachedEnd: null == reachedEnd ? _self.reachedEnd : reachedEnd // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
