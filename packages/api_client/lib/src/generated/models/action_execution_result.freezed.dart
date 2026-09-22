// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_execution_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionExecutionResult {

 String get operationId; String get clientOperationId; ActionExecutionResultState get state; DateTime get completedAt; List<ActionItemResult> get itemResults;
/// Create a copy of ActionExecutionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionExecutionResultCopyWith<ActionExecutionResult> get copyWith => _$ActionExecutionResultCopyWithImpl<ActionExecutionResult>(this as ActionExecutionResult, _$identity);

  /// Serializes this ActionExecutionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActionExecutionResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionExecutionResult&&(identical(other.operationId, _this.operationId) || other.operationId == _this.operationId)&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&const DeepCollectionEquality().equals(other.itemResults, _this.itemResults));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActionExecutionResult;
  return Object.hash(runtimeType,_this.operationId,_this.clientOperationId,_this.state,_this.completedAt,const DeepCollectionEquality().hash(_this.itemResults));
}

@override
String toString() {
  final _this = this as ActionExecutionResult;
  return 'ActionExecutionResult(operationId: ${_this.operationId}, clientOperationId: ${_this.clientOperationId}, state: ${_this.state}, completedAt: ${_this.completedAt}, itemResults: ${_this.itemResults})';
}


}

/// @nodoc
abstract mixin class $ActionExecutionResultCopyWith<$Res>  {
  factory $ActionExecutionResultCopyWith(ActionExecutionResult value, $Res Function(ActionExecutionResult) _then) = _$ActionExecutionResultCopyWithImpl;
@useResult
$Res call({
 String operationId, String clientOperationId, ActionExecutionResultState state, DateTime completedAt, List<ActionItemResult> itemResults
});




}
/// @nodoc
class _$ActionExecutionResultCopyWithImpl<$Res>
    implements $ActionExecutionResultCopyWith<$Res> {
  _$ActionExecutionResultCopyWithImpl(this._self, this._then);

  final ActionExecutionResult _self;
  final $Res Function(ActionExecutionResult) _then;

/// Create a copy of ActionExecutionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operationId = null,Object? clientOperationId = null,Object? state = null,Object? completedAt = null,Object? itemResults = null,}) {
  return _then(ActionExecutionResult(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as ActionExecutionResultState,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime,itemResults: null == itemResults ? _self.itemResults : itemResults // ignore: cast_nullable_to_non_nullable
as List<ActionItemResult>,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionExecutionResult].
extension ActionExecutionResultPatterns on ActionExecutionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionExecutionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionExecutionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionExecutionResult value)  $default,){
final _that = this;
switch (_that) {
case _ActionExecutionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionExecutionResult value)?  $default,){
final _that = this;
switch (_that) {
case _ActionExecutionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operationId,  String clientOperationId,  ActionExecutionResultState state,  DateTime completedAt,  List<ActionItemResult> itemResults)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionExecutionResult() when $default != null:
return $default(_that.operationId,_that.clientOperationId,_that.state,_that.completedAt,_that.itemResults);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operationId,  String clientOperationId,  ActionExecutionResultState state,  DateTime completedAt,  List<ActionItemResult> itemResults)  $default,) {final _that = this;
switch (_that) {
case _ActionExecutionResult():
return $default(_that.operationId,_that.clientOperationId,_that.state,_that.completedAt,_that.itemResults);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operationId,  String clientOperationId,  ActionExecutionResultState state,  DateTime completedAt,  List<ActionItemResult> itemResults)?  $default,) {final _that = this;
switch (_that) {
case _ActionExecutionResult() when $default != null:
return $default(_that.operationId,_that.clientOperationId,_that.state,_that.completedAt,_that.itemResults);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionExecutionResult implements ActionExecutionResult {
  const _ActionExecutionResult({required this.operationId, required this.clientOperationId, required this.state, required this.completedAt, required  List<ActionItemResult> itemResults}): _itemResults = itemResults;
  factory _ActionExecutionResult.fromJson(Map<String, dynamic> json) => _$ActionExecutionResultFromJson(json);

@override final  String operationId;
@override final  String clientOperationId;
@override final  ActionExecutionResultState state;
@override final  DateTime completedAt;
 final  List<ActionItemResult> _itemResults;
@override List<ActionItemResult> get itemResults {
  if (_itemResults is EqualUnmodifiableListView) return _itemResults;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemResults);
}


/// Create a copy of ActionExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionExecutionResultCopyWith<_ActionExecutionResult> get copyWith => __$ActionExecutionResultCopyWithImpl<_ActionExecutionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionExecutionResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionExecutionResult&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.state, state) || other.state == state)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&const DeepCollectionEquality().equals(other.itemResults, _itemResults));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,operationId,clientOperationId,state,completedAt,const DeepCollectionEquality().hash(_itemResults));
}

@override
String toString() {
    return 'ActionExecutionResult(operationId: $operationId, clientOperationId: $clientOperationId, state: $state, completedAt: $completedAt, itemResults: $itemResults)';
}


}

/// @nodoc
abstract mixin class _$ActionExecutionResultCopyWith<$Res> implements $ActionExecutionResultCopyWith<$Res> {
  factory _$ActionExecutionResultCopyWith(_ActionExecutionResult value, $Res Function(_ActionExecutionResult) _then) = __$ActionExecutionResultCopyWithImpl;
@override @useResult
$Res call({
 String operationId, String clientOperationId, ActionExecutionResultState state, DateTime completedAt, List<ActionItemResult> itemResults
});




}
/// @nodoc
class __$ActionExecutionResultCopyWithImpl<$Res>
    implements _$ActionExecutionResultCopyWith<$Res> {
  __$ActionExecutionResultCopyWithImpl(this._self, this._then);

  final _ActionExecutionResult _self;
  final $Res Function(_ActionExecutionResult) _then;

/// Create a copy of ActionExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operationId = null,Object? clientOperationId = null,Object? state = null,Object? completedAt = null,Object? itemResults = null,}) {
  return _then(_ActionExecutionResult(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as ActionExecutionResultState,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime,itemResults: null == itemResults ? _self._itemResults : itemResults // ignore: cast_nullable_to_non_nullable
as List<ActionItemResult>,
  ));
}


}

// dart format on
