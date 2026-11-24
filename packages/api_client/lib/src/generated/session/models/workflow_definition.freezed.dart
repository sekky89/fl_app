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


/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowDefinitionCopyWith<WorkflowDefinition> get copyWith => _$WorkflowDefinitionCopyWithImpl<WorkflowDefinition>(this as WorkflowDefinition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkflowDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowDefinition&&(identical(other.workflowId, _this.workflowId) || other.workflowId == _this.workflowId)&&(identical(other.menuOrder, _this.menuOrder) || other.menuOrder == _this.menuOrder)&&(identical(other.menuLabel, _this.menuLabel) || other.menuLabel == _this.menuLabel)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey)&&(identical(other.rootRouteId, _this.rootRouteId) || other.rootRouteId == _this.rootRouteId)&&const DeepCollectionEquality().equals(other.steps, _this.steps));
}


@override
int get hashCode {
  final _this = this as WorkflowDefinition;
  return Object.hash(runtimeType,_this.workflowId,_this.menuOrder,_this.menuLabel,_this.iconKey,_this.rootRouteId,const DeepCollectionEquality().hash(_this.steps));
}

@override
String toString() {
  final _this = this as WorkflowDefinition;
  return 'WorkflowDefinition(workflowId: ${_this.workflowId}, menuOrder: ${_this.menuOrder}, menuLabel: ${_this.menuLabel}, iconKey: ${_this.iconKey}, rootRouteId: ${_this.rootRouteId}, steps: ${_this.steps})';
}


}

/// @nodoc
abstract mixin class $WorkflowDefinitionCopyWith<$Res>  {
  factory $WorkflowDefinitionCopyWith(WorkflowDefinition value, $Res Function(WorkflowDefinition) _then) = _$WorkflowDefinitionCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, fromJson: WorkflowDefinition._read_workflowId, toJson: WorkflowDefinition._write_workflowId) TechnicalId workflowId,@JsonKey(required: true, disallowNullValue: true, fromJson: WorkflowDefinition._read_menuOrder, toJson: WorkflowDefinition._write_menuOrder) int menuOrder,@JsonKey(required: true, disallowNullValue: true) LocalizedText menuLabel,@JsonKey(required: true, disallowNullValue: true) String iconKey,@JsonKey(required: true, fromJson: WorkflowDefinition._read_rootRouteId, toJson: WorkflowDefinition._write_rootRouteId) TechnicalId rootRouteId,@JsonKey(required: true, disallowNullValue: true) List<WorkflowStepDefinition> steps
});


