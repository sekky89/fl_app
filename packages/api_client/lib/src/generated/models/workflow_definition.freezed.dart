// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workflow_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkflowDefinition {

 TechnicalId get workflowId; int get menuOrder; LocalizedText get menuLabel;/// Stable icon identifier registered in the application
 String get iconKey; TechnicalId get rootRouteId; ListStepDefinition get step1; ListStepDefinition get step2; List<ActionDefinition> get actions;
/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowDefinitionCopyWith<WorkflowDefinition> get copyWith => _$WorkflowDefinitionCopyWithImpl<WorkflowDefinition>(this as WorkflowDefinition, _$identity);

  /// Serializes this WorkflowDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkflowDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowDefinition&&(identical(other.workflowId, _this.workflowId) || other.workflowId == _this.workflowId)&&(identical(other.menuOrder, _this.menuOrder) || other.menuOrder == _this.menuOrder)&&(identical(other.menuLabel, _this.menuLabel) || other.menuLabel == _this.menuLabel)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey)&&(identical(other.rootRouteId, _this.rootRouteId) || other.rootRouteId == _this.rootRouteId)&&(identical(other.step1, _this.step1) || other.step1 == _this.step1)&&(identical(other.step2, _this.step2) || other.step2 == _this.step2)&&const DeepCollectionEquality().equals(other.actions, _this.actions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkflowDefinition;
  return Object.hash(runtimeType,_this.workflowId,_this.menuOrder,_this.menuLabel,_this.iconKey,_this.rootRouteId,_this.step1,_this.step2,const DeepCollectionEquality().hash(_this.actions));
}

@override
String toString() {
  final _this = this as WorkflowDefinition;
  return 'WorkflowDefinition(workflowId: ${_this.workflowId}, menuOrder: ${_this.menuOrder}, menuLabel: ${_this.menuLabel}, iconKey: ${_this.iconKey}, rootRouteId: ${_this.rootRouteId}, step1: ${_this.step1}, step2: ${_this.step2}, actions: ${_this.actions})';
}


}

