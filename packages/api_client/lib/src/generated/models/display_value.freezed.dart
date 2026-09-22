// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_value.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DisplayValue {

 TechnicalId get fieldId; LocalizedText get label; String get value;
/// Create a copy of DisplayValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplayValueCopyWith<DisplayValue> get copyWith => _$DisplayValueCopyWithImpl<DisplayValue>(this as DisplayValue, _$identity);

  /// Serializes this DisplayValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DisplayValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayValue&&(identical(other.fieldId, _this.fieldId) || other.fieldId == _this.fieldId)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DisplayValue;
  return Object.hash(runtimeType,_this.fieldId,_this.label,_this.value);
}

@override
String toString() {
  final _this = this as DisplayValue;
  return 'DisplayValue(fieldId: ${_this.fieldId}, label: ${_this.label}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $DisplayValueCopyWith<$Res>  {
  factory $DisplayValueCopyWith(DisplayValue value, $Res Function(DisplayValue) _then) = _$DisplayValueCopyWithImpl;
@useResult
$Res call({
 TechnicalId fieldId, LocalizedText label, String value
});


$LocalizedTextCopyWith<$Res> get label;

}
/// @nodoc
class _$DisplayValueCopyWithImpl<$Res>
    implements $DisplayValueCopyWith<$Res> {
  _$DisplayValueCopyWithImpl(this._self, this._then);

  final DisplayValue _self;
  final $Res Function(DisplayValue) _then;

/// Create a copy of DisplayValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fieldId = null,Object? label = null,Object? value = null,}) {
  return _then(DisplayValue(
fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as TechnicalId,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of DisplayValue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get label {
  
  return $LocalizedTextCopyWith<$Res>(_self.label, (value) {
    return _then(_self.copyWith(label: value));
  });
}
}


/// Adds pattern-matching-related methods to [DisplayValue].
extension DisplayValuePatterns on DisplayValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisplayValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisplayValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisplayValue value)  $default,){
final _that = this;
switch (_that) {
case _DisplayValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisplayValue value)?  $default,){
final _that = this;
switch (_that) {
case _DisplayValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TechnicalId fieldId,  LocalizedText label,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisplayValue() when $default != null:
return $default(_that.fieldId,_that.label,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TechnicalId fieldId,  LocalizedText label,  String value)  $default,) {final _that = this;
switch (_that) {
case _DisplayValue():
return $default(_that.fieldId,_that.label,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TechnicalId fieldId,  LocalizedText label,  String value)?  $default,) {final _that = this;
switch (_that) {
case _DisplayValue() when $default != null:
return $default(_that.fieldId,_that.label,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DisplayValue implements DisplayValue {
  const _DisplayValue({required this.fieldId, required this.label, required this.value});
  factory _DisplayValue.fromJson(Map<String, dynamic> json) => _$DisplayValueFromJson(json);

@override final  TechnicalId fieldId;
@override final  LocalizedText label;
@override final  String value;

/// Create a copy of DisplayValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisplayValueCopyWith<_DisplayValue> get copyWith => __$DisplayValueCopyWithImpl<_DisplayValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisplayValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisplayValue&&(identical(other.fieldId, fieldId) || other.fieldId == fieldId)&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,fieldId,label,value);
}

@override
String toString() {
    return 'DisplayValue(fieldId: $fieldId, label: $label, value: $value)';
}


}

/// @nodoc
abstract mixin class _$DisplayValueCopyWith<$Res> implements $DisplayValueCopyWith<$Res> {
  factory _$DisplayValueCopyWith(_DisplayValue value, $Res Function(_DisplayValue) _then) = __$DisplayValueCopyWithImpl;
@override @useResult
$Res call({
 TechnicalId fieldId, LocalizedText label, String value
});


@override $LocalizedTextCopyWith<$Res> get label;

}
/// @nodoc
class __$DisplayValueCopyWithImpl<$Res>
    implements _$DisplayValueCopyWith<$Res> {
  __$DisplayValueCopyWithImpl(this._self, this._then);

  final _DisplayValue _self;
  final $Res Function(_DisplayValue) _then;

/// Create a copy of DisplayValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fieldId = null,Object? label = null,Object? value = null,}) {
  return _then(_DisplayValue(
fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as TechnicalId,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of DisplayValue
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
