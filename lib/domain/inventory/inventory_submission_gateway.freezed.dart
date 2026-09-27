// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_submission_gateway.dart';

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

/// @nodoc
mixin _$InventorySubmissionCommand {

 InventorySubmissionRequest get request; String get userId; String get workflowId; String get actionId; String get configurationVersion; String get actionContractVersion; String get idempotencyKey; DateTime get createdAt;
/// Create a copy of InventorySubmissionCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventorySubmissionCommandCopyWith<InventorySubmissionCommand> get copyWith => _$InventorySubmissionCommandCopyWithImpl<InventorySubmissionCommand>(this as InventorySubmissionCommand, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventorySubmissionCommand;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventorySubmissionCommand&&(identical(other.request, _this.request) || other.request == _this.request)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.workflowId, _this.workflowId) || other.workflowId == _this.workflowId)&&(identical(other.actionId, _this.actionId) || other.actionId == _this.actionId)&&(identical(other.configurationVersion, _this.configurationVersion) || other.configurationVersion == _this.configurationVersion)&&(identical(other.actionContractVersion, _this.actionContractVersion) || other.actionContractVersion == _this.actionContractVersion)&&(identical(other.idempotencyKey, _this.idempotencyKey) || other.idempotencyKey == _this.idempotencyKey)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as InventorySubmissionCommand;
  return Object.hash(runtimeType,_this.request,_this.userId,_this.workflowId,_this.actionId,_this.configurationVersion,_this.actionContractVersion,_this.idempotencyKey,_this.createdAt);
}

