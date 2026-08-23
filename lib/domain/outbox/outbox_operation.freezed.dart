// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outbox_operation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutboxOperation {

 String get operationId; String get userId; String get type; String get payloadJson; String get configVersion; String get idempotencyKey; String get retryPolicyId; OutboxOperationState get state; int get attempts; DateTime get createdAt; DateTime? get nextAttemptAt; DateTime? get sendingStartedAt; OutboxFailureClassification? get failureClassification; OutboxFailureCause? get failureCause; String? get failureCode;
/// Create a copy of OutboxOperation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxOperationCopyWith<OutboxOperation> get copyWith => _$OutboxOperationCopyWithImpl<OutboxOperation>(this as OutboxOperation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutboxOperation&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.type, type) || other.type == type)&&(identical(other.payloadJson, payloadJson) || other.payloadJson == payloadJson)&&(identical(other.configVersion, configVersion) || other.configVersion == configVersion)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.retryPolicyId, retryPolicyId) || other.retryPolicyId == retryPolicyId)&&(identical(other.state, state) || other.state == state)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.nextAttemptAt, nextAttemptAt) || other.nextAttemptAt == nextAttemptAt)&&(identical(other.sendingStartedAt, sendingStartedAt) || other.sendingStartedAt == sendingStartedAt)&&(identical(other.failureClassification, failureClassification) || other.failureClassification == failureClassification)&&(identical(other.failureCause, failureCause) || other.failureCause == failureCause)&&(identical(other.failureCode, failureCode) || other.failureCode == failureCode));
}


@override
int get hashCode => Object.hash(runtimeType,operationId,userId,type,payloadJson,configVersion,idempotencyKey,retryPolicyId,state,attempts,createdAt,nextAttemptAt,sendingStartedAt,failureClassification,failureCause,failureCode);

@override
String toString() {
  return 'OutboxOperation(operationId: $operationId, userId: $userId, type: $type, payloadJson: $payloadJson, configVersion: $configVersion, idempotencyKey: $idempotencyKey, retryPolicyId: $retryPolicyId, state: $state, attempts: $attempts, createdAt: $createdAt, nextAttemptAt: $nextAttemptAt, sendingStartedAt: $sendingStartedAt, failureClassification: $failureClassification, failureCause: $failureCause, failureCode: $failureCode)';
}


}

