// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workflow_step_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkflowStepDefinition {

 TechnicalId get stepId; TechnicalId get screenId; TechnicalId get routeId; LocalizedText get title;
/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowStepDefinitionCopyWith<WorkflowStepDefinition> get copyWith => _$WorkflowStepDefinitionCopyWithImpl<WorkflowStepDefinition>(this as WorkflowStepDefinition, _$identity);

  /// Serializes this WorkflowStepDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkflowStepDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowStepDefinition&&(identical(other.stepId, _this.stepId) || other.stepId == _this.stepId)&&(identical(other.screenId, _this.screenId) || other.screenId == _this.screenId)&&(identical(other.routeId, _this.routeId) || other.routeId == _this.routeId)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkflowStepDefinition;
  return Object.hash(runtimeType,_this.stepId,_this.screenId,_this.routeId,_this.title);
}

@override
String toString() {
  final _this = this as WorkflowStepDefinition;
  return 'WorkflowStepDefinition(stepId: ${_this.stepId}, screenId: ${_this.screenId}, routeId: ${_this.routeId}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $WorkflowStepDefinitionCopyWith<$Res>  {
  factory $WorkflowStepDefinitionCopyWith(WorkflowStepDefinition value, $Res Function(WorkflowStepDefinition) _then) = _$WorkflowStepDefinitionCopyWithImpl;
@useResult
$Res call({
 TechnicalId stepId, TechnicalId screenId, TechnicalId routeId, LocalizedText title
});


$LocalizedTextCopyWith<$Res> get title;

}
/// @nodoc
class _$WorkflowStepDefinitionCopyWithImpl<$Res>
    implements $WorkflowStepDefinitionCopyWith<$Res> {
  _$WorkflowStepDefinitionCopyWithImpl(this._self, this._then);

  final WorkflowStepDefinition _self;
  final $Res Function(WorkflowStepDefinition) _then;

/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepId = null,Object? screenId = null,Object? routeId = null,Object? title = null,}) {
  return _then(WorkflowStepDefinition(
stepId: null == stepId ? _self.stepId : stepId // ignore: cast_nullable_to_non_nullable
as TechnicalId,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as TechnicalId,routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as TechnicalId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,
  ));
}
/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkflowStepDefinition].
extension WorkflowStepDefinitionPatterns on WorkflowStepDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkflowStepDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkflowStepDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkflowStepDefinition value)  $default,){
final _that = this;
switch (_that) {
case _WorkflowStepDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkflowStepDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _WorkflowStepDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TechnicalId stepId,  TechnicalId screenId,  TechnicalId routeId,  LocalizedText title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowStepDefinition() when $default != null:
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TechnicalId stepId,  TechnicalId screenId,  TechnicalId routeId,  LocalizedText title)  $default,) {final _that = this;
switch (_that) {
case _WorkflowStepDefinition():
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TechnicalId stepId,  TechnicalId screenId,  TechnicalId routeId,  LocalizedText title)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowStepDefinition() when $default != null:
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkflowStepDefinition implements WorkflowStepDefinition {
  const _WorkflowStepDefinition({required this.stepId, required this.screenId, required this.routeId, required this.title});
  factory _WorkflowStepDefinition.fromJson(Map<String, dynamic> json) => _$WorkflowStepDefinitionFromJson(json);

@override final  TechnicalId stepId;
@override final  TechnicalId screenId;
@override final  TechnicalId routeId;
@override final  LocalizedText title;

/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowStepDefinitionCopyWith<_WorkflowStepDefinition> get copyWith => __$WorkflowStepDefinitionCopyWithImpl<_WorkflowStepDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkflowStepDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowStepDefinition&&(identical(other.stepId, stepId) || other.stepId == stepId)&&(identical(other.screenId, screenId) || other.screenId == screenId)&&(identical(other.routeId, routeId) || other.routeId == routeId)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stepId,screenId,routeId,title);
}

@override
String toString() {
    return 'WorkflowStepDefinition(stepId: $stepId, screenId: $screenId, routeId: $routeId, title: $title)';
}


}

/// @nodoc
abstract mixin class _$WorkflowStepDefinitionCopyWith<$Res> implements $WorkflowStepDefinitionCopyWith<$Res> {
  factory _$WorkflowStepDefinitionCopyWith(_WorkflowStepDefinition value, $Res Function(_WorkflowStepDefinition) _then) = __$WorkflowStepDefinitionCopyWithImpl;
@override @useResult
$Res call({
 TechnicalId stepId, TechnicalId screenId, TechnicalId routeId, LocalizedText title
});


@override $LocalizedTextCopyWith<$Res> get title;

}
/// @nodoc
class __$WorkflowStepDefinitionCopyWithImpl<$Res>
    implements _$WorkflowStepDefinitionCopyWith<$Res> {
  __$WorkflowStepDefinitionCopyWithImpl(this._self, this._then);

  final _WorkflowStepDefinition _self;
  final $Res Function(_WorkflowStepDefinition) _then;

/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepId = null,Object? screenId = null,Object? routeId = null,Object? title = null,}) {
  return _then(_WorkflowStepDefinition(
stepId: null == stepId ? _self.stepId : stepId // ignore: cast_nullable_to_non_nullable
as TechnicalId,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as TechnicalId,routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as TechnicalId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,
  ));
}

/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}
}

// dart format on
