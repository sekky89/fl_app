// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'validation_lab_page_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValidationLabPageState {

 ValidationProbeConfig get config; FeedbackProbeFixture get feedbackProbeFixture;
/// Create a copy of ValidationLabPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidationLabPageStateCopyWith<ValidationLabPageState> get copyWith => _$ValidationLabPageStateCopyWithImpl<ValidationLabPageState>(this as ValidationLabPageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidationLabPageState&&(identical(other.config, config) || other.config == config)&&(identical(other.feedbackProbeFixture, feedbackProbeFixture) || other.feedbackProbeFixture == feedbackProbeFixture));
}


@override
int get hashCode => Object.hash(runtimeType,config,feedbackProbeFixture);

@override
String toString() {
  return 'ValidationLabPageState(config: $config, feedbackProbeFixture: $feedbackProbeFixture)';
}


}

/// @nodoc
abstract mixin class $ValidationLabPageStateCopyWith<$Res>  {
  factory $ValidationLabPageStateCopyWith(ValidationLabPageState value, $Res Function(ValidationLabPageState) _then) = _$ValidationLabPageStateCopyWithImpl;
@useResult
$Res call({
 ValidationProbeConfig config, FeedbackProbeFixture feedbackProbeFixture
});


$ValidationProbeConfigCopyWith<$Res> get config;

}
/// @nodoc
class _$ValidationLabPageStateCopyWithImpl<$Res>
    implements $ValidationLabPageStateCopyWith<$Res> {
  _$ValidationLabPageStateCopyWithImpl(this._self, this._then);

  final ValidationLabPageState _self;
  final $Res Function(ValidationLabPageState) _then;

/// Create a copy of ValidationLabPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? config = null,Object? feedbackProbeFixture = null,}) {
  return _then(ValidationLabPageState(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ValidationProbeConfig,feedbackProbeFixture: null == feedbackProbeFixture ? _self.feedbackProbeFixture : feedbackProbeFixture // ignore: cast_nullable_to_non_nullable
as FeedbackProbeFixture,
  ));
}
/// Create a copy of ValidationLabPageState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ValidationProbeConfigCopyWith<$Res> get config {
  
  return $ValidationProbeConfigCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}


/// Adds pattern-matching-related methods to [ValidationLabPageState].
extension ValidationLabPageStatePatterns on ValidationLabPageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValidationLabPageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValidationLabPageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValidationLabPageState value)  $default,){
final _that = this;
switch (_that) {
case _ValidationLabPageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValidationLabPageState value)?  $default,){
final _that = this;
switch (_that) {
case _ValidationLabPageState() when $default != null:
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
case _ValidationLabPageState() when $default != null:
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
case _ValidationLabPageState():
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
case _ValidationLabPageState() when $default != null:
return $default(_that.config,_that.feedbackProbeFixture);case _:
  return null;

}
}

}

/// @nodoc


class _ValidationLabPageState extends ValidationLabPageState {
  const _ValidationLabPageState({required this.config, required this.feedbackProbeFixture}): super._();
  

@override final  ValidationProbeConfig config;
@override final  FeedbackProbeFixture feedbackProbeFixture;

/// Create a copy of ValidationLabPageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValidationLabPageStateCopyWith<_ValidationLabPageState> get copyWith => __$ValidationLabPageStateCopyWithImpl<_ValidationLabPageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValidationLabPageState&&(identical(other.config, config) || other.config == config)&&(identical(other.feedbackProbeFixture, feedbackProbeFixture) || other.feedbackProbeFixture == feedbackProbeFixture));
}


@override
int get hashCode => Object.hash(runtimeType,config,feedbackProbeFixture);

@override
String toString() {
  return 'ValidationLabPageState(config: $config, feedbackProbeFixture: $feedbackProbeFixture)';
}


}

/// @nodoc
abstract mixin class _$ValidationLabPageStateCopyWith<$Res> implements $ValidationLabPageStateCopyWith<$Res> {
  factory _$ValidationLabPageStateCopyWith(_ValidationLabPageState value, $Res Function(_ValidationLabPageState) _then) = __$ValidationLabPageStateCopyWithImpl;
@override @useResult
$Res call({
 ValidationProbeConfig config, FeedbackProbeFixture feedbackProbeFixture
});


@override $ValidationProbeConfigCopyWith<$Res> get config;

}
/// @nodoc
class __$ValidationLabPageStateCopyWithImpl<$Res>
    implements _$ValidationLabPageStateCopyWith<$Res> {
  __$ValidationLabPageStateCopyWithImpl(this._self, this._then);

  final _ValidationLabPageState _self;
  final $Res Function(_ValidationLabPageState) _then;

/// Create a copy of ValidationLabPageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? config = null,Object? feedbackProbeFixture = null,}) {
  return _then(_ValidationLabPageState(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ValidationProbeConfig,feedbackProbeFixture: null == feedbackProbeFixture ? _self.feedbackProbeFixture : feedbackProbeFixture // ignore: cast_nullable_to_non_nullable
as FeedbackProbeFixture,
  ));
}

/// Create a copy of ValidationLabPageState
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