$TechnicalIdCopyWith<$Res> get workflowId;$LocalizedTextCopyWith<$Res> get menuLabel;$TechnicalIdCopyWith<$Res> get rootRouteId;

}
/// @nodoc
class _$WorkflowDefinitionCopyWithImpl<$Res>
    implements $WorkflowDefinitionCopyWith<$Res> {
  _$WorkflowDefinitionCopyWithImpl(this._self, this._then);

  final WorkflowDefinition _self;
  final $Res Function(WorkflowDefinition) _then;

/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workflowId = null,Object? menuOrder = null,Object? menuLabel = null,Object? iconKey = null,Object? rootRouteId = null,Object? steps = null,}) {
  return _then(WorkflowDefinition(
workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as TechnicalId,menuOrder: null == menuOrder ? _self.menuOrder : menuOrder // ignore: cast_nullable_to_non_nullable
as int,menuLabel: null == menuLabel ? _self.menuLabel : menuLabel // ignore: cast_nullable_to_non_nullable
as LocalizedText,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,rootRouteId: null == rootRouteId ? _self.rootRouteId : rootRouteId // ignore: cast_nullable_to_non_nullable
as TechnicalId,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<WorkflowStepDefinition>,
  ));
}
/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get workflowId {
  
  return $TechnicalIdCopyWith<$Res>(_self.workflowId, (value) {
    return _then(_self.copyWith(workflowId: value));
  });
}/// Create a copy of WorkflowDefinition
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
$TechnicalIdCopyWith<$Res> get rootRouteId {
  
  return $TechnicalIdCopyWith<$Res>(_self.rootRouteId, (value) {
    return _then(_self.copyWith(rootRouteId: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, fromJson: WorkflowDefinition._read_workflowId, toJson: WorkflowDefinition._write_workflowId)  TechnicalId workflowId, @JsonKey(required: true, disallowNullValue: true, fromJson: WorkflowDefinition._read_menuOrder, toJson: WorkflowDefinition._write_menuOrder)  int menuOrder, @JsonKey(required: true, disallowNullValue: true)  LocalizedText menuLabel, @JsonKey(required: true, disallowNullValue: true)  String iconKey, @JsonKey(required: true, fromJson: WorkflowDefinition._read_rootRouteId, toJson: WorkflowDefinition._write_rootRouteId)  TechnicalId rootRouteId, @JsonKey(required: true, disallowNullValue: true)  List<WorkflowStepDefinition> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
return $default(_that.workflowId,_that.menuOrder,_that.menuLabel,_that.iconKey,_that.rootRouteId,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, fromJson: WorkflowDefinition._read_workflowId, toJson: WorkflowDefinition._write_workflowId)  TechnicalId workflowId, @JsonKey(required: true, disallowNullValue: true, fromJson: WorkflowDefinition._read_menuOrder, toJson: WorkflowDefinition._write_menuOrder)  int menuOrder, @JsonKey(required: true, disallowNullValue: true)  LocalizedText menuLabel, @JsonKey(required: true, disallowNullValue: true)  String iconKey, @JsonKey(required: true, fromJson: WorkflowDefinition._read_rootRouteId, toJson: WorkflowDefinition._write_rootRouteId)  TechnicalId rootRouteId, @JsonKey(required: true, disallowNullValue: true)  List<WorkflowStepDefinition> steps)  $default,) {final _that = this;
switch (_that) {
case _WorkflowDefinition():
return $default(_that.workflowId,_that.menuOrder,_that.menuLabel,_that.iconKey,_that.rootRouteId,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, fromJson: WorkflowDefinition._read_workflowId, toJson: WorkflowDefinition._write_workflowId)  TechnicalId workflowId, @JsonKey(required: true, disallowNullValue: true, fromJson: WorkflowDefinition._read_menuOrder, toJson: WorkflowDefinition._write_menuOrder)  int menuOrder, @JsonKey(required: true, disallowNullValue: true)  LocalizedText menuLabel, @JsonKey(required: true, disallowNullValue: true)  String iconKey, @JsonKey(required: true, fromJson: WorkflowDefinition._read_rootRouteId, toJson: WorkflowDefinition._write_rootRouteId)  TechnicalId rootRouteId, @JsonKey(required: true, disallowNullValue: true)  List<WorkflowStepDefinition> steps)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
return $default(_that.workflowId,_that.menuOrder,_that.menuLabel,_that.iconKey,_that.rootRouteId,_that.steps);case _:
  return null;

}
}

}

/// @nodoc


class _WorkflowDefinition extends WorkflowDefinition {
  const _WorkflowDefinition({@JsonKey(required: true, fromJson: WorkflowDefinition._read_workflowId, toJson: WorkflowDefinition._write_workflowId) required this.workflowId, @JsonKey(required: true, disallowNullValue: true, fromJson: WorkflowDefinition._read_menuOrder, toJson: WorkflowDefinition._write_menuOrder) required this.menuOrder, @JsonKey(required: true, disallowNullValue: true) required this.menuLabel, @JsonKey(required: true, disallowNullValue: true) required this.iconKey, @JsonKey(required: true, fromJson: WorkflowDefinition._read_rootRouteId, toJson: WorkflowDefinition._write_rootRouteId) required this.rootRouteId, @JsonKey(required: true, disallowNullValue: true) required  List<WorkflowStepDefinition> steps}): _steps = steps,super(workflowId: workflowId, menuOrder: menuOrder, menuLabel: menuLabel, iconKey: iconKey, rootRouteId: rootRouteId, steps: steps);
  

@override@JsonKey(required: true, fromJson: WorkflowDefinition._read_workflowId, toJson: WorkflowDefinition._write_workflowId) final  TechnicalId workflowId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: WorkflowDefinition._read_menuOrder, toJson: WorkflowDefinition._write_menuOrder) final  int menuOrder;
@override@JsonKey(required: true, disallowNullValue: true) final  LocalizedText menuLabel;
/// Stable icon identifier registered in the application
@override@JsonKey(required: true, disallowNullValue: true) final  String iconKey;
@override@JsonKey(required: true, fromJson: WorkflowDefinition._read_rootRouteId, toJson: WorkflowDefinition._write_rootRouteId) final  TechnicalId rootRouteId;
 final  List<WorkflowStepDefinition> _steps;
