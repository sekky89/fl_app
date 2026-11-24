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


/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowStepDefinitionCopyWith<WorkflowStepDefinition> get copyWith => _$WorkflowStepDefinitionCopyWithImpl<WorkflowStepDefinition>(this as WorkflowStepDefinition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkflowStepDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowStepDefinition&&(identical(other.stepId, _this.stepId) || other.stepId == _this.stepId)&&(identical(other.screenId, _this.screenId) || other.screenId == _this.screenId)&&(identical(other.routeId, _this.routeId) || other.routeId == _this.routeId)&&(identical(other.title, _this.title) || other.title == _this.title));
}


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
@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_stepId, toJson: WorkflowStepDefinition._write_stepId) TechnicalId stepId,@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_screenId, toJson: WorkflowStepDefinition._write_screenId) TechnicalId screenId,@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_routeId, toJson: WorkflowStepDefinition._write_routeId) TechnicalId routeId,@JsonKey(required: true, disallowNullValue: true) LocalizedText title
});


$TechnicalIdCopyWith<$Res> get stepId;$TechnicalIdCopyWith<$Res> get screenId;$TechnicalIdCopyWith<$Res> get routeId;$LocalizedTextCopyWith<$Res> get title;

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
$TechnicalIdCopyWith<$Res> get stepId {
  
  return $TechnicalIdCopyWith<$Res>(_self.stepId, (value) {
    return _then(_self.copyWith(stepId: value));
  });
}/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get screenId {
  
  return $TechnicalIdCopyWith<$Res>(_self.screenId, (value) {
    return _then(_self.copyWith(screenId: value));
  });
}/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get routeId {
  
  return $TechnicalIdCopyWith<$Res>(_self.routeId, (value) {
    return _then(_self.copyWith(routeId: value));
  });
}/// Create a copy of WorkflowStepDefinition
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_stepId, toJson: WorkflowStepDefinition._write_stepId)  TechnicalId stepId, @JsonKey(required: true, fromJson: WorkflowStepDefinition._read_screenId, toJson: WorkflowStepDefinition._write_screenId)  TechnicalId screenId, @JsonKey(required: true, fromJson: WorkflowStepDefinition._read_routeId, toJson: WorkflowStepDefinition._write_routeId)  TechnicalId routeId, @JsonKey(required: true, disallowNullValue: true)  LocalizedText title)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_stepId, toJson: WorkflowStepDefinition._write_stepId)  TechnicalId stepId, @JsonKey(required: true, fromJson: WorkflowStepDefinition._read_screenId, toJson: WorkflowStepDefinition._write_screenId)  TechnicalId screenId, @JsonKey(required: true, fromJson: WorkflowStepDefinition._read_routeId, toJson: WorkflowStepDefinition._write_routeId)  TechnicalId routeId, @JsonKey(required: true, disallowNullValue: true)  LocalizedText title)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_stepId, toJson: WorkflowStepDefinition._write_stepId)  TechnicalId stepId, @JsonKey(required: true, fromJson: WorkflowStepDefinition._read_screenId, toJson: WorkflowStepDefinition._write_screenId)  TechnicalId screenId, @JsonKey(required: true, fromJson: WorkflowStepDefinition._read_routeId, toJson: WorkflowStepDefinition._write_routeId)  TechnicalId routeId, @JsonKey(required: true, disallowNullValue: true)  LocalizedText title)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowStepDefinition() when $default != null:
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title);case _:
  return null;

}
}

}

/// @nodoc


class _WorkflowStepDefinition extends WorkflowStepDefinition {
  const _WorkflowStepDefinition({@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_stepId, toJson: WorkflowStepDefinition._write_stepId) required this.stepId, @JsonKey(required: true, fromJson: WorkflowStepDefinition._read_screenId, toJson: WorkflowStepDefinition._write_screenId) required this.screenId, @JsonKey(required: true, fromJson: WorkflowStepDefinition._read_routeId, toJson: WorkflowStepDefinition._write_routeId) required this.routeId, @JsonKey(required: true, disallowNullValue: true) required this.title}): super(stepId: stepId, screenId: screenId, routeId: routeId, title: title);
  

@override@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_stepId, toJson: WorkflowStepDefinition._write_stepId) final  TechnicalId stepId;
@override@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_screenId, toJson: WorkflowStepDefinition._write_screenId) final  TechnicalId screenId;
@override@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_routeId, toJson: WorkflowStepDefinition._write_routeId) final  TechnicalId routeId;
@override@JsonKey(required: true, disallowNullValue: true) final  LocalizedText title;

/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowStepDefinitionCopyWith<_WorkflowStepDefinition> get copyWith => __$WorkflowStepDefinitionCopyWithImpl<_WorkflowStepDefinition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowStepDefinition&&(identical(other.stepId, stepId) || other.stepId == stepId)&&(identical(other.screenId, screenId) || other.screenId == screenId)&&(identical(other.routeId, routeId) || other.routeId == routeId)&&(identical(other.title, title) || other.title == title));
}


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
@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_stepId, toJson: WorkflowStepDefinition._write_stepId) TechnicalId stepId,@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_screenId, toJson: WorkflowStepDefinition._write_screenId) TechnicalId screenId,@JsonKey(required: true, fromJson: WorkflowStepDefinition._read_routeId, toJson: WorkflowStepDefinition._write_routeId) TechnicalId routeId,@JsonKey(required: true, disallowNullValue: true) LocalizedText title
});


@override $TechnicalIdCopyWith<$Res> get stepId;@override $TechnicalIdCopyWith<$Res> get screenId;@override $TechnicalIdCopyWith<$Res> get routeId;@override $LocalizedTextCopyWith<$Res> get title;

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
$TechnicalIdCopyWith<$Res> get stepId {
  
  return $TechnicalIdCopyWith<$Res>(_self.stepId, (value) {
    return _then(_self.copyWith(stepId: value));
  });
}/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get screenId {
  
  return $TechnicalIdCopyWith<$Res>(_self.screenId, (value) {
    return _then(_self.copyWith(screenId: value));
  });
}/// Create a copy of WorkflowStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get routeId {
  
  return $TechnicalIdCopyWith<$Res>(_self.routeId, (value) {
    return _then(_self.copyWith(routeId: value));
  });
}/// Create a copy of WorkflowStepDefinition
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
