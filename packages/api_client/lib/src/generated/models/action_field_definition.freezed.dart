// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_field_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionFieldDefinition {

 TechnicalId get fieldId; LocalizedText get label; ActionFieldDefinitionValueType get valueType;/// The name has been replaced because it contains a keyword. Original name: `required`.
@JsonKey(name: 'required') bool get requiredValue; int? get maxLength; num? get minimum; num? get maximum;
/// Create a copy of ActionFieldDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionFieldDefinitionCopyWith<ActionFieldDefinition> get copyWith => _$ActionFieldDefinitionCopyWithImpl<ActionFieldDefinition>(this as ActionFieldDefinition, _$identity);

  /// Serializes this ActionFieldDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActionFieldDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionFieldDefinition&&(identical(other.fieldId, _this.fieldId) || other.fieldId == _this.fieldId)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.valueType, _this.valueType) || other.valueType == _this.valueType)&&(identical(other.requiredValue, _this.requiredValue) || other.requiredValue == _this.requiredValue)&&(identical(other.maxLength, _this.maxLength) || other.maxLength == _this.maxLength)&&(identical(other.minimum, _this.minimum) || other.minimum == _this.minimum)&&(identical(other.maximum, _this.maximum) || other.maximum == _this.maximum));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActionFieldDefinition;
  return Object.hash(runtimeType,_this.fieldId,_this.label,_this.valueType,_this.requiredValue,_this.maxLength,_this.minimum,_this.maximum);
}

@override
String toString() {
  final _this = this as ActionFieldDefinition;
  return 'ActionFieldDefinition(fieldId: ${_this.fieldId}, label: ${_this.label}, valueType: ${_this.valueType}, requiredValue: ${_this.requiredValue}, maxLength: ${_this.maxLength}, minimum: ${_this.minimum}, maximum: ${_this.maximum})';
}


}

