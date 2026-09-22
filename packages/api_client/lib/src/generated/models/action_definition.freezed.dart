// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionDefinition {

 TechnicalId get actionId; LocalizedText get label; ActionDefinitionTarget get target; List<ActionFieldDefinition> get inputFields; bool get requiresConfirmation;
/// Create a copy of ActionDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionDefinitionCopyWith<ActionDefinition> get copyWith => _$ActionDefinitionCopyWithImpl<ActionDefinition>(this as ActionDefinition, _$identity);

  /// Serializes this ActionDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActionDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionDefinition&&(identical(other.actionId, _this.actionId) || other.actionId == _this.actionId)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.target, _this.target) || other.target == _this.target)&&const DeepCollectionEquality().equals(other.inputFields, _this.inputFields)&&(identical(other.requiresConfirmation, _this.requiresConfirmation) || other.requiresConfirmation == _this.requiresConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActionDefinition;
  return Object.hash(runtimeType,_this.actionId,_this.label,_this.target,const DeepCollectionEquality().hash(_this.inputFields),_this.requiresConfirmation);
}

@override
String toString() {
  final _this = this as ActionDefinition;
  return 'ActionDefinition(actionId: ${_this.actionId}, label: ${_this.label}, target: ${_this.target}, inputFields: ${_this.inputFields}, requiresConfirmation: ${_this.requiresConfirmation})';
}


}

/// @nodoc
abstract mixin class $ActionDefinitionCopyWith<$Res>  {
  factory $ActionDefinitionCopyWith(ActionDefinition value, $Res Function(ActionDefinition) _then) = _$ActionDefinitionCopyWithImpl;
@useResult
$Res call({
 TechnicalId actionId, LocalizedText label, ActionDefinitionTarget target, List<ActionFieldDefinition> inputFields, bool requiresConfirmation
});


$LocalizedTextCopyWith<$Res> get label;

}
/// @nodoc
class _$ActionDefinitionCopyWithImpl<$Res>
    implements $ActionDefinitionCopyWith<$Res> {
  _$ActionDefinitionCopyWithImpl(this._self, this._then);

  final ActionDefinition _self;
  final $Res Function(ActionDefinition) _then;

/// Create a copy of ActionDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? actionId = null,Object? label = null,Object? target = null,Object? inputFields = null,Object? requiresConfirmation = null,}) {
  return _then(ActionDefinition(
actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as TechnicalId,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as ActionDefinitionTarget,inputFields: null == inputFields ? _self.inputFields : inputFields // ignore: cast_nullable_to_non_nullable
as List<ActionFieldDefinition>,requiresConfirmation: null == requiresConfirmation ? _self.requiresConfirmation : requiresConfirmation // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ActionDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get label {
  
  return $LocalizedTextCopyWith<$Res>(_self.label, (value) {
    return _then(_self.copyWith(label: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActionDefinition].
extension ActionDefinitionPatterns on ActionDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionDefinition value)  $default,){
final _that = this;
switch (_that) {
case _ActionDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _ActionDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TechnicalId actionId,  LocalizedText label,  ActionDefinitionTarget target,  List<ActionFieldDefinition> inputFields,  bool requiresConfirmation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionDefinition() when $default != null:
return $default(_that.actionId,_that.label,_that.target,_that.inputFields,_that.requiresConfirmation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TechnicalId actionId,  LocalizedText label,  ActionDefinitionTarget target,  List<ActionFieldDefinition> inputFields,  bool requiresConfirmation)  $default,) {final _that = this;
switch (_that) {
case _ActionDefinition():
return $default(_that.actionId,_that.label,_that.target,_that.inputFields,_that.requiresConfirmation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TechnicalId actionId,  LocalizedText label,  ActionDefinitionTarget target,  List<ActionFieldDefinition> inputFields,  bool requiresConfirmation)?  $default,) {final _that = this;
switch (_that) {
case _ActionDefinition() when $default != null:
return $default(_that.actionId,_that.label,_that.target,_that.inputFields,_that.requiresConfirmation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionDefinition implements ActionDefinition {
  const _ActionDefinition({required this.actionId, required this.label, required this.target, required  List<ActionFieldDefinition> inputFields, this.requiresConfirmation = false}): _inputFields = inputFields;
  factory _ActionDefinition.fromJson(Map<String, dynamic> json) => _$ActionDefinitionFromJson(json);

@override final  TechnicalId actionId;
@override final  LocalizedText label;
@override final  ActionDefinitionTarget target;
 final  List<ActionFieldDefinition> _inputFields;
@override List<ActionFieldDefinition> get inputFields {
  if (_inputFields is EqualUnmodifiableListView) return _inputFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inputFields);
}

@override@JsonKey() final  bool requiresConfirmation;

/// Create a copy of ActionDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionDefinitionCopyWith<_ActionDefinition> get copyWith => __$ActionDefinitionCopyWithImpl<_ActionDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionDefinition&&(identical(other.actionId, actionId) || other.actionId == actionId)&&(identical(other.label, label) || other.label == label)&&(identical(other.target, target) || other.target == target)&&const DeepCollectionEquality().equals(other.inputFields, _inputFields)&&(identical(other.requiresConfirmation, requiresConfirmation) || other.requiresConfirmation == requiresConfirmation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,actionId,label,target,const DeepCollectionEquality().hash(_inputFields),requiresConfirmation);
}

@override
String toString() {
    return 'ActionDefinition(actionId: $actionId, label: $label, target: $target, inputFields: $inputFields, requiresConfirmation: $requiresConfirmation)';
}


}

/// @nodoc
abstract mixin class _$ActionDefinitionCopyWith<$Res> implements $ActionDefinitionCopyWith<$Res> {
  factory _$ActionDefinitionCopyWith(_ActionDefinition value, $Res Function(_ActionDefinition) _then) = __$ActionDefinitionCopyWithImpl;
@override @useResult
$Res call({
 TechnicalId actionId, LocalizedText label, ActionDefinitionTarget target, List<ActionFieldDefinition> inputFields, bool requiresConfirmation
});


@override $LocalizedTextCopyWith<$Res> get label;

}
/// @nodoc
class __$ActionDefinitionCopyWithImpl<$Res>
    implements _$ActionDefinitionCopyWith<$Res> {
  __$ActionDefinitionCopyWithImpl(this._self, this._then);

  final _ActionDefinition _self;
  final $Res Function(_ActionDefinition) _then;

/// Create a copy of ActionDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actionId = null,Object? label = null,Object? target = null,Object? inputFields = null,Object? requiresConfirmation = null,}) {
  return _then(_ActionDefinition(
actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as TechnicalId,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as ActionDefinitionTarget,inputFields: null == inputFields ? _self._inputFields : inputFields // ignore: cast_nullable_to_non_nullable
as List<ActionFieldDefinition>,requiresConfirmation: null == requiresConfirmation ? _self.requiresConfirmation : requiresConfirmation // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ActionDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get label {
  
  return $LocalizedTextCopyWith<$Res>(_self.label, (value) {
    return _then(_self.copyWith(label: value));
  });
}
}

// dart format on