/// @nodoc
abstract mixin class $OutboxOperationCopyWith<$Res>  {
  factory $OutboxOperationCopyWith(OutboxOperation value, $Res Function(OutboxOperation) _then) = _$OutboxOperationCopyWithImpl;
@useResult
$Res call({
 String operationId, String userId, String type, String payloadJson, String configVersion, String idempotencyKey, String retryPolicyId, OutboxOperationState state, int attempts, DateTime createdAt, DateTime? nextAttemptAt, DateTime? sendingStartedAt, OutboxFailureClassification? failureClassification, OutboxFailureCause? failureCause, String? failureCode
});




}
/// @nodoc
class _$OutboxOperationCopyWithImpl<$Res>
    implements $OutboxOperationCopyWith<$Res> {
  _$OutboxOperationCopyWithImpl(this._self, this._then);

  final OutboxOperation _self;
  final $Res Function(OutboxOperation) _then;

/// Create a copy of OutboxOperation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operationId = null,Object? userId = null,Object? type = null,Object? payloadJson = null,Object? configVersion = null,Object? idempotencyKey = null,Object? retryPolicyId = null,Object? state = null,Object? attempts = null,Object? createdAt = null,Object? nextAttemptAt = freezed,Object? sendingStartedAt = freezed,Object? failureClassification = freezed,Object? failureCause = freezed,Object? failureCode = freezed,}) {
  return _then(OutboxOperation(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,payloadJson: null == payloadJson ? _self.payloadJson : payloadJson // ignore: cast_nullable_to_non_nullable
as String,configVersion: null == configVersion ? _self.configVersion : configVersion // ignore: cast_nullable_to_non_nullable
as String,idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,retryPolicyId: null == retryPolicyId ? _self.retryPolicyId : retryPolicyId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as OutboxOperationState,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,nextAttemptAt: freezed == nextAttemptAt ? _self.nextAttemptAt : nextAttemptAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sendingStartedAt: freezed == sendingStartedAt ? _self.sendingStartedAt : sendingStartedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,failureClassification: freezed == failureClassification ? _self.failureClassification : failureClassification // ignore: cast_nullable_to_non_nullable
as OutboxFailureClassification?,failureCause: freezed == failureCause ? _self.failureCause : failureCause // ignore: cast_nullable_to_non_nullable
as OutboxFailureCause?,failureCode: freezed == failureCode ? _self.failureCode : failureCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OutboxOperation].
extension OutboxOperationPatterns on OutboxOperation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutboxOperation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutboxOperation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutboxOperation value)  $default,){
final _that = this;
switch (_that) {
case _OutboxOperation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutboxOperation value)?  $default,){
final _that = this;
switch (_that) {
case _OutboxOperation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operationId,  String userId,  String type,  String payloadJson,  String configVersion,  String idempotencyKey,  String retryPolicyId,  OutboxOperationState state,  int attempts,  DateTime createdAt,  DateTime? nextAttemptAt,  DateTime? sendingStartedAt,  OutboxFailureClassification? failureClassification,  OutboxFailureCause? failureCause,  String? failureCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutboxOperation() when $default != null:
return $default(_that.operationId,_that.userId,_that.type,_that.payloadJson,_that.configVersion,_that.idempotencyKey,_that.retryPolicyId,_that.state,_that.attempts,_that.createdAt,_that.nextAttemptAt,_that.sendingStartedAt,_that.failureClassification,_that.failureCause,_that.failureCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operationId,  String userId,  String type,  String payloadJson,  String configVersion,  String idempotencyKey,  String retryPolicyId,  OutboxOperationState state,  int attempts,  DateTime createdAt,  DateTime? nextAttemptAt,  DateTime? sendingStartedAt,  OutboxFailureClassification? failureClassification,  OutboxFailureCause? failureCause,  String? failureCode)  $default,) {final _that = this;
switch (_that) {
case _OutboxOperation():
return $default(_that.operationId,_that.userId,_that.type,_that.payloadJson,_that.configVersion,_that.idempotencyKey,_that.retryPolicyId,_that.state,_that.attempts,_that.createdAt,_that.nextAttemptAt,_that.sendingStartedAt,_that.failureClassification,_that.failureCause,_that.failureCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operationId,  String userId,  String type,  String payloadJson,  String configVersion,  String idempotencyKey,  String retryPolicyId,  OutboxOperationState state,  int attempts,  DateTime createdAt,  DateTime? nextAttemptAt,  DateTime? sendingStartedAt,  OutboxFailureClassification? failureClassification,  OutboxFailureCause? failureCause,  String? failureCode)?  $default,) {final _that = this;
switch (_that) {
case _OutboxOperation() when $default != null:
return $default(_that.operationId,_that.userId,_that.type,_that.payloadJson,_that.configVersion,_that.idempotencyKey,_that.retryPolicyId,_that.state,_that.attempts,_that.createdAt,_that.nextAttemptAt,_that.sendingStartedAt,_that.failureClassification,_that.failureCause,_that.failureCode);case _:
  return null;

}
}

}

/// @nodoc


class _OutboxOperation implements OutboxOperation {
  const _OutboxOperation({required this.operationId, required this.userId, required this.type, required this.payloadJson, required this.configVersion, required this.idempotencyKey, required this.retryPolicyId, required this.state, required this.attempts, required this.createdAt, this.nextAttemptAt, this.sendingStartedAt, this.failureClassification, this.failureCause, this.failureCode});
  

@override final  String operationId;
@override final  String userId;
@override final  String type;
@override final  String payloadJson;
@override final  String configVersion;
@override final  String idempotencyKey;
@override final  String retryPolicyId;
@override final  OutboxOperationState state;
@override final  int attempts;
@override final  DateTime createdAt;
@override final  DateTime? nextAttemptAt;
@override final  DateTime? sendingStartedAt;
@override final  OutboxFailureClassification? failureClassification;
@override final  OutboxFailureCause? failureCause;
@override final  String? failureCode;

/// Create a copy of OutboxOperation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxOperationCopyWith<_OutboxOperation> get copyWith => __$OutboxOperationCopyWithImpl<_OutboxOperation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutboxOperation&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.type, type) || other.type == type)&&(identical(other.payloadJson, payloadJson) || other.payloadJson == payloadJson)&&(identical(other.configVersion, configVersion) || other.configVersion == configVersion)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.retryPolicyId, retryPolicyId) || other.retryPolicyId == retryPolicyId)&&(identical(other.state, state) || other.state == state)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.nextAttemptAt, nextAttemptAt) || other.nextAttemptAt == nextAttemptAt)&&(identical(other.sendingStartedAt, sendingStartedAt) || other.sendingStartedAt == sendingStartedAt)&&(identical(other.failureClassification, failureClassification) || other.failureClassification == failureClassification)&&(identical(other.failureCause, failureCause) || other.failureCause == failureCause)&&(identical(other.failureCode, failureCode) || other.failureCode == failureCode));
}


@override
int get hashCode => Object.hash(runtimeType,operationId,userId,type,payloadJson,configVersion,idempotencyKey,retryPolicyId,state,attempts,createdAt,nextAttemptAt,sendingStartedAt,failureClassification,failureCause,failureCode);

@override
String toString() {
  return 'OutboxOperation(operationId: $operationId, userId: $userId, type: $type, payloadJson: $payloadJson, configVersion: $configVersion, idempotencyKey: $idempotencyKey, retryPolicyId: $retryPolicyId, state: $state, attempts: $attempts, createdAt: $createdAt, nextAttemptAt: $nextAttemptAt, sendingStartedAt: $sendingStartedAt, failureClassification: $failureClassification, failureCause: $failureCause, failureCode: $failureCode)';
}


}

