// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_accepted.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionAccepted {

 String get operationId; String get clientOperationId; ActionAcceptedState get state; DateTime get acceptedAt;
/// Create a copy of ActionAccepted
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionAcceptedCopyWith<ActionAccepted> get copyWith => _$ActionAcceptedCopyWithImpl<ActionAccepted>(this as ActionAccepted, _$identity);

  /// Serializes this ActionAccepted to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActionAccepted;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionAccepted&&(identical(other.operationId, _this.operationId) || other.operationId == _this.operationId)&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.acceptedAt, _this.acceptedAt) || other.acceptedAt == _this.acceptedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActionAccepted;
  return Object.hash(runtimeType,_this.operationId,_this.clientOperationId,_this.state,_this.acceptedAt);
}

@override
String toString() {
  final _this = this as ActionAccepted;
  return 'ActionAccepted(operationId: ${_this.operationId}, clientOperationId: ${_this.clientOperationId}, state: ${_this.state}, acceptedAt: ${_this.acceptedAt})';
}


}

/// @nodoc
abstract mixin class $ActionAcceptedCopyWith<$Res>  {
  factory $ActionAcceptedCopyWith(ActionAccepted value, $Res Function(ActionAccepted) _then) = _$ActionAcceptedCopyWithImpl;
@useResult
$Res call({
 String operationId, String clientOperationId, ActionAcceptedState state, DateTime acceptedAt
});




}
/// @nodoc
class _$ActionAcceptedCopyWithImpl<$Res>
    implements $ActionAcceptedCopyWith<$Res> {
  _$ActionAcceptedCopyWithImpl(this._self, this._then);

  final ActionAccepted _self;
  final $Res Function(ActionAccepted) _then;

/// Create a copy of ActionAccepted
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operationId = null,Object? clientOperationId = null,Object? state = null,Object? acceptedAt = null,}) {
  return _then(ActionAccepted(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as ActionAcceptedState,acceptedAt: null == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionAccepted].
extension ActionAcceptedPatterns on ActionAccepted {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionAccepted value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionAccepted() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionAccepted value)  $default,){
final _that = this;
switch (_that) {
case _ActionAccepted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionAccepted value)?  $default,){
final _that = this;
switch (_that) {
case _ActionAccepted() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operationId,  String clientOperationId,  ActionAcceptedState state,  DateTime acceptedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionAccepted() when $default != null:
return $default(_that.operationId,_that.clientOperationId,_that.state,_that.acceptedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operationId,  String clientOperationId,  ActionAcceptedState state,  DateTime acceptedAt)  $default,) {final _that = this;
switch (_that) {
case _ActionAccepted():
return $default(_that.operationId,_that.clientOperationId,_that.state,_that.acceptedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operationId,  String clientOperationId,  ActionAcceptedState state,  DateTime acceptedAt)?  $default,) {final _that = this;
switch (_that) {
case _ActionAccepted() when $default != null:
return $default(_that.operationId,_that.clientOperationId,_that.state,_that.acceptedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionAccepted implements ActionAccepted {
  const _ActionAccepted({required this.operationId, required this.clientOperationId, required this.state, required this.acceptedAt});
  factory _ActionAccepted.fromJson(Map<String, dynamic> json) => _$ActionAcceptedFromJson(json);

@override final  String operationId;
@override final  String clientOperationId;
@override final  ActionAcceptedState state;
@override final  DateTime acceptedAt;

/// Create a copy of ActionAccepted
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionAcceptedCopyWith<_ActionAccepted> get copyWith => __$ActionAcceptedCopyWithImpl<_ActionAccepted>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionAcceptedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionAccepted&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.state, state) || other.state == state)&&(identical(other.acceptedAt, acceptedAt) || other.acceptedAt == acceptedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,operationId,clientOperationId,state,acceptedAt);
}

@override
String toString() {
    return 'ActionAccepted(operationId: $operationId, clientOperationId: $clientOperationId, state: $state, acceptedAt: $acceptedAt)';
}


}

/// @nodoc
abstract mixin class _$ActionAcceptedCopyWith<$Res> implements $ActionAcceptedCopyWith<$Res> {
  factory _$ActionAcceptedCopyWith(_ActionAccepted value, $Res Function(_ActionAccepted) _then) = __$ActionAcceptedCopyWithImpl;
@override @useResult
$Res call({
 String operationId, String clientOperationId, ActionAcceptedState state, DateTime acceptedAt
});




}
/// @nodoc
class __$ActionAcceptedCopyWithImpl<$Res>
    implements _$ActionAcceptedCopyWith<$Res> {
  __$ActionAcceptedCopyWithImpl(this._self, this._then);

  final _ActionAccepted _self;
  final $Res Function(_ActionAccepted) _then;

/// Create a copy of ActionAccepted
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operationId = null,Object? clientOperationId = null,Object? state = null,Object? acceptedAt = null,}) {
  return _then(_ActionAccepted(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as ActionAcceptedState,acceptedAt: null == acceptedAt ? _self.acceptedAt : acceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
