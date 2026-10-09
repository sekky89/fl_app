// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ui_effect.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UiEffectId {

 String get value;
/// Create a copy of UiEffectId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UiEffectIdCopyWith<UiEffectId> get copyWith => _$UiEffectIdCopyWithImpl<UiEffectId>(this as UiEffectId, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UiEffectId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UiEffectId&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as UiEffectId;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as UiEffectId;
  return 'UiEffectId(value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $UiEffectIdCopyWith<$Res>  {
  factory $UiEffectIdCopyWith(UiEffectId value, $Res Function(UiEffectId) _then) = _$UiEffectIdCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class _$UiEffectIdCopyWithImpl<$Res>
    implements $UiEffectIdCopyWith<$Res> {
  _$UiEffectIdCopyWithImpl(this._self, this._then);

  final UiEffectId _self;
  final $Res Function(UiEffectId) _then;

/// Create a copy of UiEffectId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,}) {
  return _then(UiEffectId(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UiEffectId].
extension UiEffectIdPatterns on UiEffectId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UiEffectId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UiEffectId() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UiEffectId value)  $default,){
final _that = this;
switch (_that) {
case _UiEffectId():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UiEffectId value)?  $default,){
final _that = this;
switch (_that) {
case _UiEffectId() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UiEffectId() when $default != null:
return $default(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String value)  $default,) {final _that = this;
switch (_that) {
case _UiEffectId():
return $default(_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String value)?  $default,) {final _that = this;
switch (_that) {
case _UiEffectId() when $default != null:
return $default(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _UiEffectId implements UiEffectId {
  const _UiEffectId(this.value): assert(value != '', 'Effect identities must not be empty.');
  

@override final  String value;

/// Create a copy of UiEffectId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UiEffectIdCopyWith<_UiEffectId> get copyWith => __$UiEffectIdCopyWithImpl<_UiEffectId>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UiEffectId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'UiEffectId(value: $value)';
}


}

/// @nodoc
abstract mixin class _$UiEffectIdCopyWith<$Res> implements $UiEffectIdCopyWith<$Res> {
  factory _$UiEffectIdCopyWith(_UiEffectId value, $Res Function(_UiEffectId) _then) = __$UiEffectIdCopyWithImpl;
@override @useResult
$Res call({
 String value
});




}
/// @nodoc
class __$UiEffectIdCopyWithImpl<$Res>
    implements _$UiEffectIdCopyWith<$Res> {
  __$UiEffectIdCopyWithImpl(this._self, this._then);

  final _UiEffectId _self;
  final $Res Function(_UiEffectId) _then;

/// Create a copy of UiEffectId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_UiEffectId(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
