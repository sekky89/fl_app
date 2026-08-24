// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_session_outbox_sync_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutboxSessionSyncIdle {

 int get pendingCount; OutboxSessionSyncSummary? get lastSummary;
/// Create a copy of OutboxSessionSyncIdle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxSessionSyncIdleCopyWith<OutboxSessionSyncIdle> get copyWith => _$OutboxSessionSyncIdleCopyWithImpl<OutboxSessionSyncIdle>(this as OutboxSessionSyncIdle, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutboxSessionSyncIdle&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.lastSummary, lastSummary) || other.lastSummary == lastSummary));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,lastSummary);

@override
String toString() {
  return 'OutboxSessionSyncIdle(pendingCount: $pendingCount, lastSummary: $lastSummary)';
}


}

/// @nodoc
abstract mixin class $OutboxSessionSyncIdleCopyWith<$Res>  {
  factory $OutboxSessionSyncIdleCopyWith(OutboxSessionSyncIdle value, $Res Function(OutboxSessionSyncIdle) _then) = _$OutboxSessionSyncIdleCopyWithImpl;
@useResult
$Res call({
 int pendingCount, OutboxSessionSyncSummary? lastSummary
});




}
/// @nodoc
class _$OutboxSessionSyncIdleCopyWithImpl<$Res>
    implements $OutboxSessionSyncIdleCopyWith<$Res> {
  _$OutboxSessionSyncIdleCopyWithImpl(this._self, this._then);

  final OutboxSessionSyncIdle _self;
  final $Res Function(OutboxSessionSyncIdle) _then;

/// Create a copy of OutboxSessionSyncIdle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pendingCount = null,Object? lastSummary = freezed,}) {
  return _then(OutboxSessionSyncIdle(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,lastSummary: freezed == lastSummary ? _self.lastSummary : lastSummary // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncSummary?,
  ));
}

}


/// Adds pattern-matching-related methods to [OutboxSessionSyncIdle].
extension OutboxSessionSyncIdlePatterns on OutboxSessionSyncIdle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutboxSessionSyncIdle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutboxSessionSyncIdle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutboxSessionSyncIdle value)  $default,){
final _that = this;
switch (_that) {
case _OutboxSessionSyncIdle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutboxSessionSyncIdle value)?  $default,){
final _that = this;
switch (_that) {
case _OutboxSessionSyncIdle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pendingCount,  OutboxSessionSyncSummary? lastSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutboxSessionSyncIdle() when $default != null:
return $default(_that.pendingCount,_that.lastSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pendingCount,  OutboxSessionSyncSummary? lastSummary)  $default,) {final _that = this;
switch (_that) {
case _OutboxSessionSyncIdle():
return $default(_that.pendingCount,_that.lastSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pendingCount,  OutboxSessionSyncSummary? lastSummary)?  $default,) {final _that = this;
switch (_that) {
case _OutboxSessionSyncIdle() when $default != null:
return $default(_that.pendingCount,_that.lastSummary);case _:
  return null;

}
}

}

/// @nodoc


class _OutboxSessionSyncIdle extends OutboxSessionSyncIdle {
  const _OutboxSessionSyncIdle({this.pendingCount = 0, this.lastSummary}): super._();
  

@override@JsonKey() final  int pendingCount;
@override final  OutboxSessionSyncSummary? lastSummary;

/// Create a copy of OutboxSessionSyncIdle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxSessionSyncIdleCopyWith<_OutboxSessionSyncIdle> get copyWith => __$OutboxSessionSyncIdleCopyWithImpl<_OutboxSessionSyncIdle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutboxSessionSyncIdle&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.lastSummary, lastSummary) || other.lastSummary == lastSummary));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,lastSummary);

@override
String toString() {
  return 'OutboxSessionSyncIdle(pendingCount: $pendingCount, lastSummary: $lastSummary)';
}


}

/// @nodoc
abstract mixin class _$OutboxSessionSyncIdleCopyWith<$Res> implements $OutboxSessionSyncIdleCopyWith<$Res> {
  factory _$OutboxSessionSyncIdleCopyWith(_OutboxSessionSyncIdle value, $Res Function(_OutboxSessionSyncIdle) _then) = __$OutboxSessionSyncIdleCopyWithImpl;
@override @useResult
$Res call({
 int pendingCount, OutboxSessionSyncSummary? lastSummary
});




}
/// @nodoc
class __$OutboxSessionSyncIdleCopyWithImpl<$Res>
    implements _$OutboxSessionSyncIdleCopyWith<$Res> {
  __$OutboxSessionSyncIdleCopyWithImpl(this._self, this._then);

  final _OutboxSessionSyncIdle _self;
  final $Res Function(_OutboxSessionSyncIdle) _then;

/// Create a copy of OutboxSessionSyncIdle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pendingCount = null,Object? lastSummary = freezed,}) {
  return _then(_OutboxSessionSyncIdle(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,lastSummary: freezed == lastSummary ? _self.lastSummary : lastSummary // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncSummary?,
  ));
}


}

