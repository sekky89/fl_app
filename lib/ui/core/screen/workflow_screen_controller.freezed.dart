// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workflow_screen_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkflowScreenControllerState {

 NavigationIntent? get navigationIntent;
/// Create a copy of WorkflowScreenControllerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowScreenControllerStateCopyWith<WorkflowScreenControllerState> get copyWith => _$WorkflowScreenControllerStateCopyWithImpl<WorkflowScreenControllerState>(this as WorkflowScreenControllerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkflowScreenControllerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowScreenControllerState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as WorkflowScreenControllerState;
  return Object.hash(runtimeType,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as WorkflowScreenControllerState;
  return 'WorkflowScreenControllerState(navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $WorkflowScreenControllerStateCopyWith<$Res>  {
  factory $WorkflowScreenControllerStateCopyWith(WorkflowScreenControllerState value, $Res Function(WorkflowScreenControllerState) _then) = _$WorkflowScreenControllerStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$WorkflowScreenControllerStateCopyWithImpl<$Res>
    implements $WorkflowScreenControllerStateCopyWith<$Res> {
  _$WorkflowScreenControllerStateCopyWithImpl(this._self, this._then);

  final WorkflowScreenControllerState _self;
  final $Res Function(WorkflowScreenControllerState) _then;

/// Create a copy of WorkflowScreenControllerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,}) {
  return _then(WorkflowScreenControllerState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkflowScreenControllerState].
extension WorkflowScreenControllerStatePatterns on WorkflowScreenControllerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkflowScreenControllerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkflowScreenControllerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkflowScreenControllerState value)  $default,){
final _that = this;
switch (_that) {
case _WorkflowScreenControllerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkflowScreenControllerState value)?  $default,){
final _that = this;
switch (_that) {
case _WorkflowScreenControllerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowScreenControllerState() when $default != null:
return $default(_that.navigationIntent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent)  $default,) {final _that = this;
switch (_that) {
case _WorkflowScreenControllerState():
return $default(_that.navigationIntent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowScreenControllerState() when $default != null:
return $default(_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _WorkflowScreenControllerState implements WorkflowScreenControllerState {
  const _WorkflowScreenControllerState({this.navigationIntent});
  

@override final  NavigationIntent? navigationIntent;

/// Create a copy of WorkflowScreenControllerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowScreenControllerStateCopyWith<_WorkflowScreenControllerState> get copyWith => __$WorkflowScreenControllerStateCopyWithImpl<_WorkflowScreenControllerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowScreenControllerState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent);
}

@override
String toString() {
    return 'WorkflowScreenControllerState(navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$WorkflowScreenControllerStateCopyWith<$Res> implements $WorkflowScreenControllerStateCopyWith<$Res> {
  factory _$WorkflowScreenControllerStateCopyWith(_WorkflowScreenControllerState value, $Res Function(_WorkflowScreenControllerState) _then) = __$WorkflowScreenControllerStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$WorkflowScreenControllerStateCopyWithImpl<$Res>
    implements _$WorkflowScreenControllerStateCopyWith<$Res> {
  __$WorkflowScreenControllerStateCopyWithImpl(this._self, this._then);

  final _WorkflowScreenControllerState _self;
  final $Res Function(_WorkflowScreenControllerState) _then;

/// Create a copy of WorkflowScreenControllerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,}) {
  return _then(_WorkflowScreenControllerState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