/// @nodoc
abstract mixin class _$OutboxOperationCopyWith<$Res> implements $OutboxOperationCopyWith<$Res> {
  factory _$OutboxOperationCopyWith(_OutboxOperation value, $Res Function(_OutboxOperation) _then) = __$OutboxOperationCopyWithImpl;
@override @useResult
$Res call({
 String operationId, String userId, String type, String payloadJson, String configVersion, String idempotencyKey, String retryPolicyId, OutboxOperationState state, int attempts, DateTime createdAt, DateTime? nextAttemptAt, DateTime? sendingStartedAt, OutboxFailureClassification? failureClassification, OutboxFailureCause? failureCause, String? failureCode
});




}
/// @nodoc
class __$OutboxOperationCopyWithImpl<$Res>
    implements _$OutboxOperationCopyWith<$Res> {
  __$OutboxOperationCopyWithImpl(this._self, this._then);

  final _OutboxOperation _self;
  final $Res Function(_OutboxOperation) _then;

/// Create a copy of OutboxOperation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operationId = null,Object? userId = null,Object? type = null,Object? payloadJson = null,Object? configVersion = null,Object? idempotencyKey = null,Object? retryPolicyId = null,Object? state = null,Object? attempts = null,Object? createdAt = null,Object? nextAttemptAt = freezed,Object? sendingStartedAt = freezed,Object? failureClassification = freezed,Object? failureCause = freezed,Object? failureCode = freezed,}) {
  return _then(_OutboxOperation(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,payloadJson: null == payloadJson ? _self.payloadJson : payloadJson // ignore: cast_nullable_to_non_nullable
as String,configVersion: null == configVersion ? _self.configVersion : configVersion // ignore: cast_nullable_to_non_nullable
as String,idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,retryPolicyId: null == retryPolicyId ? _self.retryPolicyId : retryPolicyId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as OutboxOperationState,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,nextAttemptAt: freezed == nextAttemptAt ? _self.nextAttemptAt : nextAttemptAt // ignore: cast_nullable_to_non_nullable
as DateTime?,sendingStartedAt: freezed == sendingStartedAt ? _self.sendingStartedAt : sendingStartedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,failureClassification: freezed == failureClassification ? _self.failureClassification : failureClassification // ignore: cast_nullable_to_non_nullable
as OutboxFailureClassification?,failureCause: freezed == failureCause ? _self.failureCause : failureCause // ignore: cast_nullable_to_non_nullable
as OutboxFailureCause?,failureCode: freezed == failureCode ? _self.failureCode : failureCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
