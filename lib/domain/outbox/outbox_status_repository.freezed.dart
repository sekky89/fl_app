// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outbox_status_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutboxQueueStatus {

 int get pendingCount; int get failedCount; bool get isSynchronizing; DateTime? get lastCompletedAt;
/// Create a copy of OutboxQueueStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxQueueStatusCopyWith<OutboxQueueStatus> get copyWith => _$OutboxQueueStatusCopyWithImpl<OutboxQueueStatus>(this as OutboxQueueStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutboxQueueStatus&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.failedCount, failedCount) || other.failedCount == failedCount)&&(identical(other.isSynchronizing, isSynchronizing) || other.isSynchronizing == isSynchronizing)&&(identical(other.lastCompletedAt, lastCompletedAt) || other.lastCompletedAt == lastCompletedAt));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,failedCount,isSynchronizing,lastCompletedAt);

@override
String toString() {
  return 'OutboxQueueStatus(pendingCount: $pendingCount, failedCount: $failedCount, isSynchronizing: $isSynchronizing, lastCompletedAt: $lastCompletedAt)';
}


}

/// @nodoc
abstract mixin class $OutboxQueueStatusCopyWith<$Res>  {
  factory $OutboxQueueStatusCopyWith(OutboxQueueStatus value, $Res Function(OutboxQueueStatus) _then) = _$OutboxQueueStatusCopyWithImpl;
@useResult
$Res call({
 int pendingCount, int failedCount, bool isSynchronizing, DateTime? lastCompletedAt
});




}
/// @nodoc
class _$OutboxQueueStatusCopyWithImpl<$Res>
    implements $OutboxQueueStatusCopyWith<$Res> {
  _$OutboxQueueStatusCopyWithImpl(this._self, this._then);

  final OutboxQueueStatus _self;
  final $Res Function(OutboxQueueStatus) _then;

/// Create a copy of OutboxQueueStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pendingCount = null,Object? failedCount = null,Object? isSynchronizing = null,Object? lastCompletedAt = freezed,}) {
  return _then(OutboxQueueStatus(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,isSynchronizing: null == isSynchronizing ? _self.isSynchronizing : isSynchronizing // ignore: cast_nullable_to_non_nullable
as bool,lastCompletedAt: freezed == lastCompletedAt ? _self.lastCompletedAt : lastCompletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OutboxQueueStatus].
extension OutboxQueueStatusPatterns on OutboxQueueStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutboxQueueStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutboxQueueStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutboxQueueStatus value)  $default,){
final _that = this;
switch (_that) {
case _OutboxQueueStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutboxQueueStatus value)?  $default,){
final _that = this;
switch (_that) {
case _OutboxQueueStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pendingCount,  int failedCount,  bool isSynchronizing,  DateTime? lastCompletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutboxQueueStatus() when $default != null:
return $default(_that.pendingCount,_that.failedCount,_that.isSynchronizing,_that.lastCompletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pendingCount,  int failedCount,  bool isSynchronizing,  DateTime? lastCompletedAt)  $default,) {final _that = this;
switch (_that) {
case _OutboxQueueStatus():
return $default(_that.pendingCount,_that.failedCount,_that.isSynchronizing,_that.lastCompletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pendingCount,  int failedCount,  bool isSynchronizing,  DateTime? lastCompletedAt)?  $default,) {final _that = this;
switch (_that) {
case _OutboxQueueStatus() when $default != null:
return $default(_that.pendingCount,_that.failedCount,_that.isSynchronizing,_that.lastCompletedAt);case _:
  return null;

}
}

}

/// @nodoc


class _OutboxQueueStatus implements OutboxQueueStatus {
  const _OutboxQueueStatus({required this.pendingCount, required this.failedCount, required this.isSynchronizing, this.lastCompletedAt});
  

@override final  int pendingCount;
@override final  int failedCount;
@override final  bool isSynchronizing;
@override final  DateTime? lastCompletedAt;

/// Create a copy of OutboxQueueStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxQueueStatusCopyWith<_OutboxQueueStatus> get copyWith => __$OutboxQueueStatusCopyWithImpl<_OutboxQueueStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutboxQueueStatus&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.failedCount, failedCount) || other.failedCount == failedCount)&&(identical(other.isSynchronizing, isSynchronizing) || other.isSynchronizing == isSynchronizing)&&(identical(other.lastCompletedAt, lastCompletedAt) || other.lastCompletedAt == lastCompletedAt));
}


@override
int get hashCode => Object.hash(runtimeType,pendingCount,failedCount,isSynchronizing,lastCompletedAt);

@override
String toString() {
  return 'OutboxQueueStatus(pendingCount: $pendingCount, failedCount: $failedCount, isSynchronizing: $isSynchronizing, lastCompletedAt: $lastCompletedAt)';
}


}