/// @nodoc
mixin _$OutboxSessionSyncing {

 int get pendingCount; OutboxSessionSyncSummary? get lastSummary;
/// Create a copy of OutboxSessionSyncing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxSessionSyncingCopyWith<OutboxSessionSyncing> get copyWith => _$OutboxSessionSyncingCopyWithImpl<OutboxSessionSyncing>(this as OutboxSessionSyncing, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutboxSessionSyncing&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.lastSummary, lastSummary) || other.lastSummary == lastSummary));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,lastSummary);

@override
String toString() {
  return 'OutboxSessionSyncing(pendingCount: $pendingCount, lastSummary: $lastSummary)';
}


}

/// @nodoc
abstract mixin class $OutboxSessionSyncingCopyWith<$Res>  {
  factory $OutboxSessionSyncingCopyWith(OutboxSessionSyncing value, $Res Function(OutboxSessionSyncing) _then) = _$OutboxSessionSyncingCopyWithImpl;
@useResult
$Res call({
 int pendingCount, OutboxSessionSyncSummary? lastSummary
});




}
/// @nodoc
class _$OutboxSessionSyncingCopyWithImpl<$Res>
    implements $OutboxSessionSyncingCopyWith<$Res> {
  _$OutboxSessionSyncingCopyWithImpl(this._self, this._then);

  final OutboxSessionSyncing _self;
  final $Res Function(OutboxSessionSyncing) _then;

/// Create a copy of OutboxSessionSyncing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pendingCount = null,Object? lastSummary = freezed,}) {
  return _then(OutboxSessionSyncing(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,lastSummary: freezed == lastSummary ? _self.lastSummary : lastSummary // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncSummary?,
  ));
}

}