/// @nodoc
abstract mixin class $ActionFieldDefinitionCopyWith<$Res>  {
  factory $ActionFieldDefinitionCopyWith(ActionFieldDefinition value, $Res Function(ActionFieldDefinition) _then) = _$ActionFieldDefinitionCopyWithImpl;
@useResult
$Res call({
 TechnicalId fieldId, LocalizedText label, ActionFieldDefinitionValueType valueType,@JsonKey(name: 'required') bool requiredValue, int? maxLength, num? minimum, num? maximum
});


$LocalizedTextCopyWith<$Res> get label;

}
/// @nodoc
class _$ActionFieldDefinitionCopyWithImpl<$Res>
    implements $ActionFieldDefinitionCopyWith<$Res> {
  _$ActionFieldDefinitionCopyWithImpl(this._self, this._then);

  final ActionFieldDefinition _self;
  final $Res Function(ActionFieldDefinition) _then;

/// Create a copy of ActionFieldDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fieldId = null,Object? label = null,Object? valueType = null,Object? requiredValue = null,Object? maxLength = freezed,Object? minimum = freezed,Object? maximum = freezed,}) {
  return _then(ActionFieldDefinition(
fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as TechnicalId,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,valueType: null == valueType ? _self.valueType : valueType // ignore: cast_nullable_to_non_nullable
as ActionFieldDefinitionValueType,requiredValue: null == requiredValue ? _self.requiredValue : requiredValue // ignore: cast_nullable_to_non_nullable
as bool,maxLength: freezed == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as int?,minimum: freezed == minimum ? _self.minimum : minimum // ignore: cast_nullable_to_non_nullable
as num?,maximum: freezed == maximum ? _self.maximum : maximum // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}
/// Create a copy of ActionFieldDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get label {
  
  return $LocalizedTextCopyWith<$Res>(_self.label, (value) {
    return _then(_self.copyWith(label: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActionFieldDefinition].
extension ActionFieldDefinitionPatterns on ActionFieldDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionFieldDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionFieldDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionFieldDefinition value)  $default,){
final _that = this;
switch (_that) {
case _ActionFieldDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionFieldDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _ActionFieldDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TechnicalId fieldId,  LocalizedText label,  ActionFieldDefinitionValueType valueType, @JsonKey(name: 'required')  bool requiredValue,  int? maxLength,  num? minimum,  num? maximum)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionFieldDefinition() when $default != null:
return $default(_that.fieldId,_that.label,_that.valueType,_that.requiredValue,_that.maxLength,_that.minimum,_that.maximum);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TechnicalId fieldId,  LocalizedText label,  ActionFieldDefinitionValueType valueType, @JsonKey(name: 'required')  bool requiredValue,  int? maxLength,  num? minimum,  num? maximum)  $default,) {final _that = this;
switch (_that) {
case _ActionFieldDefinition():
return $default(_that.fieldId,_that.label,_that.valueType,_that.requiredValue,_that.maxLength,_that.minimum,_that.maximum);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TechnicalId fieldId,  LocalizedText label,  ActionFieldDefinitionValueType valueType, @JsonKey(name: 'required')  bool requiredValue,  int? maxLength,  num? minimum,  num? maximum)?  $default,) {final _that = this;
switch (_that) {
case _ActionFieldDefinition() when $default != null:
return $default(_that.fieldId,_that.label,_that.valueType,_that.requiredValue,_that.maxLength,_that.minimum,_that.maximum);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionFieldDefinition implements ActionFieldDefinition {
  const _ActionFieldDefinition({required this.fieldId, required this.label, required this.valueType, @JsonKey(name: 'required') required this.requiredValue, this.maxLength, this.minimum, this.maximum});
  factory _ActionFieldDefinition.fromJson(Map<String, dynamic> json) => _$ActionFieldDefinitionFromJson(json);

@override final  TechnicalId fieldId;
@override final  LocalizedText label;
@override final  ActionFieldDefinitionValueType valueType;
/// The name has been replaced because it contains a keyword. Original name: `required`.
@override@JsonKey(name: 'required') final  bool requiredValue;
@override final  int? maxLength;
@override final  num? minimum;
@override final  num? maximum;

/// Create a copy of ActionFieldDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionFieldDefinitionCopyWith<_ActionFieldDefinition> get copyWith => __$ActionFieldDefinitionCopyWithImpl<_ActionFieldDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionFieldDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionFieldDefinition&&(identical(other.fieldId, fieldId) || other.fieldId == fieldId)&&(identical(other.label, label) || other.label == label)&&(identical(other.valueType, valueType) || other.valueType == valueType)&&(identical(other.requiredValue, requiredValue) || other.requiredValue == requiredValue)&&(identical(other.maxLength, maxLength) || other.maxLength == maxLength)&&(identical(other.minimum, minimum) || other.minimum == minimum)&&(identical(other.maximum, maximum) || other.maximum == maximum));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fieldId,label,valueType,requiredValue,maxLength,minimum,maximum);
}

@override
String toString() {
    return 'ActionFieldDefinition(fieldId: $fieldId, label: $label, valueType: $valueType, requiredValue: $requiredValue, maxLength: $maxLength, minimum: $minimum, maximum: $maximum)';
}


}

/// @nodoc
abstract mixin class _$ActionFieldDefinitionCopyWith<$Res> implements $ActionFieldDefinitionCopyWith<$Res> {
  factory _$ActionFieldDefinitionCopyWith(_ActionFieldDefinition value, $Res Function(_ActionFieldDefinition) _then) = __$ActionFieldDefinitionCopyWithImpl;
@override @useResult
$Res call({
 TechnicalId fieldId, LocalizedText label, ActionFieldDefinitionValueType valueType,@JsonKey(name: 'required') bool requiredValue, int? maxLength, num? minimum, num? maximum
});


@override $LocalizedTextCopyWith<$Res> get label;

}
/// @nodoc
class __$ActionFieldDefinitionCopyWithImpl<$Res>
    implements _$ActionFieldDefinitionCopyWith<$Res> {
  __$ActionFieldDefinitionCopyWithImpl(this._self, this._then);

  final _ActionFieldDefinition _self;
  final $Res Function(_ActionFieldDefinition) _then;

/// Create a copy of ActionFieldDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldId = null,Object? label = null,Object? valueType = null,Object? requiredValue = null,Object? maxLength = freezed,Object? minimum = freezed,Object? maximum = freezed,}) {
  return _then(_ActionFieldDefinition(
fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as TechnicalId,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,valueType: null == valueType ? _self.valueType : valueType // ignore: cast_nullable_to_non_nullable
as ActionFieldDefinitionValueType,requiredValue: null == requiredValue ? _self.requiredValue : requiredValue // ignore: cast_nullable_to_non_nullable
as bool,maxLength: freezed == maxLength ? _self.maxLength : maxLength // ignore: cast_nullable_to_non_nullable
as int?,minimum: freezed == minimum ? _self.minimum : minimum // ignore: cast_nullable_to_non_nullable
as num?,maximum: freezed == maximum ? _self.maximum : maximum // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

/// Create a copy of ActionFieldDefinition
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
