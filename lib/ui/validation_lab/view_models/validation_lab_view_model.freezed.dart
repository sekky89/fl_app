// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'validation_lab_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValidationLabState {

 ValidationProbeConfig get config; FeedbackProbeFixture get feedbackProbeFixture;
/// Create a copy of ValidationLabState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidationLabStateCopyWith<ValidationLabState> get copyWith => _$ValidationLabStateCopyWithImpl<ValidationLabState>(this as ValidationLabState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidationLabState&&(identical(other.config, config) || other.config == config)&&(identical(other.feedbackProbeFixture, feedbackProbeFixture) || other.feedbackProbeFixture == feedbackProbeFixture));
}


@override
int get hashCode => Object.hash(runtimeType,config,feedbackProbeFixture);

@override
String toString() {
  return 'ValidationLabState(config: $config, feedbackProbeFixture: $feedbackProbeFixture)';
}


}

/// @nodoc
abstract mixin class $ValidationLabStateCopyWith<$Res>  {
  factory $ValidationLabStateCopyWith(ValidationLabState value, $Res Function(ValidationLabState) _then) = _$ValidationLabStateCopyWithImpl;
@useResult
$Res call({
 ValidationProbeConfig config, FeedbackProbeFixture feedbackProbeFixture
});


$ValidationProbeConfigCopyWith<$Res> get config;

}
/// @nodoc
class _$ValidationLabStateCopyWithImpl<$Res>
    implements $ValidationLabStateCopyWith<$Res> {
  _$ValidationLabStateCopyWithImpl(this._self, this._then);

  final ValidationLabState _self;
  final $Res Function(ValidationLabState) _then;

/// Create a copy of ValidationLabState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? config = null,Object? feedbackProbeFixture = null,}) {
  return _then(ValidationLabState(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ValidationProbeConfig,feedbackProbeFixture: null == feedbackProbeFixture ? _self.feedbackProbeFixture : feedbackProbeFixture // ignore: cast_nullable_to_non_nullable
as FeedbackProbeFixture,
  ));
}
/// Create a copy of ValidationLabState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ValidationProbeConfigCopyWith<$Res> get config {
  
  return $ValidationProbeConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [ValidationLabState].
extension ValidationLabStatePatterns on ValidationLabState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValidationLabState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValidationLabState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValidationLabState value)  $default,){
final _that = this;
switch (_that) {
case _ValidationLabState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValidationLabState value)?  $default,){
final _that = this;
switch (_that) {
case _ValidationLabState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ValidationProbeConfig config,  FeedbackProbeFixture feedbackProbeFixture)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ValidationLabState() when $default != null:
return $default(_that.config,_that.feedbackProbeFixture);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ValidationProbeConfig config,  FeedbackProbeFixture feedbackProbeFixture)  $default,) {final _that = this;
switch (_that) {
case _ValidationLabState():
return $default(_that.config,_that.feedbackProbeFixture);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ValidationProbeConfig config,  FeedbackProbeFixture feedbackProbeFixture)?  $default,) {final _that = this;
switch (_that) {
case _ValidationLabState() when $default != null:
return $default(_that.config,_that.feedbackProbeFixture);case _:
  return null;

}
}

}

/// @nodoc


class _ValidationLabState extends ValidationLabState {
  const _ValidationLabState({required this.config, required this.feedbackProbeFixture}): super._();
  

@override final  ValidationProbeConfig config;
@override final  FeedbackProbeFixture feedbackProbeFixture;

/// Create a copy of ValidationLabState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValidationLabStateCopyWith<_ValidationLabState> get copyWith => __$ValidationLabStateCopyWithImpl<_ValidationLabState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValidationLabState&&(identical(other.config, config) || other.config == config)&&(identical(other.feedbackProbeFixture, feedbackProbeFixture) || other.feedbackProbeFixture == feedbackProbeFixture));
}


@override
int get hashCode => Object.hash(runtimeType,config,feedbackProbeFixture);

@override
String toString() {
  return 'ValidationLabState(config: $config, feedbackProbeFixture: $feedbackProbeFixture)';
}


}

/// @nodoc
abstract mixin class _$ValidationLabStateCopyWith<$Res> implements $ValidationLabStateCopyWith<$Res> {
  factory _$ValidationLabStateCopyWith(_ValidationLabState value, $Res Function(_ValidationLabState) _then) = __$ValidationLabStateCopyWithImpl;
@override @useResult
$Res call({
 ValidationProbeConfig config, FeedbackProbeFixture feedbackProbeFixture
});


@override $ValidationProbeConfigCopyWith<$Res> get config;

}
/// @nodoc
class __$ValidationLabStateCopyWithImpl<$Res>
    implements _$ValidationLabStateCopyWith<$Res> {
  __$ValidationLabStateCopyWithImpl(this._self, this._then);

  final _ValidationLabState _self;
  final $Res Function(_ValidationLabState) _then;

/// Create a copy of ValidationLabState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = null,Object? feedbackProbeFixture = null,}) {
  return _then(_ValidationLabState(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ValidationProbeConfig,feedbackProbeFixture: null == feedbackProbeFixture ? _self.feedbackProbeFixture : feedbackProbeFixture // ignore: cast_nullable_to_non_nullable
as FeedbackProbeFixture,
  ));
}

/// Create a copy of ValidationLabState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ValidationProbeConfigCopyWith<$Res> get config {
  
  return $ValidationProbeConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

// dart format on
