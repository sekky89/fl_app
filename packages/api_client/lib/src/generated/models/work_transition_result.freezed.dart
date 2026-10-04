// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_transition_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkTransitionResult {

 String get workId; WorkTransitionResultStatus get status;
/// Create a copy of WorkTransitionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkTransitionResultCopyWith<WorkTransitionResult> get copyWith => _$WorkTransitionResultCopyWithImpl<WorkTransitionResult>(this as WorkTransitionResult, _$identity);

  /// Serializes this WorkTransitionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkTransitionResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkTransitionResult&&(identical(other.workId, _this.workId) || other.workId == _this.workId)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkTransitionResult;
  return Object.hash(runtimeType,_this.workId,_this.status);
}

@override
String toString() {
  final _this = this as WorkTransitionResult;
  return 'WorkTransitionResult(workId: ${_this.workId}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $WorkTransitionResultCopyWith<$Res>  {
  factory $WorkTransitionResultCopyWith(WorkTransitionResult value, $Res Function(WorkTransitionResult) _then) = _$WorkTransitionResultCopyWithImpl;
@useResult
$Res call({
 String workId, WorkTransitionResultStatus status
});




}
/// @nodoc
class _$WorkTransitionResultCopyWithImpl<$Res>
    implements $WorkTransitionResultCopyWith<$Res> {
  _$WorkTransitionResultCopyWithImpl(this._self, this._then);

  final WorkTransitionResult _self;
  final $Res Function(WorkTransitionResult) _then;

/// Create a copy of WorkTransitionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workId = null,Object? status = null,}) {
  return _then(WorkTransitionResult(
workId: null == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WorkTransitionResultStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkTransitionResult].
extension WorkTransitionResultPatterns on WorkTransitionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkTransitionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkTransitionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkTransitionResult value)  $default,){
final _that = this;
switch (_that) {
case _WorkTransitionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkTransitionResult value)?  $default,){
final _that = this;
switch (_that) {
case _WorkTransitionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String workId,  WorkTransitionResultStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkTransitionResult() when $default != null:
return $default(_that.workId,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String workId,  WorkTransitionResultStatus status)  $default,) {final _that = this;
switch (_that) {
case _WorkTransitionResult():
return $default(_that.workId,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String workId,  WorkTransitionResultStatus status)?  $default,) {final _that = this;
switch (_that) {
case _WorkTransitionResult() when $default != null:
return $default(_that.workId,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkTransitionResult implements WorkTransitionResult {
  const _WorkTransitionResult({required this.workId, required this.status});
  factory _WorkTransitionResult.fromJson(Map<String, dynamic> json) => _$WorkTransitionResultFromJson(json);

@override final  String workId;
@override final  WorkTransitionResultStatus status;

/// Create a copy of WorkTransitionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkTransitionResultCopyWith<_WorkTransitionResult> get copyWith => __$WorkTransitionResultCopyWithImpl<_WorkTransitionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkTransitionResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkTransitionResult&&(identical(other.workId, workId) || other.workId == workId)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,workId,status);
}

@override
String toString() {
    return 'WorkTransitionResult(workId: $workId, status: $status)';
}


}

/// @nodoc
abstract mixin class _$WorkTransitionResultCopyWith<$Res> implements $WorkTransitionResultCopyWith<$Res> {
  factory _$WorkTransitionResultCopyWith(_WorkTransitionResult value, $Res Function(_WorkTransitionResult) _then) = __$WorkTransitionResultCopyWithImpl;
@override @useResult
$Res call({
 String workId, WorkTransitionResultStatus status
});




}
/// @nodoc
class __$WorkTransitionResultCopyWithImpl<$Res>
    implements _$WorkTransitionResultCopyWith<$Res> {
  __$WorkTransitionResultCopyWithImpl(this._self, this._then);

  final _WorkTransitionResult _self;
  final $Res Function(_WorkTransitionResult) _then;

/// Create a copy of WorkTransitionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workId = null,Object? status = null,}) {
  return _then(_WorkTransitionResult(
workId: null == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WorkTransitionResultStatus,
  ));
}


}

// dart format on