/// Adds pattern-matching-related methods to [OutboxSessionSyncing].
extension OutboxSessionSyncingPatterns on OutboxSessionSyncing {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutboxSessionSyncing value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutboxSessionSyncing() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutboxSessionSyncing value)  $default,){
final _that = this;
switch (_that) {
case _OutboxSessionSyncing():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutboxSessionSyncing value)?  $default,){
final _that = this;
switch (_that) {
case _OutboxSessionSyncing() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pendingCount,  OutboxSessionSyncSummary? lastSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutboxSessionSyncing() when $default != null:
return $default(_that.pendingCount,_that.lastSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pendingCount,  OutboxSessionSyncSummary? lastSummary)  $default,) {final _that = this;
switch (_that) {
case _OutboxSessionSyncing():
return $default(_that.pendingCount,_that.lastSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pendingCount,  OutboxSessionSyncSummary? lastSummary)?  $default,) {final _that = this;
switch (_that) {
case _OutboxSessionSyncing() when $default != null:
return $default(_that.pendingCount,_that.lastSummary);case _:
  return null;

}
}

}

/// @nodoc


class _OutboxSessionSyncing extends OutboxSessionSyncing {
  const _OutboxSessionSyncing({required this.pendingCount, this.lastSummary}): super._();
  

@override final  int pendingCount;
@override final  OutboxSessionSyncSummary? lastSummary;

/// Create a copy of OutboxSessionSyncing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxSessionSyncingCopyWith<_OutboxSessionSyncing> get copyWith => __$OutboxSessionSyncingCopyWithImpl<_OutboxSessionSyncing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutboxSessionSyncing&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.lastSummary, lastSummary) || other.lastSummary == lastSummary));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,lastSummary);

@override
String toString() {
  return 'OutboxSessionSyncing(pendingCount: $pendingCount, lastSummary: $lastSummary)';
}


}

/// @nodoc
abstract mixin class _$OutboxSessionSyncingCopyWith<$Res> implements $OutboxSessionSyncingCopyWith<$Res> {
  factory _$OutboxSessionSyncingCopyWith(_OutboxSessionSyncing value, $Res Function(_OutboxSessionSyncing) _then) = __$OutboxSessionSyncingCopyWithImpl;
@override @useResult
$Res call({
 int pendingCount, OutboxSessionSyncSummary? lastSummary
});




}
/// @nodoc
class __$OutboxSessionSyncingCopyWithImpl<$Res>
    implements _$OutboxSessionSyncingCopyWith<$Res> {
  __$OutboxSessionSyncingCopyWithImpl(this._self, this._then);

  final _OutboxSessionSyncing _self;
  final $Res Function(_OutboxSessionSyncing) _then;

/// Create a copy of OutboxSessionSyncing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pendingCount = null,Object? lastSummary = freezed,}) {
  return _then(_OutboxSessionSyncing(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,lastSummary: freezed == lastSummary ? _self.lastSummary : lastSummary // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncSummary?,
  ));
}


}

/// @nodoc
mixin _$OutboxSessionSyncCompleted {

 int get pendingCount; OutboxSessionSyncSummary get summary;
/// Create a copy of OutboxSessionSyncCompleted
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxSessionSyncCompletedCopyWith<OutboxSessionSyncCompleted> get copyWith => _$OutboxSessionSyncCompletedCopyWithImpl<OutboxSessionSyncCompleted>(this as OutboxSessionSyncCompleted, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutboxSessionSyncCompleted&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,summary);

@override
String toString() {
  return 'OutboxSessionSyncCompleted(pendingCount: $pendingCount, summary: $summary)';
}


}

/// @nodoc
abstract mixin class $OutboxSessionSyncCompletedCopyWith<$Res>  {
  factory $OutboxSessionSyncCompletedCopyWith(OutboxSessionSyncCompleted value, $Res Function(OutboxSessionSyncCompleted) _then) = _$OutboxSessionSyncCompletedCopyWithImpl;
@useResult
$Res call({
 int pendingCount, OutboxSessionSyncSummary summary
});




}
/// @nodoc
class _$OutboxSessionSyncCompletedCopyWithImpl<$Res>
    implements $OutboxSessionSyncCompletedCopyWith<$Res> {
  _$OutboxSessionSyncCompletedCopyWithImpl(this._self, this._then);

  final OutboxSessionSyncCompleted _self;
  final $Res Function(OutboxSessionSyncCompleted) _then;

/// Create a copy of OutboxSessionSyncCompleted
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pendingCount = null,Object? summary = null,}) {
  return _then(OutboxSessionSyncCompleted(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncSummary,
  ));
}

}


