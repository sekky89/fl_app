// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkResult {

 String get resultId; String get workLineId; PositiveDecimal get quantity; DateTime get performedAt; String get postingId;
/// Create a copy of WorkResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkResultCopyWith<WorkResult> get copyWith => _$WorkResultCopyWithImpl<WorkResult>(this as WorkResult, _$identity);

  /// Serializes this WorkResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkResult&&(identical(other.resultId, _this.resultId) || other.resultId == _this.resultId)&&(identical(other.workLineId, _this.workLineId) || other.workLineId == _this.workLineId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.performedAt, _this.performedAt) || other.performedAt == _this.performedAt)&&(identical(other.postingId, _this.postingId) || other.postingId == _this.postingId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkResult;
  return Object.hash(runtimeType,_this.resultId,_this.workLineId,_this.quantity,_this.performedAt,_this.postingId);
}

@override
String toString() {
  final _this = this as WorkResult;
  return 'WorkResult(resultId: ${_this.resultId}, workLineId: ${_this.workLineId}, quantity: ${_this.quantity}, performedAt: ${_this.performedAt}, postingId: ${_this.postingId})';
}


}

/// @nodoc
abstract mixin class $WorkResultCopyWith<$Res>  {
  factory $WorkResultCopyWith(WorkResult value, $Res Function(WorkResult) _then) = _$WorkResultCopyWithImpl;
@useResult
$Res call({
 String resultId, String workLineId, PositiveDecimal quantity, DateTime performedAt, String postingId
});




}
/// @nodoc
class _$WorkResultCopyWithImpl<$Res>
    implements $WorkResultCopyWith<$Res> {
  _$WorkResultCopyWithImpl(this._self, this._then);

  final WorkResult _self;
  final $Res Function(WorkResult) _then;

/// Create a copy of WorkResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? resultId = null,Object? workLineId = null,Object? quantity = null,Object? performedAt = null,Object? postingId = null,}) {
  return _then(WorkResult(
resultId: null == resultId ? _self.resultId : resultId // ignore: cast_nullable_to_non_nullable
as String,workLineId: null == workLineId ? _self.workLineId : workLineId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,performedAt: null == performedAt ? _self.performedAt : performedAt // ignore: cast_nullable_to_non_nullable
as DateTime,postingId: null == postingId ? _self.postingId : postingId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkResult].
extension WorkResultPatterns on WorkResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkResult value)  $default,){
final _that = this;
switch (_that) {
case _WorkResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkResult value)?  $default,){
final _that = this;
switch (_that) {
case _WorkResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String resultId,  String workLineId,  PositiveDecimal quantity,  DateTime performedAt,  String postingId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkResult() when $default != null:
return $default(_that.resultId,_that.workLineId,_that.quantity,_that.performedAt,_that.postingId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String resultId,  String workLineId,  PositiveDecimal quantity,  DateTime performedAt,  String postingId)  $default,) {final _that = this;
switch (_that) {
case _WorkResult():
return $default(_that.resultId,_that.workLineId,_that.quantity,_that.performedAt,_that.postingId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String resultId,  String workLineId,  PositiveDecimal quantity,  DateTime performedAt,  String postingId)?  $default,) {final _that = this;
switch (_that) {
case _WorkResult() when $default != null:
return $default(_that.resultId,_that.workLineId,_that.quantity,_that.performedAt,_that.postingId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkResult implements WorkResult {
  const _WorkResult({required this.resultId, required this.workLineId, required this.quantity, required this.performedAt, required this.postingId});
  factory _WorkResult.fromJson(Map<String, dynamic> json) => _$WorkResultFromJson(json);

@override final  String resultId;
@override final  String workLineId;
@override final  PositiveDecimal quantity;
@override final  DateTime performedAt;
@override final  String postingId;

/// Create a copy of WorkResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkResultCopyWith<_WorkResult> get copyWith => __$WorkResultCopyWithImpl<_WorkResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkResult&&(identical(other.resultId, resultId) || other.resultId == resultId)&&(identical(other.workLineId, workLineId) || other.workLineId == workLineId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.performedAt, performedAt) || other.performedAt == performedAt)&&(identical(other.postingId, postingId) || other.postingId == postingId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,resultId,workLineId,quantity,performedAt,postingId);
}

@override
String toString() {
    return 'WorkResult(resultId: $resultId, workLineId: $workLineId, quantity: $quantity, performedAt: $performedAt, postingId: $postingId)';
}


}

/// @nodoc
abstract mixin class _$WorkResultCopyWith<$Res> implements $WorkResultCopyWith<$Res> {
  factory _$WorkResultCopyWith(_WorkResult value, $Res Function(_WorkResult) _then) = __$WorkResultCopyWithImpl;
@override @useResult
$Res call({
 String resultId, String workLineId, PositiveDecimal quantity, DateTime performedAt, String postingId
});




}
/// @nodoc
class __$WorkResultCopyWithImpl<$Res>
    implements _$WorkResultCopyWith<$Res> {
  __$WorkResultCopyWithImpl(this._self, this._then);

  final _WorkResult _self;
  final $Res Function(_WorkResult) _then;

/// Create a copy of WorkResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? resultId = null,Object? workLineId = null,Object? quantity = null,Object? performedAt = null,Object? postingId = null,}) {
  return _then(_WorkResult(
resultId: null == resultId ? _self.resultId : resultId // ignore: cast_nullable_to_non_nullable
as String,workLineId: null == workLineId ? _self.workLineId : workLineId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,performedAt: null == performedAt ? _self.performedAt : performedAt // ignore: cast_nullable_to_non_nullable
as DateTime,postingId: null == postingId ? _self.postingId : postingId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
