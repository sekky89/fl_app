// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outbox_status_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutboxStatusViewState {

 OutboxQueueStatus? get status; List<FailedOutboxOperation> get failedOperations; bool get isLoading; String? get activeOperationId; OutboxStatusLoadFailure? get failure;
/// Create a copy of OutboxStatusViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxStatusViewStateCopyWith<OutboxStatusViewState> get copyWith => _$OutboxStatusViewStateCopyWithImpl<OutboxStatusViewState>(this as OutboxStatusViewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutboxStatusViewState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.failedOperations, failedOperations)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.activeOperationId, activeOperationId) || other.activeOperationId == activeOperationId)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(failedOperations),isLoading,activeOperationId,failure);

@override
String toString() {
  return 'OutboxStatusViewState(status: $status, failedOperations: $failedOperations, isLoading: $isLoading, activeOperationId: $activeOperationId, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OutboxStatusViewStateCopyWith<$Res>  {
  factory $OutboxStatusViewStateCopyWith(OutboxStatusViewState value, $Res Function(OutboxStatusViewState) _then) = _$OutboxStatusViewStateCopyWithImpl;
@useResult
$Res call({
 OutboxQueueStatus? status, List<FailedOutboxOperation> failedOperations, bool isLoading, String? activeOperationId, OutboxStatusLoadFailure? failure
});


$OutboxQueueStatusCopyWith<$Res>? get status;

}
/// @nodoc
class _$OutboxStatusViewStateCopyWithImpl<$Res>
    implements $OutboxStatusViewStateCopyWith<$Res> {
  _$OutboxStatusViewStateCopyWithImpl(this._self, this._then);

  final OutboxStatusViewState _self;
  final $Res Function(OutboxStatusViewState) _then;

/// Create a copy of OutboxStatusViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? failedOperations = null,Object? isLoading = null,Object? activeOperationId = freezed,Object? failure = freezed,}) {
  return _then(OutboxStatusViewState(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OutboxQueueStatus?,failedOperations: null == failedOperations ? _self.failedOperations : failedOperations // ignore: cast_nullable_to_non_nullable
as List<FailedOutboxOperation>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,activeOperationId: freezed == activeOperationId ? _self.activeOperationId : activeOperationId // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as OutboxStatusLoadFailure?,
  ));
}
/// Create a copy of OutboxStatusViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OutboxQueueStatusCopyWith<$Res>? get status {
    if (_self.status == null) {
    return null;
  }

  return $OutboxQueueStatusCopyWith<$Res>(_self.status!, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [OutboxStatusViewState].
extension OutboxStatusViewStatePatterns on OutboxStatusViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutboxStatusViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutboxStatusViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutboxStatusViewState value)  $default,){
final _that = this;
switch (_that) {
case _OutboxStatusViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutboxStatusViewState value)?  $default,){
final _that = this;
switch (_that) {
case _OutboxStatusViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OutboxQueueStatus? status,  List<FailedOutboxOperation> failedOperations,  bool isLoading,  String? activeOperationId,  OutboxStatusLoadFailure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutboxStatusViewState() when $default != null:
return $default(_that.status,_that.failedOperations,_that.isLoading,_that.activeOperationId,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OutboxQueueStatus? status,  List<FailedOutboxOperation> failedOperations,  bool isLoading,  String? activeOperationId,  OutboxStatusLoadFailure? failure)  $default,) {final _that = this;
switch (_that) {
case _OutboxStatusViewState():
return $default(_that.status,_that.failedOperations,_that.isLoading,_that.activeOperationId,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OutboxQueueStatus? status,  List<FailedOutboxOperation> failedOperations,  bool isLoading,  String? activeOperationId,  OutboxStatusLoadFailure? failure)?  $default,) {final _that = this;
switch (_that) {
case _OutboxStatusViewState() when $default != null:
return $default(_that.status,_that.failedOperations,_that.isLoading,_that.activeOperationId,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _OutboxStatusViewState implements OutboxStatusViewState {
  const _OutboxStatusViewState({this.status,  List<FailedOutboxOperation> failedOperations = const [], this.isLoading = true, this.activeOperationId, this.failure}): _failedOperations = failedOperations;
  

@override final  OutboxQueueStatus? status;
 final  List<FailedOutboxOperation> _failedOperations;
@override@JsonKey() List<FailedOutboxOperation> get failedOperations {
  if (_failedOperations is EqualUnmodifiableListView) return _failedOperations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_failedOperations);
}

@override@JsonKey() final  bool isLoading;
@override final  String? activeOperationId;
@override final  OutboxStatusLoadFailure? failure;

/// Create a copy of OutboxStatusViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxStatusViewStateCopyWith<_OutboxStatusViewState> get copyWith => __$OutboxStatusViewStateCopyWithImpl<_OutboxStatusViewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutboxStatusViewState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._failedOperations, _failedOperations)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.activeOperationId, activeOperationId) || other.activeOperationId == activeOperationId)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_failedOperations),isLoading,activeOperationId,failure);

@override
String toString() {
  return 'OutboxStatusViewState(status: $status, failedOperations: $failedOperations, isLoading: $isLoading, activeOperationId: $activeOperationId, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$OutboxStatusViewStateCopyWith<$Res> implements $OutboxStatusViewStateCopyWith<$Res> {
  factory _$OutboxStatusViewStateCopyWith(_OutboxStatusViewState value, $Res Function(_OutboxStatusViewState) _then) = __$OutboxStatusViewStateCopyWithImpl;
@override @useResult
$Res call({
 OutboxQueueStatus? status, List<FailedOutboxOperation> failedOperations, bool isLoading, String? activeOperationId, OutboxStatusLoadFailure? failure
});


@override $OutboxQueueStatusCopyWith<$Res>? get status;

}
/// @nodoc
class __$OutboxStatusViewStateCopyWithImpl<$Res>
    implements _$OutboxStatusViewStateCopyWith<$Res> {
  __$OutboxStatusViewStateCopyWithImpl(this._self, this._then);

  final _OutboxStatusViewState _self;
  final $Res Function(_OutboxStatusViewState) _then;

/// Create a copy of OutboxStatusViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? failedOperations = null,Object? isLoading = null,Object? activeOperationId = freezed,Object? failure = freezed,}) {
  return _then(_OutboxStatusViewState(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OutboxQueueStatus?,failedOperations: null == failedOperations ? _self._failedOperations : failedOperations // ignore: cast_nullable_to_non_nullable
as List<FailedOutboxOperation>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,activeOperationId: freezed == activeOperationId ? _self.activeOperationId : activeOperationId // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as OutboxStatusLoadFailure?,
  ));
}

/// Create a copy of OutboxStatusViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OutboxQueueStatusCopyWith<$Res>? get status {
    if (_self.status == null) {
    return null;
  }

  return $OutboxQueueStatusCopyWith<$Res>(_self.status!, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