/// Adds pattern-matching-related methods to [OutboxSessionSyncCompleted].
extension OutboxSessionSyncCompletedPatterns on OutboxSessionSyncCompleted {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutboxSessionSyncCompleted value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutboxSessionSyncCompleted() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutboxSessionSyncCompleted value)  $default,){
final _that = this;
switch (_that) {
case _OutboxSessionSyncCompleted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutboxSessionSyncCompleted value)?  $default,){
final _that = this;
switch (_that) {
case _OutboxSessionSyncCompleted() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pendingCount,  OutboxSessionSyncSummary summary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutboxSessionSyncCompleted() when $default != null:
return $default(_that.pendingCount,_that.summary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pendingCount,  OutboxSessionSyncSummary summary)  $default,) {final _that = this;
switch (_that) {
case _OutboxSessionSyncCompleted():
return $default(_that.pendingCount,_that.summary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pendingCount,  OutboxSessionSyncSummary summary)?  $default,) {final _that = this;
switch (_that) {
case _OutboxSessionSyncCompleted() when $default != null:
return $default(_that.pendingCount,_that.summary);case _:
  return null;

}
}

}

/// @nodoc


class _OutboxSessionSyncCompleted extends OutboxSessionSyncCompleted {
  const _OutboxSessionSyncCompleted({required this.pendingCount, required this.summary}): super._();
  

@override final  int pendingCount;
@override final  OutboxSessionSyncSummary summary;

/// Create a copy of OutboxSessionSyncCompleted
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxSessionSyncCompletedCopyWith<_OutboxSessionSyncCompleted> get copyWith => __$OutboxSessionSyncCompletedCopyWithImpl<_OutboxSessionSyncCompleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutboxSessionSyncCompleted&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,summary);

@override
String toString() {
  return 'OutboxSessionSyncCompleted(pendingCount: $pendingCount, summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$OutboxSessionSyncCompletedCopyWith<$Res> implements $OutboxSessionSyncCompletedCopyWith<$Res> {
  factory _$OutboxSessionSyncCompletedCopyWith(_OutboxSessionSyncCompleted value, $Res Function(_OutboxSessionSyncCompleted) _then) = __$OutboxSessionSyncCompletedCopyWithImpl;
@override @useResult
$Res call({
 int pendingCount, OutboxSessionSyncSummary summary
});




}
/// @nodoc
class __$OutboxSessionSyncCompletedCopyWithImpl<$Res>
    implements _$OutboxSessionSyncCompletedCopyWith<$Res> {
  __$OutboxSessionSyncCompletedCopyWithImpl(this._self, this._then);

  final _OutboxSessionSyncCompleted _self;
  final $Res Function(_OutboxSessionSyncCompleted) _then;

/// Create a copy of OutboxSessionSyncCompleted
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pendingCount = null,Object? summary = null,}) {
  return _then(_OutboxSessionSyncCompleted(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncSummary,
  ));
}


}

/// @nodoc
mixin _$OutboxSessionSyncFailed {

 int get pendingCount; OutboxSessionSyncSummary? get lastSummary; OutboxSessionSyncFailureStage get stage;
/// Create a copy of OutboxSessionSyncFailed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxSessionSyncFailedCopyWith<OutboxSessionSyncFailed> get copyWith => _$OutboxSessionSyncFailedCopyWithImpl<OutboxSessionSyncFailed>(this as OutboxSessionSyncFailed, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutboxSessionSyncFailed&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.lastSummary, lastSummary) || other.lastSummary == lastSummary)&&(identical(other.stage, stage) || other.stage == stage));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,lastSummary,stage);

@override
String toString() {
  return 'OutboxSessionSyncFailed(pendingCount: $pendingCount, lastSummary: $lastSummary, stage: $stage)';
}


}

/// @nodoc
abstract mixin class $OutboxSessionSyncFailedCopyWith<$Res>  {
  factory $OutboxSessionSyncFailedCopyWith(OutboxSessionSyncFailed value, $Res Function(OutboxSessionSyncFailed) _then) = _$OutboxSessionSyncFailedCopyWithImpl;
@useResult
$Res call({
 int pendingCount, OutboxSessionSyncSummary? lastSummary, OutboxSessionSyncFailureStage stage
});




}
/// @nodoc
class _$OutboxSessionSyncFailedCopyWithImpl<$Res>
    implements $OutboxSessionSyncFailedCopyWith<$Res> {
  _$OutboxSessionSyncFailedCopyWithImpl(this._self, this._then);

  final OutboxSessionSyncFailed _self;
  final $Res Function(OutboxSessionSyncFailed) _then;

/// Create a copy of OutboxSessionSyncFailed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pendingCount = null,Object? lastSummary = freezed,Object? stage = null,}) {
  return _then(OutboxSessionSyncFailed(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,lastSummary: freezed == lastSummary ? _self.lastSummary : lastSummary // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncSummary?,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncFailureStage,
  ));
}

}


