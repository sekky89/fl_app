// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_overlay_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppOverlayState {

 GlobalOverlayEffect? get active; List<GlobalOverlayEffect> get queued; bool get isForeground;
/// Create a copy of AppOverlayState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppOverlayStateCopyWith<AppOverlayState> get copyWith => _$AppOverlayStateCopyWithImpl<AppOverlayState>(this as AppOverlayState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppOverlayState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppOverlayState&&(identical(other.active, _this.active) || other.active == _this.active)&&const DeepCollectionEquality().equals(other.queued, _this.queued)&&(identical(other.isForeground, _this.isForeground) || other.isForeground == _this.isForeground));
}


@override
int get hashCode {
  final _this = this as AppOverlayState;
  return Object.hash(runtimeType,_this.active,const DeepCollectionEquality().hash(_this.queued),_this.isForeground);
}

@override
String toString() {
  final _this = this as AppOverlayState;
  return 'AppOverlayState(active: ${_this.active}, queued: ${_this.queued}, isForeground: ${_this.isForeground})';
}


}

/// @nodoc
abstract mixin class $AppOverlayStateCopyWith<$Res>  {
  factory $AppOverlayStateCopyWith(AppOverlayState value, $Res Function(AppOverlayState) _then) = _$AppOverlayStateCopyWithImpl;
@useResult
$Res call({
 GlobalOverlayEffect? active, List<GlobalOverlayEffect> queued, bool isForeground
});




}
/// @nodoc
class _$AppOverlayStateCopyWithImpl<$Res>
    implements $AppOverlayStateCopyWith<$Res> {
  _$AppOverlayStateCopyWithImpl(this._self, this._then);

  final AppOverlayState _self;
  final $Res Function(AppOverlayState) _then;

/// Create a copy of AppOverlayState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = freezed,Object? queued = null,Object? isForeground = null,}) {
  return _then(AppOverlayState(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as GlobalOverlayEffect?,queued: null == queued ? _self.queued : queued // ignore: cast_nullable_to_non_nullable
as List<GlobalOverlayEffect>,isForeground: null == isForeground ? _self.isForeground : isForeground // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppOverlayState].
extension AppOverlayStatePatterns on AppOverlayState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppOverlayState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppOverlayState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppOverlayState value)  $default,){
final _that = this;
switch (_that) {
case _AppOverlayState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppOverlayState value)?  $default,){
final _that = this;
switch (_that) {
case _AppOverlayState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( GlobalOverlayEffect? active,  List<GlobalOverlayEffect> queued,  bool isForeground)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppOverlayState() when $default != null:
return $default(_that.active,_that.queued,_that.isForeground);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( GlobalOverlayEffect? active,  List<GlobalOverlayEffect> queued,  bool isForeground)  $default,) {final _that = this;
switch (_that) {
case _AppOverlayState():
return $default(_that.active,_that.queued,_that.isForeground);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( GlobalOverlayEffect? active,  List<GlobalOverlayEffect> queued,  bool isForeground)?  $default,) {final _that = this;
switch (_that) {
case _AppOverlayState() when $default != null:
return $default(_that.active,_that.queued,_that.isForeground);case _:
  return null;

}
}

}

/// @nodoc


class _AppOverlayState implements AppOverlayState {
  const _AppOverlayState({this.active,  List<GlobalOverlayEffect> queued = const [], this.isForeground = true}): _queued = queued;
  

@override final  GlobalOverlayEffect? active;
 final  List<GlobalOverlayEffect> _queued;
@override@JsonKey() List<GlobalOverlayEffect> get queued {
  if (_queued is EqualUnmodifiableListView) return _queued;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queued);
}

@override@JsonKey() final  bool isForeground;

/// Create a copy of AppOverlayState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppOverlayStateCopyWith<_AppOverlayState> get copyWith => __$AppOverlayStateCopyWithImpl<_AppOverlayState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppOverlayState&&(identical(other.active, active) || other.active == active)&&const DeepCollectionEquality().equals(other.queued, _queued)&&(identical(other.isForeground, isForeground) || other.isForeground == isForeground));
}


@override
int get hashCode {
    return Object.hash(runtimeType,active,const DeepCollectionEquality().hash(_queued),isForeground);
}

@override
String toString() {
    return 'AppOverlayState(active: $active, queued: $queued, isForeground: $isForeground)';
}


}

/// @nodoc
abstract mixin class _$AppOverlayStateCopyWith<$Res> implements $AppOverlayStateCopyWith<$Res> {
  factory _$AppOverlayStateCopyWith(_AppOverlayState value, $Res Function(_AppOverlayState) _then) = __$AppOverlayStateCopyWithImpl;
@override @useResult
$Res call({
 GlobalOverlayEffect? active, List<GlobalOverlayEffect> queued, bool isForeground
});




}
/// @nodoc
class __$AppOverlayStateCopyWithImpl<$Res>
    implements _$AppOverlayStateCopyWith<$Res> {
  __$AppOverlayStateCopyWithImpl(this._self, this._then);

  final _AppOverlayState _self;
  final $Res Function(_AppOverlayState) _then;

/// Create a copy of AppOverlayState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = freezed,Object? queued = null,Object? isForeground = null,}) {
  return _then(_AppOverlayState(
active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as GlobalOverlayEffect?,queued: null == queued ? _self._queued : queued // ignore: cast_nullable_to_non_nullable
as List<GlobalOverlayEffect>,isForeground: null == isForeground ? _self.isForeground : isForeground // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