/// @nodoc
abstract mixin class _$OutboxQueueStatusCopyWith<$Res> implements $OutboxQueueStatusCopyWith<$Res> {
  factory _$OutboxQueueStatusCopyWith(_OutboxQueueStatus value, $Res Function(_OutboxQueueStatus) _then) = __$OutboxQueueStatusCopyWithImpl;
@override @useResult
$Res call({
 int pendingCount, int failedCount, bool isSynchronizing, DateTime? lastCompletedAt
});




}
/// @nodoc
class __$OutboxQueueStatusCopyWithImpl<$Res>
    implements _$OutboxQueueStatusCopyWith<$Res> {
  __$OutboxQueueStatusCopyWithImpl(this._self, this._then);

  final _OutboxQueueStatus _self;
  final $Res Function(_OutboxQueueStatus) _then;

/// Create a copy of OutboxQueueStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pendingCount = null,Object? failedCount = null,Object? isSynchronizing = null,Object? lastCompletedAt = freezed,}) {
  return _then(_OutboxQueueStatus(
pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,isSynchronizing: null == isSynchronizing ? _self.isSynchronizing : isSynchronizing // ignore: cast_nullable_to_non_nullable
as bool,lastCompletedAt: freezed == lastCompletedAt ? _self.lastCompletedAt : lastCompletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$FailedOutboxOperation {

 String get operationId; String get type; int get attempts; DateTime get createdAt; OutboxFailureClassification get classification; OutboxFailureKind get failureKind; bool get canRetry; String? get failureCode;
/// Create a copy of FailedOutboxOperation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FailedOutboxOperationCopyWith<FailedOutboxOperation> get copyWith => _$FailedOutboxOperationCopyWithImpl<FailedOutboxOperation>(this as FailedOutboxOperation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FailedOutboxOperation&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.classification, classification) || other.classification == classification)&&(identical(other.failureKind, failureKind) || other.failureKind == failureKind)&&(identical(other.canRetry, canRetry) || other.canRetry == canRetry)&&(identical(other.failureCode, failureCode) || other.failureCode == failureCode));
}


@override
int get hashCode => Object.hash(runtimeType,operationId,type,attempts,createdAt,classification,failureKind,canRetry,failureCode);

@override
String toString() {
  return 'FailedOutboxOperation(operationId: $operationId, type: $type, attempts: $attempts, createdAt: $createdAt, classification: $classification, failureKind: $failureKind, canRetry: $canRetry, failureCode: $failureCode)';
}


}

/// @nodoc
abstract mixin class $FailedOutboxOperationCopyWith<$Res>  {
  factory $FailedOutboxOperationCopyWith(FailedOutboxOperation value, $Res Function(FailedOutboxOperation) _then) = _$FailedOutboxOperationCopyWithImpl;
@useResult
$Res call({
 String operationId, String type, int attempts, DateTime createdAt, OutboxFailureClassification classification, OutboxFailureKind failureKind, bool canRetry, String? failureCode
});




}
/// @nodoc
class _$FailedOutboxOperationCopyWithImpl<$Res>
    implements $FailedOutboxOperationCopyWith<$Res> {
  _$FailedOutboxOperationCopyWithImpl(this._self, this._then);

  final FailedOutboxOperation _self;
  final $Res Function(FailedOutboxOperation) _then;

/// Create a copy of FailedOutboxOperation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operationId = null,Object? type = null,Object? attempts = null,Object? createdAt = null,Object? classification = null,Object? failureKind = null,Object? canRetry = null,Object? failureCode = freezed,}) {
  return _then(FailedOutboxOperation(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,classification: null == classification ? _self.classification : classification // ignore: cast_nullable_to_non_nullable
as OutboxFailureClassification,failureKind: null == failureKind ? _self.failureKind : failureKind // ignore: cast_nullable_to_non_nullable
as OutboxFailureKind,canRetry: null == canRetry ? _self.canRetry : canRetry // ignore: cast_nullable_to_non_nullable
as bool,failureCode: freezed == failureCode ? _self.failureCode : failureCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FailedOutboxOperation].
extension FailedOutboxOperationPatterns on FailedOutboxOperation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FailedOutboxOperation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FailedOutboxOperation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FailedOutboxOperation value)  $default,){
final _that = this;
switch (_that) {
case _FailedOutboxOperation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FailedOutboxOperation value)?  $default,){
final _that = this;
switch (_that) {
case _FailedOutboxOperation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operationId,  String type,  int attempts,  DateTime createdAt,  OutboxFailureClassification classification,  OutboxFailureKind failureKind,  bool canRetry,  String? failureCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FailedOutboxOperation() when $default != null:
return $default(_that.operationId,_that.type,_that.attempts,_that.createdAt,_that.classification,_that.failureKind,_that.canRetry,_that.failureCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operationId,  String type,  int attempts,  DateTime createdAt,  OutboxFailureClassification classification,  OutboxFailureKind failureKind,  bool canRetry,  String? failureCode)  $default,) {final _that = this;
switch (_that) {
case _FailedOutboxOperation():
return $default(_that.operationId,_that.type,_that.attempts,_that.createdAt,_that.classification,_that.failureKind,_that.canRetry,_that.failureCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operationId,  String type,  int attempts,  DateTime createdAt,  OutboxFailureClassification classification,  OutboxFailureKind failureKind,  bool canRetry,  String? failureCode)?  $default,) {final _that = this;
switch (_that) {
case _FailedOutboxOperation() when $default != null:
return $default(_that.operationId,_that.type,_that.attempts,_that.createdAt,_that.classification,_that.failureKind,_that.canRetry,_that.failureCode);case _:
  return null;

}
}

}

/// @nodoc


class _FailedOutboxOperation implements FailedOutboxOperation {
  const _FailedOutboxOperation({required this.operationId, required this.type, required this.attempts, required this.createdAt, required this.classification, required this.failureKind, required this.canRetry, this.failureCode});
  

@override final  String operationId;
@override final  String type;
@override final  int attempts;
@override final  DateTime createdAt;
@override final  OutboxFailureClassification classification;
@override final  OutboxFailureKind failureKind;
@override final  bool canRetry;
@override final  String? failureCode;

/// Create a copy of FailedOutboxOperation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailedOutboxOperationCopyWith<_FailedOutboxOperation> get copyWith => __$FailedOutboxOperationCopyWithImpl<_FailedOutboxOperation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FailedOutboxOperation&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.attempts, attempts) || other.attempts == attempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.classification, classification) || other.classification == classification)&&(identical(other.failureKind, failureKind) || other.failureKind == failureKind)&&(identical(other.canRetry, canRetry) || other.canRetry == canRetry)&&(identical(other.failureCode, failureCode) || other.failureCode == failureCode));
}


@override
int get hashCode => Object.hash(runtimeType,operationId,type,attempts,createdAt,classification,failureKind,canRetry,failureCode);

@override
String toString() {
  return 'FailedOutboxOperation(operationId: $operationId, type: $type, attempts: $attempts, createdAt: $createdAt, classification: $classification, failureKind: $failureKind, canRetry: $canRetry, failureCode: $failureCode)';
}


}

/// @nodoc
abstract mixin class _$FailedOutboxOperationCopyWith<$Res> implements $FailedOutboxOperationCopyWith<$Res> {
  factory _$FailedOutboxOperationCopyWith(_FailedOutboxOperation value, $Res Function(_FailedOutboxOperation) _then) = __$FailedOutboxOperationCopyWithImpl;
@override @useResult
$Res call({
 String operationId, String type, int attempts, DateTime createdAt, OutboxFailureClassification classification, OutboxFailureKind failureKind, bool canRetry, String? failureCode
});




}
/// @nodoc
class __$FailedOutboxOperationCopyWithImpl<$Res>
    implements _$FailedOutboxOperationCopyWith<$Res> {
  __$FailedOutboxOperationCopyWithImpl(this._self, this._then);

  final _FailedOutboxOperation _self;
  final $Res Function(_FailedOutboxOperation) _then;

/// Create a copy of FailedOutboxOperation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operationId = null,Object? type = null,Object? attempts = null,Object? createdAt = null,Object? classification = null,Object? failureKind = null,Object? canRetry = null,Object? failureCode = freezed,}) {
  return _then(_FailedOutboxOperation(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,classification: null == classification ? _self.classification : classification // ignore: cast_nullable_to_non_nullable
as OutboxFailureClassification,failureKind: null == failureKind ? _self.failureKind : failureKind // ignore: cast_nullable_to_non_nullable
as OutboxFailureKind,canRetry: null == canRetry ? _self.canRetry : canRetry // ignore: cast_nullable_to_non_nullable
as bool,failureCode: freezed == failureCode ? _self.failureCode : failureCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
