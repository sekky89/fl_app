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
mixin _$GlobalOverlayEffect {

 String get id; GlobalOverlayKind get kind; GlobalOverlayPriority get priority; String? get sessionUserId;
/// Create a copy of GlobalOverlayEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GlobalOverlayEffectCopyWith<GlobalOverlayEffect> get copyWith => _$GlobalOverlayEffectCopyWithImpl<GlobalOverlayEffect>(this as GlobalOverlayEffect, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GlobalOverlayEffect;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobalOverlayEffect&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.sessionUserId, _this.sessionUserId) || other.sessionUserId == _this.sessionUserId));
}


@override
int get hashCode {
  final _this = this as GlobalOverlayEffect;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.priority,_this.sessionUserId);
}

@override
String toString() {
  final _this = this as GlobalOverlayEffect;
  return 'GlobalOverlayEffect(id: ${_this.id}, kind: ${_this.kind}, priority: ${_this.priority}, sessionUserId: ${_this.sessionUserId})';
}


}

/// @nodoc
abstract mixin class $GlobalOverlayEffectCopyWith<$Res>  {
  factory $GlobalOverlayEffectCopyWith(GlobalOverlayEffect value, $Res Function(GlobalOverlayEffect) _then) = _$GlobalOverlayEffectCopyWithImpl;
@useResult
$Res call({
 String id, GlobalOverlayKind kind, GlobalOverlayPriority priority, String? sessionUserId
});




}
/// @nodoc
class _$GlobalOverlayEffectCopyWithImpl<$Res>
    implements $GlobalOverlayEffectCopyWith<$Res> {
  _$GlobalOverlayEffectCopyWithImpl(this._self, this._then);

  final GlobalOverlayEffect _self;
  final $Res Function(GlobalOverlayEffect) _then;

/// Create a copy of GlobalOverlayEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? priority = null,Object? sessionUserId = freezed,}) {
  return _then(GlobalOverlayEffect(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GlobalOverlayKind,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as GlobalOverlayPriority,sessionUserId: freezed == sessionUserId ? _self.sessionUserId : sessionUserId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GlobalOverlayEffect].
extension GlobalOverlayEffectPatterns on GlobalOverlayEffect {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GlobalOverlayEffect value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GlobalOverlayEffect() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GlobalOverlayEffect value)  $default,){
final _that = this;
switch (_that) {
case _GlobalOverlayEffect():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GlobalOverlayEffect value)?  $default,){
final _that = this;
switch (_that) {
case _GlobalOverlayEffect() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  GlobalOverlayKind kind,  GlobalOverlayPriority priority,  String? sessionUserId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GlobalOverlayEffect() when $default != null:
return $default(_that.id,_that.kind,_that.priority,_that.sessionUserId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  GlobalOverlayKind kind,  GlobalOverlayPriority priority,  String? sessionUserId)  $default,) {final _that = this;
switch (_that) {
case _GlobalOverlayEffect():
return $default(_that.id,_that.kind,_that.priority,_that.sessionUserId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  GlobalOverlayKind kind,  GlobalOverlayPriority priority,  String? sessionUserId)?  $default,) {final _that = this;
switch (_that) {
case _GlobalOverlayEffect() when $default != null:
return $default(_that.id,_that.kind,_that.priority,_that.sessionUserId);case _:
  return null;

}
}

}

/// @nodoc


class _GlobalOverlayEffect implements GlobalOverlayEffect {
  const _GlobalOverlayEffect({required this.id, required this.kind, required this.priority, this.sessionUserId}): assert(id != '', 'Global notification identities must not be empty.'),assert(sessionUserId == null || sessionUserId != '', 'Session owners must be null or nonempty.');
  

@override final  String id;
@override final  GlobalOverlayKind kind;
@override final  GlobalOverlayPriority priority;
@override final  String? sessionUserId;

/// Create a copy of GlobalOverlayEffect
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GlobalOverlayEffectCopyWith<_GlobalOverlayEffect> get copyWith => __$GlobalOverlayEffectCopyWithImpl<_GlobalOverlayEffect>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GlobalOverlayEffect&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.sessionUserId, sessionUserId) || other.sessionUserId == sessionUserId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,priority,sessionUserId);
}

@override
String toString() {
    return 'GlobalOverlayEffect(id: $id, kind: $kind, priority: $priority, sessionUserId: $sessionUserId)';
}


}

/// @nodoc
abstract mixin class _$GlobalOverlayEffectCopyWith<$Res> implements $GlobalOverlayEffectCopyWith<$Res> {
  factory _$GlobalOverlayEffectCopyWith(_GlobalOverlayEffect value, $Res Function(_GlobalOverlayEffect) _then) = __$GlobalOverlayEffectCopyWithImpl;
@override @useResult
$Res call({
 String id, GlobalOverlayKind kind, GlobalOverlayPriority priority, String? sessionUserId
});




}
/// @nodoc
class __$GlobalOverlayEffectCopyWithImpl<$Res>
    implements _$GlobalOverlayEffectCopyWith<$Res> {
  __$GlobalOverlayEffectCopyWithImpl(this._self, this._then);

  final _GlobalOverlayEffect _self;
  final $Res Function(_GlobalOverlayEffect) _then;

/// Create a copy of GlobalOverlayEffect
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? priority = null,Object? sessionUserId = freezed,}) {
  return _then(_GlobalOverlayEffect(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as GlobalOverlayKind,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as GlobalOverlayPriority,sessionUserId: freezed == sessionUserId ? _self.sessionUserId : sessionUserId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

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


$GlobalOverlayEffectCopyWith<$Res>? get active;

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
/// Create a copy of AppOverlayState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GlobalOverlayEffectCopyWith<$Res>? get active {
    if (_self.active == null) {
    return null;
  }

  return $GlobalOverlayEffectCopyWith<$Res>(_self.active!, (value) {
    return _then(_self.copyWith(active: value));
  });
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


@override $GlobalOverlayEffectCopyWith<$Res>? get active;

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

/// Create a copy of AppOverlayState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GlobalOverlayEffectCopyWith<$Res>? get active {
    if (_self.active == null) {
    return null;
  }

  return $GlobalOverlayEffectCopyWith<$Res>(_self.active!, (value) {
    return _then(_self.copyWith(active: value));
  });
}
}

// dart format on
