// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_inventory_use_case.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventorySubmissionContext {

 String get userId; String get workflowId; String get actionId; String get configurationVersion; String get actionContractVersion;
/// Create a copy of InventorySubmissionContext
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventorySubmissionContextCopyWith<InventorySubmissionContext> get copyWith => _$InventorySubmissionContextCopyWithImpl<InventorySubmissionContext>(this as InventorySubmissionContext, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventorySubmissionContext;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventorySubmissionContext&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.workflowId, _this.workflowId) || other.workflowId == _this.workflowId)&&(identical(other.actionId, _this.actionId) || other.actionId == _this.actionId)&&(identical(other.configurationVersion, _this.configurationVersion) || other.configurationVersion == _this.configurationVersion)&&(identical(other.actionContractVersion, _this.actionContractVersion) || other.actionContractVersion == _this.actionContractVersion));
}


@override
int get hashCode {
  final _this = this as InventorySubmissionContext;
  return Object.hash(runtimeType,_this.userId,_this.workflowId,_this.actionId,_this.configurationVersion,_this.actionContractVersion);
}

@override
String toString() {
  final _this = this as InventorySubmissionContext;
  return 'InventorySubmissionContext(userId: ${_this.userId}, workflowId: ${_this.workflowId}, actionId: ${_this.actionId}, configurationVersion: ${_this.configurationVersion}, actionContractVersion: ${_this.actionContractVersion})';
}


}

/// @nodoc
abstract mixin class $InventorySubmissionContextCopyWith<$Res>  {
  factory $InventorySubmissionContextCopyWith(InventorySubmissionContext value, $Res Function(InventorySubmissionContext) _then) = _$InventorySubmissionContextCopyWithImpl;
@useResult
$Res call({
 String userId, String workflowId, String actionId, String configurationVersion, String actionContractVersion
});




}
/// @nodoc
class _$InventorySubmissionContextCopyWithImpl<$Res>
    implements $InventorySubmissionContextCopyWith<$Res> {
  _$InventorySubmissionContextCopyWithImpl(this._self, this._then);

  final InventorySubmissionContext _self;
  final $Res Function(InventorySubmissionContext) _then;

/// Create a copy of InventorySubmissionContext
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? workflowId = null,Object? actionId = null,Object? configurationVersion = null,Object? actionContractVersion = null,}) {
  return _then(InventorySubmissionContext(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as String,actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as String,configurationVersion: null == configurationVersion ? _self.configurationVersion : configurationVersion // ignore: cast_nullable_to_non_nullable
as String,actionContractVersion: null == actionContractVersion ? _self.actionContractVersion : actionContractVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InventorySubmissionContext].
extension InventorySubmissionContextPatterns on InventorySubmissionContext {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventorySubmissionContext value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventorySubmissionContext() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventorySubmissionContext value)  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionContext():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventorySubmissionContext value)?  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionContext() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String workflowId,  String actionId,  String configurationVersion,  String actionContractVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventorySubmissionContext() when $default != null:
return $default(_that.userId,_that.workflowId,_that.actionId,_that.configurationVersion,_that.actionContractVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String workflowId,  String actionId,  String configurationVersion,  String actionContractVersion)  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionContext():
return $default(_that.userId,_that.workflowId,_that.actionId,_that.configurationVersion,_that.actionContractVersion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String workflowId,  String actionId,  String configurationVersion,  String actionContractVersion)?  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionContext() when $default != null:
return $default(_that.userId,_that.workflowId,_that.actionId,_that.configurationVersion,_that.actionContractVersion);case _:
  return null;

}
}

}

/// @nodoc


class _InventorySubmissionContext implements InventorySubmissionContext {
  const _InventorySubmissionContext({required this.userId, required this.workflowId, required this.actionId, required this.configurationVersion, required this.actionContractVersion});
  

@override final  String userId;
@override final  String workflowId;
@override final  String actionId;
@override final  String configurationVersion;
@override final  String actionContractVersion;

/// Create a copy of InventorySubmissionContext
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventorySubmissionContextCopyWith<_InventorySubmissionContext> get copyWith => __$InventorySubmissionContextCopyWithImpl<_InventorySubmissionContext>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventorySubmissionContext&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.workflowId, workflowId) || other.workflowId == workflowId)&&(identical(other.actionId, actionId) || other.actionId == actionId)&&(identical(other.configurationVersion, configurationVersion) || other.configurationVersion == configurationVersion)&&(identical(other.actionContractVersion, actionContractVersion) || other.actionContractVersion == actionContractVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,workflowId,actionId,configurationVersion,actionContractVersion);
}

@override
String toString() {
    return 'InventorySubmissionContext(userId: $userId, workflowId: $workflowId, actionId: $actionId, configurationVersion: $configurationVersion, actionContractVersion: $actionContractVersion)';
}


}

/// @nodoc
abstract mixin class _$InventorySubmissionContextCopyWith<$Res> implements $InventorySubmissionContextCopyWith<$Res> {
  factory _$InventorySubmissionContextCopyWith(_InventorySubmissionContext value, $Res Function(_InventorySubmissionContext) _then) = __$InventorySubmissionContextCopyWithImpl;
@override @useResult
$Res call({
 String userId, String workflowId, String actionId, String configurationVersion, String actionContractVersion
});




}
/// @nodoc
class __$InventorySubmissionContextCopyWithImpl<$Res>
    implements _$InventorySubmissionContextCopyWith<$Res> {
  __$InventorySubmissionContextCopyWithImpl(this._self, this._then);

  final _InventorySubmissionContext _self;
  final $Res Function(_InventorySubmissionContext) _then;

/// Create a copy of InventorySubmissionContext
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? workflowId = null,Object? actionId = null,Object? configurationVersion = null,Object? actionContractVersion = null,}) {
  return _then(_InventorySubmissionContext(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as String,actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as String,configurationVersion: null == configurationVersion ? _self.configurationVersion : configurationVersion // ignore: cast_nullable_to_non_nullable
as String,actionContractVersion: null == actionContractVersion ? _self.actionContractVersion : actionContractVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