/// @nodoc
abstract mixin class $WorkflowDefinitionCopyWith<$Res>  {
  factory $WorkflowDefinitionCopyWith(WorkflowDefinition value, $Res Function(WorkflowDefinition) _then) = _$WorkflowDefinitionCopyWithImpl;
@useResult
$Res call({
 TechnicalId workflowId, int menuOrder, LocalizedText menuLabel, String iconKey, TechnicalId rootRouteId, ListStepDefinition step1, ListStepDefinition step2, List<ActionDefinition> actions
});


$LocalizedTextCopyWith<$Res> get menuLabel;$ListStepDefinitionCopyWith<$Res> get step1;$ListStepDefinitionCopyWith<$Res> get step2;

}
/// @nodoc
class _$WorkflowDefinitionCopyWithImpl<$Res>
    implements $WorkflowDefinitionCopyWith<$Res> {
  _$WorkflowDefinitionCopyWithImpl(this._self, this._then);

  final WorkflowDefinition _self;
  final $Res Function(WorkflowDefinition) _then;

/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workflowId = null,Object? menuOrder = null,Object? menuLabel = null,Object? iconKey = null,Object? rootRouteId = null,Object? step1 = null,Object? step2 = null,Object? actions = null,}) {
  return _then(WorkflowDefinition(
workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as TechnicalId,menuOrder: null == menuOrder ? _self.menuOrder : menuOrder // ignore: cast_nullable_to_non_nullable
as int,menuLabel: null == menuLabel ? _self.menuLabel : menuLabel // ignore: cast_nullable_to_non_nullable
as LocalizedText,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,rootRouteId: null == rootRouteId ? _self.rootRouteId : rootRouteId // ignore: cast_nullable_to_non_nullable
as TechnicalId,step1: null == step1 ? _self.step1 : step1 // ignore: cast_nullable_to_non_nullable
as ListStepDefinition,step2: null == step2 ? _self.step2 : step2 // ignore: cast_nullable_to_non_nullable
as ListStepDefinition,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as List<ActionDefinition>,
  ));
}
/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get menuLabel {
  
  return $LocalizedTextCopyWith<$Res>(_self.menuLabel, (value) {
    return _then(_self.copyWith(menuLabel: value));
  });
}/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<$Res> get step1 {
  
  return $ListStepDefinitionCopyWith<$Res>(_self.step1, (value) {
    return _then(_self.copyWith(step1: value));
  });
}/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<$Res> get step2 {
  
  return $ListStepDefinitionCopyWith<$Res>(_self.step2, (value) {
    return _then(_self.copyWith(step2: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkflowDefinition].
extension WorkflowDefinitionPatterns on WorkflowDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkflowDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkflowDefinition value)  $default,){
final _that = this;
switch (_that) {
case _WorkflowDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkflowDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TechnicalId workflowId,  int menuOrder,  LocalizedText menuLabel,  String iconKey,  TechnicalId rootRouteId,  ListStepDefinition step1,  ListStepDefinition step2,  List<ActionDefinition> actions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
return $default(_that.workflowId,_that.menuOrder,_that.menuLabel,_that.iconKey,_that.rootRouteId,_that.step1,_that.step2,_that.actions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TechnicalId workflowId,  int menuOrder,  LocalizedText menuLabel,  String iconKey,  TechnicalId rootRouteId,  ListStepDefinition step1,  ListStepDefinition step2,  List<ActionDefinition> actions)  $default,) {final _that = this;
switch (_that) {
case _WorkflowDefinition():
return $default(_that.workflowId,_that.menuOrder,_that.menuLabel,_that.iconKey,_that.rootRouteId,_that.step1,_that.step2,_that.actions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TechnicalId workflowId,  int menuOrder,  LocalizedText menuLabel,  String iconKey,  TechnicalId rootRouteId,  ListStepDefinition step1,  ListStepDefinition step2,  List<ActionDefinition> actions)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
return $default(_that.workflowId,_that.menuOrder,_that.menuLabel,_that.iconKey,_that.rootRouteId,_that.step1,_that.step2,_that.actions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkflowDefinition implements WorkflowDefinition {
  const _WorkflowDefinition({required this.workflowId, required this.menuOrder, required this.menuLabel, required this.iconKey, required this.rootRouteId, required this.step1, required this.step2, required  List<ActionDefinition> actions}): _actions = actions;
  factory _WorkflowDefinition.fromJson(Map<String, dynamic> json) => _$WorkflowDefinitionFromJson(json);

@override final  TechnicalId workflowId;
@override final  int menuOrder;
@override final  LocalizedText menuLabel;
/// Stable icon identifier registered in the application
@override final  String iconKey;
@override final  TechnicalId rootRouteId;
@override final  ListStepDefinition step1;
@override final  ListStepDefinition step2;
 final  List<ActionDefinition> _actions;
@override List<ActionDefinition> get actions {
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actions);
}


/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowDefinitionCopyWith<_WorkflowDefinition> get copyWith => __$WorkflowDefinitionCopyWithImpl<_WorkflowDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkflowDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowDefinition&&(identical(other.workflowId, workflowId) || other.workflowId == workflowId)&&(identical(other.menuOrder, menuOrder) || other.menuOrder == menuOrder)&&(identical(other.menuLabel, menuLabel) || other.menuLabel == menuLabel)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.rootRouteId, rootRouteId) || other.rootRouteId == rootRouteId)&&(identical(other.step1, step1) || other.step1 == step1)&&(identical(other.step2, step2) || other.step2 == step2)&&const DeepCollectionEquality().equals(other.actions, _actions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,workflowId,menuOrder,menuLabel,iconKey,rootRouteId,step1,step2,const DeepCollectionEquality().hash(_actions));
}

@override
String toString() {
    return 'WorkflowDefinition(workflowId: $workflowId, menuOrder: $menuOrder, menuLabel: $menuLabel, iconKey: $iconKey, rootRouteId: $rootRouteId, step1: $step1, step2: $step2, actions: $actions)';
}


}

/// @nodoc
abstract mixin class _$WorkflowDefinitionCopyWith<$Res> implements $WorkflowDefinitionCopyWith<$Res> {
  factory _$WorkflowDefinitionCopyWith(_WorkflowDefinition value, $Res Function(_WorkflowDefinition) _then) = __$WorkflowDefinitionCopyWithImpl;
@override @useResult
$Res call({
 TechnicalId workflowId, int menuOrder, LocalizedText menuLabel, String iconKey, TechnicalId rootRouteId, ListStepDefinition step1, ListStepDefinition step2, List<ActionDefinition> actions
});


@override $LocalizedTextCopyWith<$Res> get menuLabel;@override $ListStepDefinitionCopyWith<$Res> get step1;@override $ListStepDefinitionCopyWith<$Res> get step2;

}
/// @nodoc
class __$WorkflowDefinitionCopyWithImpl<$Res>
    implements _$WorkflowDefinitionCopyWith<$Res> {
  __$WorkflowDefinitionCopyWithImpl(this._self, this._then);

  final _WorkflowDefinition _self;
  final $Res Function(_WorkflowDefinition) _then;

/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workflowId = null,Object? menuOrder = null,Object? menuLabel = null,Object? iconKey = null,Object? rootRouteId = null,Object? step1 = null,Object? step2 = null,Object? actions = null,}) {
  return _then(_WorkflowDefinition(
workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as TechnicalId,menuOrder: null == menuOrder ? _self.menuOrder : menuOrder // ignore: cast_nullable_to_non_nullable
as int,menuLabel: null == menuLabel ? _self.menuLabel : menuLabel // ignore: cast_nullable_to_non_nullable
as LocalizedText,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,rootRouteId: null == rootRouteId ? _self.rootRouteId : rootRouteId // ignore: cast_nullable_to_non_nullable
as TechnicalId,step1: null == step1 ? _self.step1 : step1 // ignore: cast_nullable_to_non_nullable
as ListStepDefinition,step2: null == step2 ? _self.step2 : step2 // ignore: cast_nullable_to_non_nullable
as ListStepDefinition,actions: null == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<ActionDefinition>,
  ));
}

/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get menuLabel {
  
  return $LocalizedTextCopyWith<$Res>(_self.menuLabel, (value) {
    return _then(_self.copyWith(menuLabel: value));
  });
}/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<$Res> get step1 {
  
  return $ListStepDefinitionCopyWith<$Res>(_self.step1, (value) {
    return _then(_self.copyWith(step1: value));
  });
}/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<$Res> get step2 {
  
  return $ListStepDefinitionCopyWith<$Res>(_self.step2, (value) {
    return _then(_self.copyWith(step2: value));
  });
}
}

// dart format on
