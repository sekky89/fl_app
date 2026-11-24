// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_work_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsWorkResult {


/// Create a copy of LogisticsWorkResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsWorkResultCopyWith<LogisticsWorkResult> get copyWith => _$LogisticsWorkResultCopyWithImpl<LogisticsWorkResult>(this as LogisticsWorkResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsWorkResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsWorkResult&&(identical(other.workResultId, _this.workResultId) || other.workResultId == _this.workResultId)&&(identical(other.workOrderId, _this.workOrderId) || other.workOrderId == _this.workOrderId)&&(identical(other.workKind, _this.workKind) || other.workKind == _this.workKind)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as LogisticsWorkResult;
  return Object.hash(runtimeType,_this.workResultId,_this.workOrderId,_this.workKind,_this.quantity);
}

@override
String toString() {
  final _this = this as LogisticsWorkResult;
  return 'LogisticsWorkResult(workResultId: ${_this.workResultId}, workOrderId: ${_this.workOrderId}, workKind: ${_this.workKind}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $LogisticsWorkResultCopyWith<$Res>  {
  factory $LogisticsWorkResultCopyWith(LogisticsWorkResult value, $Res Function(LogisticsWorkResult) _then) = _$LogisticsWorkResultCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workResultId, toJson: LogisticsWorkResult._write_workResultId) int workResultId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workOrderId, toJson: LogisticsWorkResult._write_workOrderId) int workOrderId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workKind, toJson: LogisticsWorkResult._write_workKind) LogisticsWorkResultWorkKind workKind,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_quantity, toJson: LogisticsWorkResult._write_quantity) int quantity
});




}
/// @nodoc
class _$LogisticsWorkResultCopyWithImpl<$Res>
    implements $LogisticsWorkResultCopyWith<$Res> {
  _$LogisticsWorkResultCopyWithImpl(this._self, this._then);

  final LogisticsWorkResult _self;
  final $Res Function(LogisticsWorkResult) _then;

/// Create a copy of LogisticsWorkResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workResultId = null,Object? workOrderId = null,Object? workKind = null,Object? quantity = null,}) {
  return _then(LogisticsWorkResult(
workResultId: null == workResultId ? _self.workResultId : workResultId // ignore: cast_nullable_to_non_nullable
as int,workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int,workKind: null == workKind ? _self.workKind : workKind // ignore: cast_nullable_to_non_nullable
as LogisticsWorkResultWorkKind,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsWorkResult].
extension LogisticsWorkResultPatterns on LogisticsWorkResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsWorkResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsWorkResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsWorkResult value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsWorkResult value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workResultId, toJson: LogisticsWorkResult._write_workResultId)  int workResultId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workOrderId, toJson: LogisticsWorkResult._write_workOrderId)  int workOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workKind, toJson: LogisticsWorkResult._write_workKind)  LogisticsWorkResultWorkKind workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_quantity, toJson: LogisticsWorkResult._write_quantity)  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsWorkResult() when $default != null:
return $default(_that.workResultId,_that.workOrderId,_that.workKind,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workResultId, toJson: LogisticsWorkResult._write_workResultId)  int workResultId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workOrderId, toJson: LogisticsWorkResult._write_workOrderId)  int workOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workKind, toJson: LogisticsWorkResult._write_workKind)  LogisticsWorkResultWorkKind workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_quantity, toJson: LogisticsWorkResult._write_quantity)  int quantity)  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkResult():
return $default(_that.workResultId,_that.workOrderId,_that.workKind,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workResultId, toJson: LogisticsWorkResult._write_workResultId)  int workResultId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workOrderId, toJson: LogisticsWorkResult._write_workOrderId)  int workOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workKind, toJson: LogisticsWorkResult._write_workKind)  LogisticsWorkResultWorkKind workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_quantity, toJson: LogisticsWorkResult._write_quantity)  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkResult() when $default != null:
return $default(_that.workResultId,_that.workOrderId,_that.workKind,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsWorkResult extends LogisticsWorkResult {
  const _LogisticsWorkResult({@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workResultId, toJson: LogisticsWorkResult._write_workResultId) required this.workResultId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workOrderId, toJson: LogisticsWorkResult._write_workOrderId) required this.workOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workKind, toJson: LogisticsWorkResult._write_workKind) required this.workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_quantity, toJson: LogisticsWorkResult._write_quantity) required this.quantity}): super(workResultId: workResultId, workOrderId: workOrderId, workKind: workKind, quantity: quantity);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workResultId, toJson: LogisticsWorkResult._write_workResultId) final  int workResultId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workOrderId, toJson: LogisticsWorkResult._write_workOrderId) final  int workOrderId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workKind, toJson: LogisticsWorkResult._write_workKind) final  LogisticsWorkResultWorkKind workKind;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_quantity, toJson: LogisticsWorkResult._write_quantity) final  int quantity;

/// Create a copy of LogisticsWorkResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsWorkResultCopyWith<_LogisticsWorkResult> get copyWith => __$LogisticsWorkResultCopyWithImpl<_LogisticsWorkResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsWorkResult&&(identical(other.workResultId, workResultId) || other.workResultId == workResultId)&&(identical(other.workOrderId, workOrderId) || other.workOrderId == workOrderId)&&(identical(other.workKind, workKind) || other.workKind == workKind)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,workResultId,workOrderId,workKind,quantity);
}

@override
String toString() {
    return 'LogisticsWorkResult(workResultId: $workResultId, workOrderId: $workOrderId, workKind: $workKind, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$LogisticsWorkResultCopyWith<$Res> implements $LogisticsWorkResultCopyWith<$Res> {
  factory _$LogisticsWorkResultCopyWith(_LogisticsWorkResult value, $Res Function(_LogisticsWorkResult) _then) = __$LogisticsWorkResultCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workResultId, toJson: LogisticsWorkResult._write_workResultId) int workResultId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workOrderId, toJson: LogisticsWorkResult._write_workOrderId) int workOrderId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_workKind, toJson: LogisticsWorkResult._write_workKind) LogisticsWorkResultWorkKind workKind,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkResult._read_quantity, toJson: LogisticsWorkResult._write_quantity) int quantity
});




}
/// @nodoc
class __$LogisticsWorkResultCopyWithImpl<$Res>
    implements _$LogisticsWorkResultCopyWith<$Res> {
  __$LogisticsWorkResultCopyWithImpl(this._self, this._then);

  final _LogisticsWorkResult _self;
  final $Res Function(_LogisticsWorkResult) _then;

/// Create a copy of LogisticsWorkResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workResultId = null,Object? workOrderId = null,Object? workKind = null,Object? quantity = null,}) {
  return _then(_LogisticsWorkResult(
workResultId: null == workResultId ? _self.workResultId : workResultId // ignore: cast_nullable_to_non_nullable
as int,workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int,workKind: null == workKind ? _self.workKind : workKind // ignore: cast_nullable_to_non_nullable
as LogisticsWorkResultWorkKind,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
