// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'operation_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OperationStatus {

 String get operationId; String get clientOperationId; OperationStatusState get state; DateTime get updatedAt; ActionExecutionResult? get result; ErrorResponse? get error;
/// Create a copy of OperationStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OperationStatusCopyWith<OperationStatus> get copyWith => _$OperationStatusCopyWithImpl<OperationStatus>(this as OperationStatus, _$identity);

  /// Serializes this OperationStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OperationStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OperationStatus&&(identical(other.operationId, _this.operationId) || other.operationId == _this.operationId)&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OperationStatus;
  return Object.hash(runtimeType,_this.operationId,_this.clientOperationId,_this.state,_this.updatedAt,_this.result,_this.error);
}

@override
String toString() {
  final _this = this as OperationStatus;
  return 'OperationStatus(operationId: ${_this.operationId}, clientOperationId: ${_this.clientOperationId}, state: ${_this.state}, updatedAt: ${_this.updatedAt}, result: ${_this.result}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $OperationStatusCopyWith<$Res>  {
  factory $OperationStatusCopyWith(OperationStatus value, $Res Function(OperationStatus) _then) = _$OperationStatusCopyWithImpl;
@useResult
$Res call({
 String operationId, String clientOperationId, OperationStatusState state, DateTime updatedAt, ActionExecutionResult? result, ErrorResponse? error
});


$ActionExecutionResultCopyWith<$Res>? get result;$ErrorResponseCopyWith<$Res>? get error;

}
/// @nodoc
class _$OperationStatusCopyWithImpl<$Res>
    implements $OperationStatusCopyWith<$Res> {
  _$OperationStatusCopyWithImpl(this._self, this._then);

  final OperationStatus _self;
  final $Res Function(OperationStatus) _then;

/// Create a copy of OperationStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operationId = null,Object? clientOperationId = null,Object? state = null,Object? updatedAt = null,Object? result = freezed,Object? error = freezed,}) {
  return _then(OperationStatus(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as OperationStatusState,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ActionExecutionResult?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ErrorResponse?,
  ));
}
/// Create a copy of OperationStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionExecutionResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ActionExecutionResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}/// Create a copy of OperationStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ErrorResponseCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $ErrorResponseCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// Adds pattern-matching-related methods to [OperationStatus].
extension OperationStatusPatterns on OperationStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OperationStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OperationStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OperationStatus value)  $default,){
final _that = this;
switch (_that) {
case _OperationStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OperationStatus value)?  $default,){
final _that = this;
switch (_that) {
case _OperationStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operationId,  String clientOperationId,  OperationStatusState state,  DateTime updatedAt,  ActionExecutionResult? result,  ErrorResponse? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OperationStatus() when $default != null:
return $default(_that.operationId,_that.clientOperationId,_that.state,_that.updatedAt,_that.result,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operationId,  String clientOperationId,  OperationStatusState state,  DateTime updatedAt,  ActionExecutionResult? result,  ErrorResponse? error)  $default,) {final _that = this;
switch (_that) {
case _OperationStatus():
return $default(_that.operationId,_that.clientOperationId,_that.state,_that.updatedAt,_that.result,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operationId,  String clientOperationId,  OperationStatusState state,  DateTime updatedAt,  ActionExecutionResult? result,  ErrorResponse? error)?  $default,) {final _that = this;
switch (_that) {
case _OperationStatus() when $default != null:
return $default(_that.operationId,_that.clientOperationId,_that.state,_that.updatedAt,_that.result,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OperationStatus implements OperationStatus {
  const _OperationStatus({required this.operationId, required this.clientOperationId, required this.state, required this.updatedAt, this.result, this.error});
  factory _OperationStatus.fromJson(Map<String, dynamic> json) => _$OperationStatusFromJson(json);

@override final  String operationId;
@override final  String clientOperationId;
@override final  OperationStatusState state;
@override final  DateTime updatedAt;
@override final  ActionExecutionResult? result;
@override final  ErrorResponse? error;

/// Create a copy of OperationStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OperationStatusCopyWith<_OperationStatus> get copyWith => __$OperationStatusCopyWithImpl<_OperationStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OperationStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OperationStatus&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.state, state) || other.state == state)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.result, result) || other.result == result)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,operationId,clientOperationId,state,updatedAt,result,error);
}

@override
String toString() {
    return 'OperationStatus(operationId: $operationId, clientOperationId: $clientOperationId, state: $state, updatedAt: $updatedAt, result: $result, error: $error)';
}


}

/// @nodoc
abstract mixin class _$OperationStatusCopyWith<$Res> implements $OperationStatusCopyWith<$Res> {
  factory _$OperationStatusCopyWith(_OperationStatus value, $Res Function(_OperationStatus) _then) = __$OperationStatusCopyWithImpl;
@override @useResult
$Res call({
 String operationId, String clientOperationId, OperationStatusState state, DateTime updatedAt, ActionExecutionResult? result, ErrorResponse? error
});


@override $ActionExecutionResultCopyWith<$Res>? get result;@override $ErrorResponseCopyWith<$Res>? get error;

}
/// @nodoc
class __$OperationStatusCopyWithImpl<$Res>
    implements _$OperationStatusCopyWith<$Res> {
  __$OperationStatusCopyWithImpl(this._self, this._then);

  final _OperationStatus _self;
  final $Res Function(_OperationStatus) _then;

/// Create a copy of OperationStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operationId = null,Object? clientOperationId = null,Object? state = null,Object? updatedAt = null,Object? result = freezed,Object? error = freezed,}) {
  return _then(_OperationStatus(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as OperationStatusState,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ActionExecutionResult?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ErrorResponse?,
  ));
}

/// Create a copy of OperationStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ActionExecutionResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ActionExecutionResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}/// Create a copy of OperationStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ErrorResponseCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $ErrorResponseCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}

// dart format on