/// Adds pattern-matching-related methods to [OutboxSessionSyncFailed].
extension OutboxSessionSyncFailedPatterns on OutboxSessionSyncFailed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutboxSessionSyncFailed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutboxSessionSyncFailed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutboxSessionSyncFailed value)  $default,){
final _that = this;
switch (_that) {
case _OutboxSessionSyncFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutboxSessionSyncFailed value)?  $default,){
final _that = this;
switch (_that) {
case _OutboxSessionSyncFailed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pendingCount,  OutboxSessionSyncSummary? lastSummary,  OutboxSessionSyncFailureStage stage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutboxSessionSyncFailed() when $default != null:
return $default(_that.pendingCount,_that.lastSummary,_that.stage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pendingCount,  OutboxSessionSyncSummary? lastSummary,  OutboxSessionSyncFailureStage stage)  $default,) {final _that = this;
switch (_that) {
case _OutboxSessionSyncFailed():
return $default(_that.pendingCount,_that.lastSummary,_that.stage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pendingCount,  OutboxSessionSyncSummary? lastSummary,  OutboxSessionSyncFailureStage stage)?  $default,) {final _that = this;
switch (_that) {
case _OutboxSessionSyncFailed() when $default != null:
return $default(_that.pendingCount,_that.lastSummary,_that.stage);case _:
  return null;

}
}

}

/// @nodoc


class _OutboxSessionSyncFailed extends OutboxSessionSyncFailed {
  const _OutboxSessionSyncFailed({required this.pendingCount, required this.lastSummary, required this.stage}): super._();
  

@override final  int pendingCount;
@override final  OutboxSessionSyncSummary? lastSummary;
@override final  OutboxSessionSyncFailureStage stage;

/// Create a copy of OutboxSessionSyncFailed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxSessionSyncFailedCopyWith<_OutboxSessionSyncFailed> get copyWith => __$OutboxSessionSyncFailedCopyWithImpl<_OutboxSessionSyncFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutboxSessionSyncFailed&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.lastSummary, lastSummary) || other.lastSummary == lastSummary)&&(identical(other.stage, stage) || other.stage == stage));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,lastSummary,stage);

@override
String toString() {
  return 'OutboxSessionSyncFailed(pendingCount: $pendingCount, lastSummary: $lastSummary, stage: $stage)';
}


}

/// @nodoc
abstract mixin class _$OutboxSessionSyncFailedCopyWith<$Res> implements $OutboxSessionSyncFailedCopyWith<$Res> {
  factory _$OutboxSessionSyncFailedCopyWith(_OutboxSessionSyncFailed value, $Res Function(_OutboxSessionSyncFailed) _then) = __$OutboxSessionSyncFailedCopyWithImpl;
@override @useResult
$Res call({
 int pendingCount, OutboxSessionSyncSummary? lastSummary, OutboxSessionSyncFailureStage stage
});




}
/// @nodoc
class __$OutboxSessionSyncFailedCopyWithImpl<$Res>
    implements _$OutboxSessionSyncFailedCopyWith<$Res> {
  __$OutboxSessionSyncFailedCopyWithImpl(this._self, this._then);

  final _OutboxSessionSyncFailed _self;
  final $Res Function(_OutboxSessionSyncFailed) _then;

/// Create a copy of OutboxSessionSyncFailed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pendingCount = null,Object? lastSummary = freezed,Object? stage = null,}) {
  return _then(_OutboxSessionSyncFailed(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,lastSummary: freezed == lastSummary ? _self.lastSummary : lastSummary // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncSummary?,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as OutboxSessionSyncFailureStage,
  ));
}


}

// dart format on