@override
String toString() {
  final _this = this as InventorySubmissionCommand;
  return 'InventorySubmissionCommand(request: ${_this.request}, userId: ${_this.userId}, workflowId: ${_this.workflowId}, actionId: ${_this.actionId}, configurationVersion: ${_this.configurationVersion}, actionContractVersion: ${_this.actionContractVersion}, idempotencyKey: ${_this.idempotencyKey}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $InventorySubmissionCommandCopyWith<$Res>  {
  factory $InventorySubmissionCommandCopyWith(InventorySubmissionCommand value, $Res Function(InventorySubmissionCommand) _then) = _$InventorySubmissionCommandCopyWithImpl;
@useResult
$Res call({
 InventorySubmissionRequest request, String userId, String workflowId, String actionId, String configurationVersion, String actionContractVersion, String idempotencyKey, DateTime createdAt
});


$InventorySubmissionRequestCopyWith<$Res> get request;

}
/// @nodoc
class _$InventorySubmissionCommandCopyWithImpl<$Res>
    implements $InventorySubmissionCommandCopyWith<$Res> {
  _$InventorySubmissionCommandCopyWithImpl(this._self, this._then);

  final InventorySubmissionCommand _self;
  final $Res Function(InventorySubmissionCommand) _then;

/// Create a copy of InventorySubmissionCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? request = null,Object? userId = null,Object? workflowId = null,Object? actionId = null,Object? configurationVersion = null,Object? actionContractVersion = null,Object? idempotencyKey = null,Object? createdAt = null,}) {
  return _then(InventorySubmissionCommand(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as InventorySubmissionRequest,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as String,actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as String,configurationVersion: null == configurationVersion ? _self.configurationVersion : configurationVersion // ignore: cast_nullable_to_non_nullable
as String,actionContractVersion: null == actionContractVersion ? _self.actionContractVersion : actionContractVersion // ignore: cast_nullable_to_non_nullable
as String,idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of InventorySubmissionCommand
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventorySubmissionRequestCopyWith<$Res> get request {
  
  return $InventorySubmissionRequestCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}


/// Adds pattern-matching-related methods to [InventorySubmissionCommand].
extension InventorySubmissionCommandPatterns on InventorySubmissionCommand {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventorySubmissionCommand value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventorySubmissionCommand() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventorySubmissionCommand value)  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionCommand():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventorySubmissionCommand value)?  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionCommand() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventorySubmissionRequest request,  String userId,  String workflowId,  String actionId,  String configurationVersion,  String actionContractVersion,  String idempotencyKey,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventorySubmissionCommand() when $default != null:
return $default(_that.request,_that.userId,_that.workflowId,_that.actionId,_that.configurationVersion,_that.actionContractVersion,_that.idempotencyKey,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventorySubmissionRequest request,  String userId,  String workflowId,  String actionId,  String configurationVersion,  String actionContractVersion,  String idempotencyKey,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionCommand():
return $default(_that.request,_that.userId,_that.workflowId,_that.actionId,_that.configurationVersion,_that.actionContractVersion,_that.idempotencyKey,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventorySubmissionRequest request,  String userId,  String workflowId,  String actionId,  String configurationVersion,  String actionContractVersion,  String idempotencyKey,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionCommand() when $default != null:
return $default(_that.request,_that.userId,_that.workflowId,_that.actionId,_that.configurationVersion,_that.actionContractVersion,_that.idempotencyKey,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _InventorySubmissionCommand extends InventorySubmissionCommand {
   _InventorySubmissionCommand({required this.request, required this.userId, required this.workflowId, required this.actionId, required this.configurationVersion, required this.actionContractVersion, required this.idempotencyKey, required this.createdAt}): super._(userId: userId, workflowId: workflowId, actionId: actionId, configurationVersion: configurationVersion, actionContractVersion: actionContractVersion, idempotencyKey: idempotencyKey);
  

@override final  InventorySubmissionRequest request;
@override final  String userId;
@override final  String workflowId;
@override final  String actionId;
@override final  String configurationVersion;
@override final  String actionContractVersion;
@override final  String idempotencyKey;
@override final  DateTime createdAt;

/// Create a copy of InventorySubmissionCommand
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventorySubmissionCommandCopyWith<_InventorySubmissionCommand> get copyWith => __$InventorySubmissionCommandCopyWithImpl<_InventorySubmissionCommand>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventorySubmissionCommand&&(identical(other.request, request) || other.request == request)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.workflowId, workflowId) || other.workflowId == workflowId)&&(identical(other.actionId, actionId) || other.actionId == actionId)&&(identical(other.configurationVersion, configurationVersion) || other.configurationVersion == configurationVersion)&&(identical(other.actionContractVersion, actionContractVersion) || other.actionContractVersion == actionContractVersion)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request,userId,workflowId,actionId,configurationVersion,actionContractVersion,idempotencyKey,createdAt);
}

@override
String toString() {
    return 'InventorySubmissionCommand(request: $request, userId: $userId, workflowId: $workflowId, actionId: $actionId, configurationVersion: $configurationVersion, actionContractVersion: $actionContractVersion, idempotencyKey: $idempotencyKey, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$InventorySubmissionCommandCopyWith<$Res> implements $InventorySubmissionCommandCopyWith<$Res> {
  factory _$InventorySubmissionCommandCopyWith(_InventorySubmissionCommand value, $Res Function(_InventorySubmissionCommand) _then) = __$InventorySubmissionCommandCopyWithImpl;
@override @useResult
$Res call({
 InventorySubmissionRequest request, String userId, String workflowId, String actionId, String configurationVersion, String actionContractVersion, String idempotencyKey, DateTime createdAt
});


@override $InventorySubmissionRequestCopyWith<$Res> get request;

}
/// @nodoc
class __$InventorySubmissionCommandCopyWithImpl<$Res>
    implements _$InventorySubmissionCommandCopyWith<$Res> {
  __$InventorySubmissionCommandCopyWithImpl(this._self, this._then);

  final _InventorySubmissionCommand _self;
  final $Res Function(_InventorySubmissionCommand) _then;

/// Create a copy of InventorySubmissionCommand
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? request = null,Object? userId = null,Object? workflowId = null,Object? actionId = null,Object? configurationVersion = null,Object? actionContractVersion = null,Object? idempotencyKey = null,Object? createdAt = null,}) {
  return _then(_InventorySubmissionCommand(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as InventorySubmissionRequest,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as String,actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as String,configurationVersion: null == configurationVersion ? _self.configurationVersion : configurationVersion // ignore: cast_nullable_to_non_nullable
as String,actionContractVersion: null == actionContractVersion ? _self.actionContractVersion : actionContractVersion // ignore: cast_nullable_to_non_nullable
as String,idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of InventorySubmissionCommand
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventorySubmissionRequestCopyWith<$Res> get request {
  
  return $InventorySubmissionRequestCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}

/// @nodoc
mixin _$InventorySubmissionConfirmed {

 InventorySubmissionReceipt get receipt;
/// Create a copy of InventorySubmissionConfirmed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventorySubmissionConfirmedCopyWith<InventorySubmissionConfirmed> get copyWith => _$InventorySubmissionConfirmedCopyWithImpl<InventorySubmissionConfirmed>(this as InventorySubmissionConfirmed, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventorySubmissionConfirmed;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventorySubmissionConfirmed&&(identical(other.receipt, _this.receipt) || other.receipt == _this.receipt));
}


@override
int get hashCode {
  final _this = this as InventorySubmissionConfirmed;
  return Object.hash(runtimeType,_this.receipt);
}

@override
String toString() {
  final _this = this as InventorySubmissionConfirmed;
  return 'InventorySubmissionConfirmed(receipt: ${_this.receipt})';
}


}

/// @nodoc
abstract mixin class $InventorySubmissionConfirmedCopyWith<$Res>  {
  factory $InventorySubmissionConfirmedCopyWith(InventorySubmissionConfirmed value, $Res Function(InventorySubmissionConfirmed) _then) = _$InventorySubmissionConfirmedCopyWithImpl;
@useResult
$Res call({
 InventorySubmissionReceipt receipt
});


$InventorySubmissionReceiptCopyWith<$Res> get receipt;

}
/// @nodoc
class _$InventorySubmissionConfirmedCopyWithImpl<$Res>
    implements $InventorySubmissionConfirmedCopyWith<$Res> {
  _$InventorySubmissionConfirmedCopyWithImpl(this._self, this._then);

  final InventorySubmissionConfirmed _self;
  final $Res Function(InventorySubmissionConfirmed) _then;

/// Create a copy of InventorySubmissionConfirmed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? receipt = null,}) {
  return _then(InventorySubmissionConfirmed(
null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as InventorySubmissionReceipt,
  ));
}
/// Create a copy of InventorySubmissionConfirmed
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventorySubmissionReceiptCopyWith<$Res> get receipt {
  
  return $InventorySubmissionReceiptCopyWith<$Res>(_self.receipt, (value) {
    return _then(_self.copyWith(receipt: value));
  });
}
}


/// Adds pattern-matching-related methods to [InventorySubmissionConfirmed].
extension InventorySubmissionConfirmedPatterns on InventorySubmissionConfirmed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventorySubmissionConfirmed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventorySubmissionConfirmed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventorySubmissionConfirmed value)  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionConfirmed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventorySubmissionConfirmed value)?  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionConfirmed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventorySubmissionReceipt receipt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventorySubmissionConfirmed() when $default != null:
return $default(_that.receipt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventorySubmissionReceipt receipt)  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionConfirmed():
return $default(_that.receipt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventorySubmissionReceipt receipt)?  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionConfirmed() when $default != null:
return $default(_that.receipt);case _:
  return null;

}
}

}

