// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'api_performance_probe_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApiPerformanceProbeState {

 ApiPerformanceProbePhase get phase; String get baseUrl; ApiProbePayload get payload; bool get gzip; Duration get delay; ApiPerformanceProbeResult? get result;
/// Create a copy of ApiPerformanceProbeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApiPerformanceProbeStateCopyWith<ApiPerformanceProbeState> get copyWith => _$ApiPerformanceProbeStateCopyWithImpl<ApiPerformanceProbeState>(this as ApiPerformanceProbeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApiPerformanceProbeState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.gzip, gzip) || other.gzip == gzip)&&(identical(other.delay, delay) || other.delay == delay)&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,phase,baseUrl,payload,gzip,delay,result);

@override
String toString() {
  return 'ApiPerformanceProbeState(phase: $phase, baseUrl: $baseUrl, payload: $payload, gzip: $gzip, delay: $delay, result: $result)';
}


}

/// @nodoc
abstract mixin class $ApiPerformanceProbeStateCopyWith<$Res>  {
  factory $ApiPerformanceProbeStateCopyWith(ApiPerformanceProbeState value, $Res Function(ApiPerformanceProbeState) _then) = _$ApiPerformanceProbeStateCopyWithImpl;
@useResult
$Res call({
 ApiPerformanceProbePhase phase, String baseUrl, ApiProbePayload payload, bool gzip, Duration delay, ApiPerformanceProbeResult? result
});




}
/// @nodoc
class _$ApiPerformanceProbeStateCopyWithImpl<$Res>
    implements $ApiPerformanceProbeStateCopyWith<$Res> {
  _$ApiPerformanceProbeStateCopyWithImpl(this._self, this._then);

  final ApiPerformanceProbeState _self;
  final $Res Function(ApiPerformanceProbeState) _then;

/// Create a copy of ApiPerformanceProbeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? baseUrl = null,Object? payload = null,Object? gzip = null,Object? delay = null,Object? result = freezed,}) {
  return _then(ApiPerformanceProbeState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ApiPerformanceProbePhase,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as ApiProbePayload,gzip: null == gzip ? _self.gzip : gzip // ignore: cast_nullable_to_non_nullable
as bool,delay: null == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as Duration,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ApiPerformanceProbeResult?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApiPerformanceProbeState].
extension ApiPerformanceProbeStatePatterns on ApiPerformanceProbeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApiPerformanceProbeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApiPerformanceProbeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApiPerformanceProbeState value)  $default,){
final _that = this;
switch (_that) {
case _ApiPerformanceProbeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApiPerformanceProbeState value)?  $default,){
final _that = this;
switch (_that) {
case _ApiPerformanceProbeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiPerformanceProbePhase phase,  String baseUrl,  ApiProbePayload payload,  bool gzip,  Duration delay,  ApiPerformanceProbeResult? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApiPerformanceProbeState() when $default != null:
return $default(_that.phase,_that.baseUrl,_that.payload,_that.gzip,_that.delay,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiPerformanceProbePhase phase,  String baseUrl,  ApiProbePayload payload,  bool gzip,  Duration delay,  ApiPerformanceProbeResult? result)  $default,) {final _that = this;
switch (_that) {
case _ApiPerformanceProbeState():
return $default(_that.phase,_that.baseUrl,_that.payload,_that.gzip,_that.delay,_that.result);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiPerformanceProbePhase phase,  String baseUrl,  ApiProbePayload payload,  bool gzip,  Duration delay,  ApiPerformanceProbeResult? result)?  $default,) {final _that = this;
switch (_that) {
case _ApiPerformanceProbeState() when $default != null:
return $default(_that.phase,_that.baseUrl,_that.payload,_that.gzip,_that.delay,_that.result);case _:
  return null;

}
}

}

/// @nodoc


class _ApiPerformanceProbeState extends ApiPerformanceProbeState {
  const _ApiPerformanceProbeState({this.phase = ApiPerformanceProbePhase.idle, this.baseUrl = 'http://127.0.0.1:8080', this.payload = ApiProbePayload.large, this.gzip = true, this.delay = Duration.zero, this.result}): super._();
  

@override@JsonKey() final  ApiPerformanceProbePhase phase;
@override@JsonKey() final  String baseUrl;
@override@JsonKey() final  ApiProbePayload payload;
@override@JsonKey() final  bool gzip;
@override@JsonKey() final  Duration delay;
@override final  ApiPerformanceProbeResult? result;

/// Create a copy of ApiPerformanceProbeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApiPerformanceProbeStateCopyWith<_ApiPerformanceProbeState> get copyWith => __$ApiPerformanceProbeStateCopyWithImpl<_ApiPerformanceProbeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApiPerformanceProbeState&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.baseUrl, baseUrl) || other.baseUrl == baseUrl)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.gzip, gzip) || other.gzip == gzip)&&(identical(other.delay, delay) || other.delay == delay)&&(identical(other.result, result) || other.result == result));
}


@override
int get hashCode => Object.hash(runtimeType,phase,baseUrl,payload,gzip,delay,result);

@override
String toString() {
  return 'ApiPerformanceProbeState(phase: $phase, baseUrl: $baseUrl, payload: $payload, gzip: $gzip, delay: $delay, result: $result)';
}


}

/// @nodoc
abstract mixin class _$ApiPerformanceProbeStateCopyWith<$Res> implements $ApiPerformanceProbeStateCopyWith<$Res> {
  factory _$ApiPerformanceProbeStateCopyWith(_ApiPerformanceProbeState value, $Res Function(_ApiPerformanceProbeState) _then) = __$ApiPerformanceProbeStateCopyWithImpl;
@override @useResult
$Res call({
 ApiPerformanceProbePhase phase, String baseUrl, ApiProbePayload payload, bool gzip, Duration delay, ApiPerformanceProbeResult? result
});




}
/// @nodoc
class __$ApiPerformanceProbeStateCopyWithImpl<$Res>
    implements _$ApiPerformanceProbeStateCopyWith<$Res> {
  __$ApiPerformanceProbeStateCopyWithImpl(this._self, this._then);

  final _ApiPerformanceProbeState _self;
  final $Res Function(_ApiPerformanceProbeState) _then;

/// Create a copy of ApiPerformanceProbeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? baseUrl = null,Object? payload = null,Object? gzip = null,Object? delay = null,Object? result = freezed,}) {
  return _then(_ApiPerformanceProbeState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ApiPerformanceProbePhase,baseUrl: null == baseUrl ? _self.baseUrl : baseUrl // ignore: cast_nullable_to_non_nullable
as String,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as ApiProbePayload,gzip: null == gzip ? _self.gzip : gzip // ignore: cast_nullable_to_non_nullable
as bool,delay: null == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as Duration,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ApiPerformanceProbeResult?,
  ));
}


}

// dart format on
