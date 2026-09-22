// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionInput {

 TechnicalId get fieldId;/// Value validated against the ActionFieldDefinition selected during Session loading
 dynamic get value;
/// Create a copy of ActionInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionInputCopyWith<ActionInput> get copyWith => _$ActionInputCopyWithImpl<ActionInput>(this as ActionInput, _$identity);

  /// Serializes this ActionInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActionInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionInput&&(identical(other.fieldId, _this.fieldId) || other.fieldId == _this.fieldId)&&const DeepCollectionEquality().equals(other.value, _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActionInput;
  return Object.hash(runtimeType,_this.fieldId,const DeepCollectionEquality().hash(_this.value));
}

@override
String toString() {
  final _this = this as ActionInput;
  return 'ActionInput(fieldId: ${_this.fieldId}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ActionInputCopyWith<$Res>  {
  factory $ActionInputCopyWith(ActionInput value, $Res Function(ActionInput) _then) = _$ActionInputCopyWithImpl;
@useResult
$Res call({
 TechnicalId fieldId, dynamic value
});




}
/// @nodoc
class _$ActionInputCopyWithImpl<$Res>
    implements $ActionInputCopyWith<$Res> {
  _$ActionInputCopyWithImpl(this._self, this._then);

  final ActionInput _self;
  final $Res Function(ActionInput) _then;

/// Create a copy of ActionInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fieldId = null,Object? value = freezed,}) {
  return _then(ActionInput(
fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as TechnicalId,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionInput].
extension ActionInputPatterns on ActionInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionInput value)  $default,){
final _that = this;
switch (_that) {
case _ActionInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionInput value)?  $default,){
final _that = this;
switch (_that) {
case _ActionInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TechnicalId fieldId,  dynamic value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionInput() when $default != null:
return $default(_that.fieldId,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TechnicalId fieldId,  dynamic value)  $default,) {final _that = this;
switch (_that) {
case _ActionInput():
return $default(_that.fieldId,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TechnicalId fieldId,  dynamic value)?  $default,) {final _that = this;
switch (_that) {
case _ActionInput() when $default != null:
return $default(_that.fieldId,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionInput implements ActionInput {
  const _ActionInput({required this.fieldId, required this.value});
  factory _ActionInput.fromJson(Map<String, dynamic> json) => _$ActionInputFromJson(json);

@override final  TechnicalId fieldId;
/// Value validated against the ActionFieldDefinition selected during Session loading
@override final  dynamic value;

/// Create a copy of ActionInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionInputCopyWith<_ActionInput> get copyWith => __$ActionInputCopyWithImpl<_ActionInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionInput&&(identical(other.fieldId, fieldId) || other.fieldId == fieldId)&&const DeepCollectionEquality().equals(other.value, value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fieldId,const DeepCollectionEquality().hash(value));
}

@override
String toString() {
    return 'ActionInput(fieldId: $fieldId, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ActionInputCopyWith<$Res> implements $ActionInputCopyWith<$Res> {
  factory _$ActionInputCopyWith(_ActionInput value, $Res Function(_ActionInput) _then) = __$ActionInputCopyWithImpl;
@override @useResult
$Res call({
 TechnicalId fieldId, dynamic value
});




}
/// @nodoc
class __$ActionInputCopyWithImpl<$Res>
    implements _$ActionInputCopyWith<$Res> {
  __$ActionInputCopyWithImpl(this._self, this._then);

  final _ActionInput _self;
  final $Res Function(_ActionInput) _then;

/// Create a copy of ActionInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldId = null,Object? value = freezed,}) {
  return _then(_ActionInput(
fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as TechnicalId,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

// dart format on
