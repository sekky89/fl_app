// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_execution_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionExecutionRequest {

 String get clientOperationId; String get step1ItemId; List<ActionTarget> get targets;
/// Create a copy of ActionExecutionRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionExecutionRequestCopyWith<ActionExecutionRequest> get copyWith => _$ActionExecutionRequestCopyWithImpl<ActionExecutionRequest>(this as ActionExecutionRequest, _$identity);

  /// Serializes this ActionExecutionRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActionExecutionRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionExecutionRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.step1ItemId, _this.step1ItemId) || other.step1ItemId == _this.step1ItemId)&&const DeepCollectionEquality().equals(other.targets, _this.targets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActionExecutionRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.step1ItemId,const DeepCollectionEquality().hash(_this.targets));
}

@override
String toString() {
  final _this = this as ActionExecutionRequest;
  return 'ActionExecutionRequest(clientOperationId: ${_this.clientOperationId}, step1ItemId: ${_this.step1ItemId}, targets: ${_this.targets})';
}


}

/// @nodoc
abstract mixin class $ActionExecutionRequestCopyWith<$Res>  {
  factory $ActionExecutionRequestCopyWith(ActionExecutionRequest value, $Res Function(ActionExecutionRequest) _then) = _$ActionExecutionRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, String step1ItemId, List<ActionTarget> targets
});




}
/// @nodoc
class _$ActionExecutionRequestCopyWithImpl<$Res>
    implements $ActionExecutionRequestCopyWith<$Res> {
  _$ActionExecutionRequestCopyWithImpl(this._self, this._then);

  final ActionExecutionRequest _self;
  final $Res Function(ActionExecutionRequest) _then;

/// Create a copy of ActionExecutionRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? step1ItemId = null,Object? targets = null,}) {
  return _then(ActionExecutionRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,step1ItemId: null == step1ItemId ? _self.step1ItemId : step1ItemId // ignore: cast_nullable_to_non_nullable
as String,targets: null == targets ? _self.targets : targets // ignore: cast_nullable_to_non_nullable
as List<ActionTarget>,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionExecutionRequest].
extension ActionExecutionRequestPatterns on ActionExecutionRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionExecutionRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionExecutionRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionExecutionRequest value)  $default,){
final _that = this;
switch (_that) {
case _ActionExecutionRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionExecutionRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ActionExecutionRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  String step1ItemId,  List<ActionTarget> targets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionExecutionRequest() when $default != null:
return $default(_that.clientOperationId,_that.step1ItemId,_that.targets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  String step1ItemId,  List<ActionTarget> targets)  $default,) {final _that = this;
switch (_that) {
case _ActionExecutionRequest():
return $default(_that.clientOperationId,_that.step1ItemId,_that.targets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  String step1ItemId,  List<ActionTarget> targets)?  $default,) {final _that = this;
switch (_that) {
case _ActionExecutionRequest() when $default != null:
return $default(_that.clientOperationId,_that.step1ItemId,_that.targets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionExecutionRequest implements ActionExecutionRequest {
  const _ActionExecutionRequest({required this.clientOperationId, required this.step1ItemId, required  List<ActionTarget> targets}): _targets = targets;
  factory _ActionExecutionRequest.fromJson(Map<String, dynamic> json) => _$ActionExecutionRequestFromJson(json);

@override final  String clientOperationId;
@override final  String step1ItemId;
 final  List<ActionTarget> _targets;
@override List<ActionTarget> get targets {
  if (_targets is EqualUnmodifiableListView) return _targets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targets);
}


/// Create a copy of ActionExecutionRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionExecutionRequestCopyWith<_ActionExecutionRequest> get copyWith => __$ActionExecutionRequestCopyWithImpl<_ActionExecutionRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionExecutionRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionExecutionRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.step1ItemId, step1ItemId) || other.step1ItemId == step1ItemId)&&const DeepCollectionEquality().equals(other.targets, _targets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,step1ItemId,const DeepCollectionEquality().hash(_targets));
}

@override
String toString() {
    return 'ActionExecutionRequest(clientOperationId: $clientOperationId, step1ItemId: $step1ItemId, targets: $targets)';
}


}

/// @nodoc
abstract mixin class _$ActionExecutionRequestCopyWith<$Res> implements $ActionExecutionRequestCopyWith<$Res> {
  factory _$ActionExecutionRequestCopyWith(_ActionExecutionRequest value, $Res Function(_ActionExecutionRequest) _then) = __$ActionExecutionRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, String step1ItemId, List<ActionTarget> targets
});




}
/// @nodoc
class __$ActionExecutionRequestCopyWithImpl<$Res>
    implements _$ActionExecutionRequestCopyWith<$Res> {
  __$ActionExecutionRequestCopyWithImpl(this._self, this._then);

  final _ActionExecutionRequest _self;
  final $Res Function(_ActionExecutionRequest) _then;

/// Create a copy of ActionExecutionRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? step1ItemId = null,Object? targets = null,}) {
  return _then(_ActionExecutionRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,step1ItemId: null == step1ItemId ? _self.step1ItemId : step1ItemId // ignore: cast_nullable_to_non_nullable
as String,targets: null == targets ? _self._targets : targets // ignore: cast_nullable_to_non_nullable
as List<ActionTarget>,
  ));
}


}

// dart format on
