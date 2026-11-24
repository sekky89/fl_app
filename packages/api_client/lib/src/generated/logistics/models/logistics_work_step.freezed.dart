// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_work_step.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsWorkStep {


/// Create a copy of LogisticsWorkStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsWorkStepCopyWith<LogisticsWorkStep> get copyWith => _$LogisticsWorkStepCopyWithImpl<LogisticsWorkStep>(this as LogisticsWorkStep, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsWorkStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsWorkStep&&(identical(other.workKind, _this.workKind) || other.workKind == _this.workKind)&&(identical(other.sequence, _this.sequence) || other.sequence == _this.sequence)&&(identical(other.completedQuantity, _this.completedQuantity) || other.completedQuantity == _this.completedQuantity));
}


@override
int get hashCode {
  final _this = this as LogisticsWorkStep;
  return Object.hash(runtimeType,_this.workKind,_this.sequence,_this.completedQuantity);
}

@override
String toString() {
  final _this = this as LogisticsWorkStep;
  return 'LogisticsWorkStep(workKind: ${_this.workKind}, sequence: ${_this.sequence}, completedQuantity: ${_this.completedQuantity})';
}


}

/// @nodoc
abstract mixin class $LogisticsWorkStepCopyWith<$Res>  {
  factory $LogisticsWorkStepCopyWith(LogisticsWorkStep value, $Res Function(LogisticsWorkStep) _then) = _$LogisticsWorkStepCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_workKind, toJson: LogisticsWorkStep._write_workKind) LogisticsWorkStepWorkKind workKind,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_sequence, toJson: LogisticsWorkStep._write_sequence) int sequence,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_completedQuantity, toJson: LogisticsWorkStep._write_completedQuantity) int completedQuantity
});




}
/// @nodoc
class _$LogisticsWorkStepCopyWithImpl<$Res>
    implements $LogisticsWorkStepCopyWith<$Res> {
  _$LogisticsWorkStepCopyWithImpl(this._self, this._then);

  final LogisticsWorkStep _self;
  final $Res Function(LogisticsWorkStep) _then;

/// Create a copy of LogisticsWorkStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workKind = null,Object? sequence = null,Object? completedQuantity = null,}) {
  return _then(LogisticsWorkStep(
workKind: null == workKind ? _self.workKind : workKind // ignore: cast_nullable_to_non_nullable
as LogisticsWorkStepWorkKind,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,completedQuantity: null == completedQuantity ? _self.completedQuantity : completedQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsWorkStep].
extension LogisticsWorkStepPatterns on LogisticsWorkStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsWorkStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsWorkStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsWorkStep value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsWorkStep value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_workKind, toJson: LogisticsWorkStep._write_workKind)  LogisticsWorkStepWorkKind workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_sequence, toJson: LogisticsWorkStep._write_sequence)  int sequence, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_completedQuantity, toJson: LogisticsWorkStep._write_completedQuantity)  int completedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsWorkStep() when $default != null:
return $default(_that.workKind,_that.sequence,_that.completedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_workKind, toJson: LogisticsWorkStep._write_workKind)  LogisticsWorkStepWorkKind workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_sequence, toJson: LogisticsWorkStep._write_sequence)  int sequence, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_completedQuantity, toJson: LogisticsWorkStep._write_completedQuantity)  int completedQuantity)  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkStep():
return $default(_that.workKind,_that.sequence,_that.completedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_workKind, toJson: LogisticsWorkStep._write_workKind)  LogisticsWorkStepWorkKind workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_sequence, toJson: LogisticsWorkStep._write_sequence)  int sequence, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_completedQuantity, toJson: LogisticsWorkStep._write_completedQuantity)  int completedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkStep() when $default != null:
return $default(_that.workKind,_that.sequence,_that.completedQuantity);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsWorkStep extends LogisticsWorkStep {
  const _LogisticsWorkStep({@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_workKind, toJson: LogisticsWorkStep._write_workKind) required this.workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_sequence, toJson: LogisticsWorkStep._write_sequence) required this.sequence, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_completedQuantity, toJson: LogisticsWorkStep._write_completedQuantity) required this.completedQuantity}): super(workKind: workKind, sequence: sequence, completedQuantity: completedQuantity);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_workKind, toJson: LogisticsWorkStep._write_workKind) final  LogisticsWorkStepWorkKind workKind;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_sequence, toJson: LogisticsWorkStep._write_sequence) final  int sequence;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_completedQuantity, toJson: LogisticsWorkStep._write_completedQuantity) final  int completedQuantity;

/// Create a copy of LogisticsWorkStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsWorkStepCopyWith<_LogisticsWorkStep> get copyWith => __$LogisticsWorkStepCopyWithImpl<_LogisticsWorkStep>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsWorkStep&&(identical(other.workKind, workKind) || other.workKind == workKind)&&(identical(other.sequence, sequence) || other.sequence == sequence)&&(identical(other.completedQuantity, completedQuantity) || other.completedQuantity == completedQuantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,workKind,sequence,completedQuantity);
}

@override
String toString() {
    return 'LogisticsWorkStep(workKind: $workKind, sequence: $sequence, completedQuantity: $completedQuantity)';
}


}

/// @nodoc
abstract mixin class _$LogisticsWorkStepCopyWith<$Res> implements $LogisticsWorkStepCopyWith<$Res> {
  factory _$LogisticsWorkStepCopyWith(_LogisticsWorkStep value, $Res Function(_LogisticsWorkStep) _then) = __$LogisticsWorkStepCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_workKind, toJson: LogisticsWorkStep._write_workKind) LogisticsWorkStepWorkKind workKind,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_sequence, toJson: LogisticsWorkStep._write_sequence) int sequence,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkStep._read_completedQuantity, toJson: LogisticsWorkStep._write_completedQuantity) int completedQuantity
});




}
/// @nodoc
class __$LogisticsWorkStepCopyWithImpl<$Res>
    implements _$LogisticsWorkStepCopyWith<$Res> {
  __$LogisticsWorkStepCopyWithImpl(this._self, this._then);

  final _LogisticsWorkStep _self;
  final $Res Function(_LogisticsWorkStep) _then;

/// Create a copy of LogisticsWorkStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workKind = null,Object? sequence = null,Object? completedQuantity = null,}) {
  return _then(_LogisticsWorkStep(
workKind: null == workKind ? _self.workKind : workKind // ignore: cast_nullable_to_non_nullable
as LogisticsWorkStepWorkKind,sequence: null == sequence ? _self.sequence : sequence // ignore: cast_nullable_to_non_nullable
as int,completedQuantity: null == completedQuantity ? _self.completedQuantity : completedQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