/// @nodoc


class _InventorySubmissionConfirmed extends InventorySubmissionConfirmed {
  const _InventorySubmissionConfirmed(this.receipt): super._();
  

@override final  InventorySubmissionReceipt receipt;

/// Create a copy of InventorySubmissionConfirmed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventorySubmissionConfirmedCopyWith<_InventorySubmissionConfirmed> get copyWith => __$InventorySubmissionConfirmedCopyWithImpl<_InventorySubmissionConfirmed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventorySubmissionConfirmed&&(identical(other.receipt, receipt) || other.receipt == receipt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,receipt);
}

@override
String toString() {
    return 'InventorySubmissionConfirmed(receipt: $receipt)';
}


}

/// @nodoc
abstract mixin class _$InventorySubmissionConfirmedCopyWith<$Res> implements $InventorySubmissionConfirmedCopyWith<$Res> {
  factory _$InventorySubmissionConfirmedCopyWith(_InventorySubmissionConfirmed value, $Res Function(_InventorySubmissionConfirmed) _then) = __$InventorySubmissionConfirmedCopyWithImpl;
@override @useResult
$Res call({
 InventorySubmissionReceipt receipt
});


@override $InventorySubmissionReceiptCopyWith<$Res> get receipt;

}
/// @nodoc
class __$InventorySubmissionConfirmedCopyWithImpl<$Res>
    implements _$InventorySubmissionConfirmedCopyWith<$Res> {
  __$InventorySubmissionConfirmedCopyWithImpl(this._self, this._then);

  final _InventorySubmissionConfirmed _self;
  final $Res Function(_InventorySubmissionConfirmed) _then;

/// Create a copy of InventorySubmissionConfirmed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? receipt = null,}) {
  return _then(_InventorySubmissionConfirmed(
null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as InventorySubmissionReceipt,
  ));
}

/// Create a copy of InventorySubmissionConfirmed
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventorySubmissionReceiptCopyWith<$Res> get receipt {
  
  return $InventorySubmissionReceiptCopyWith<$Res>(_self.receipt, (value) {
    return _then(_self.copyWith(receipt: value));
  });
}
}

/// @nodoc
mixin _$InventorySubmissionFieldError {

 String? get targetItemId; String get fieldId; String get code;
/// Create a copy of InventorySubmissionFieldError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventorySubmissionFieldErrorCopyWith<InventorySubmissionFieldError> get copyWith => _$InventorySubmissionFieldErrorCopyWithImpl<InventorySubmissionFieldError>(this as InventorySubmissionFieldError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventorySubmissionFieldError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventorySubmissionFieldError&&const DeepCollectionEquality().equals(other.parameters, _this.parameters)&&(identical(other.targetItemId, _this.targetItemId) || other.targetItemId == _this.targetItemId)&&(identical(other.fieldId, _this.fieldId) || other.fieldId == _this.fieldId)&&(identical(other.code, _this.code) || other.code == _this.code));
}