@override@JsonKey(required: true, disallowNullValue: true) List<WorkflowStepDefinition> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowDefinitionCopyWith<_WorkflowDefinition> get copyWith => __$WorkflowDefinitionCopyWithImpl<_WorkflowDefinition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowDefinition&&(identical(other.workflowId, workflowId) || other.workflowId == workflowId)&&(identical(other.menuOrder, menuOrder) || other.menuOrder == menuOrder)&&(identical(other.menuLabel, menuLabel) || other.menuLabel == menuLabel)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.rootRouteId, rootRouteId) || other.rootRouteId == rootRouteId)&&const DeepCollectionEquality().equals(other.steps, _steps));
}


@override
int get hashCode {
    return Object.hash(runtimeType,workflowId,menuOrder,menuLabel,iconKey,rootRouteId,const DeepCollectionEquality().hash(_steps));
}

@override
String toString() {
    return 'WorkflowDefinition(workflowId: $workflowId, menuOrder: $menuOrder, menuLabel: $menuLabel, iconKey: $iconKey, rootRouteId: $rootRouteId, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$WorkflowDefinitionCopyWith<$Res> implements $WorkflowDefinitionCopyWith<$Res> {
  factory _$WorkflowDefinitionCopyWith(_WorkflowDefinition value, $Res Function(_WorkflowDefinition) _then) = __$WorkflowDefinitionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, fromJson: WorkflowDefinition._read_workflowId, toJson: WorkflowDefinition._write_workflowId) TechnicalId workflowId,@JsonKey(required: true, disallowNullValue: true, fromJson: WorkflowDefinition._read_menuOrder, toJson: WorkflowDefinition._write_menuOrder) int menuOrder,@JsonKey(required: true, disallowNullValue: true) LocalizedText menuLabel,@JsonKey(required: true, disallowNullValue: true) String iconKey,@JsonKey(required: true, fromJson: WorkflowDefinition._read_rootRouteId, toJson: WorkflowDefinition._write_rootRouteId) TechnicalId rootRouteId,@JsonKey(required: true, disallowNullValue: true) List<WorkflowStepDefinition> steps
});


@override $TechnicalIdCopyWith<$Res> get workflowId;@override $LocalizedTextCopyWith<$Res> get menuLabel;@override $TechnicalIdCopyWith<$Res> get rootRouteId;

}
/// @nodoc
class __$WorkflowDefinitionCopyWithImpl<$Res>
    implements _$WorkflowDefinitionCopyWith<$Res> {
  __$WorkflowDefinitionCopyWithImpl(this._self, this._then);

  final _WorkflowDefinition _self;
  final $Res Function(_WorkflowDefinition) _then;

/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workflowId = null,Object? menuOrder = null,Object? menuLabel = null,Object? iconKey = null,Object? rootRouteId = null,Object? steps = null,}) {
  return _then(_WorkflowDefinition(
workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as TechnicalId,menuOrder: null == menuOrder ? _self.menuOrder : menuOrder // ignore: cast_nullable_to_non_nullable
as int,menuLabel: null == menuLabel ? _self.menuLabel : menuLabel // ignore: cast_nullable_to_non_nullable
as LocalizedText,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,rootRouteId: null == rootRouteId ? _self.rootRouteId : rootRouteId // ignore: cast_nullable_to_non_nullable
as TechnicalId,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<WorkflowStepDefinition>,
  ));
}

/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get workflowId {
  
  return $TechnicalIdCopyWith<$Res>(_self.workflowId, (value) {
    return _then(_self.copyWith(workflowId: value));
  });
}/// Create a copy of WorkflowDefinition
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
$TechnicalIdCopyWith<$Res> get rootRouteId {
  
  return $TechnicalIdCopyWith<$Res>(_self.rootRouteId, (value) {
    return _then(_self.copyWith(rootRouteId: value));
  });
}
}

// dart format on