@override
int get hashCode {
  final _this = this as InventorySubmissionFieldError;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.parameters),_this.targetItemId,_this.fieldId,_this.code);
}

@override
String toString() {
  final _this = this as InventorySubmissionFieldError;
  return 'InventorySubmissionFieldError(parameters: ${_this.parameters}, targetItemId: ${_this.targetItemId}, fieldId: ${_this.fieldId}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $InventorySubmissionFieldErrorCopyWith<$Res>  {
  factory $InventorySubmissionFieldErrorCopyWith(InventorySubmissionFieldError value, $Res Function(InventorySubmissionFieldError) _then) = _$InventorySubmissionFieldErrorCopyWithImpl;
@useResult
$Res call({
 String? targetItemId, String fieldId, String code, Map<String, String> parameters
});




}
/// @nodoc
class _$InventorySubmissionFieldErrorCopyWithImpl<$Res>
    implements $InventorySubmissionFieldErrorCopyWith<$Res> {
  _$InventorySubmissionFieldErrorCopyWithImpl(this._self, this._then);

  final InventorySubmissionFieldError _self;
  final $Res Function(InventorySubmissionFieldError) _then;

/// Create a copy of InventorySubmissionFieldError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetItemId = freezed,Object? fieldId = null,Object? code = null,Object? parameters = null,}) {
  return _then(InventorySubmissionFieldError(
targetItemId: freezed == targetItemId ? _self.targetItemId : targetItemId // ignore: cast_nullable_to_non_nullable
as String?,fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,parameters: null == parameters ? _self.parameters : parameters // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [InventorySubmissionFieldError].
extension InventorySubmissionFieldErrorPatterns on InventorySubmissionFieldError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventorySubmissionFieldError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventorySubmissionFieldError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventorySubmissionFieldError value)  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionFieldError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventorySubmissionFieldError value)?  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionFieldError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? targetItemId,  String fieldId,  String code,  Map<String, String> parameters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventorySubmissionFieldError() when $default != null:
return $default(_that.targetItemId,_that.fieldId,_that.code,_that.parameters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? targetItemId,  String fieldId,  String code,  Map<String, String> parameters)  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionFieldError():
return $default(_that.targetItemId,_that.fieldId,_that.code,_that.parameters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? targetItemId,  String fieldId,  String code,  Map<String, String> parameters)?  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionFieldError() when $default != null:
return $default(_that.targetItemId,_that.fieldId,_that.code,_that.parameters);case _:
  return null;

}
}

}

/// @nodoc


class _InventorySubmissionFieldError extends InventorySubmissionFieldError {
   _InventorySubmissionFieldError({this.targetItemId, required this.fieldId, required this.code,  Map<String, String> parameters = const {}}): super._(parameters: parameters);
  

@override final  String? targetItemId;
@override final  String fieldId;
@override final  String code;

/// Create a copy of InventorySubmissionFieldError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventorySubmissionFieldErrorCopyWith<_InventorySubmissionFieldError> get copyWith => __$InventorySubmissionFieldErrorCopyWithImpl<_InventorySubmissionFieldError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventorySubmissionFieldError&&(identical(other.targetItemId, targetItemId) || other.targetItemId == targetItemId)&&(identical(other.fieldId, fieldId) || other.fieldId == fieldId)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.parameters, parameters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,targetItemId,fieldId,code,const DeepCollectionEquality().hash(parameters));
}

@override
String toString() {
    return 'InventorySubmissionFieldError(targetItemId: $targetItemId, fieldId: $fieldId, code: $code, parameters: $parameters)';
}


}

/// @nodoc
abstract mixin class _$InventorySubmissionFieldErrorCopyWith<$Res> implements $InventorySubmissionFieldErrorCopyWith<$Res> {
  factory _$InventorySubmissionFieldErrorCopyWith(_InventorySubmissionFieldError value, $Res Function(_InventorySubmissionFieldError) _then) = __$InventorySubmissionFieldErrorCopyWithImpl;
@override @useResult
$Res call({
 String? targetItemId, String fieldId, String code, Map<String, String> parameters
});




}
/// @nodoc
class __$InventorySubmissionFieldErrorCopyWithImpl<$Res>
    implements _$InventorySubmissionFieldErrorCopyWith<$Res> {
  __$InventorySubmissionFieldErrorCopyWithImpl(this._self, this._then);

  final _InventorySubmissionFieldError _self;
  final $Res Function(_InventorySubmissionFieldError) _then;

/// Create a copy of InventorySubmissionFieldError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetItemId = freezed,Object? fieldId = null,Object? code = null,Object? parameters = null,}) {
  return _then(_InventorySubmissionFieldError(
targetItemId: freezed == targetItemId ? _self.targetItemId : targetItemId // ignore: cast_nullable_to_non_nullable
as String?,fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,parameters: null == parameters ? _self.parameters : parameters // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
