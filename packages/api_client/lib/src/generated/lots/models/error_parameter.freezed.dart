// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_parameter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ErrorParameter {


/// Create a copy of ErrorParameter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorParameterCopyWith<ErrorParameter> get copyWith => _$ErrorParameterCopyWithImpl<ErrorParameter>(this as ErrorParameter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ErrorParameter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorParameter&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as ErrorParameter;
  return Object.hash(runtimeType,_this.name,_this.value);
}

@override
String toString() {
  final _this = this as ErrorParameter;
  return 'ErrorParameter(name: ${_this.name}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $ErrorParameterCopyWith<$Res>  {
  factory $ErrorParameterCopyWith(ErrorParameter value, $Res Function(ErrorParameter) _then) = _$ErrorParameterCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String name,@JsonKey(required: true, disallowNullValue: true) String value
});




}
/// @nodoc
class _$ErrorParameterCopyWithImpl<$Res>
    implements $ErrorParameterCopyWith<$Res> {
  _$ErrorParameterCopyWithImpl(this._self, this._then);

  final ErrorParameter _self;
  final $Res Function(ErrorParameter) _then;

/// Create a copy of ErrorParameter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? value = null,}) {
  return _then(ErrorParameter(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ErrorParameter].
extension ErrorParameterPatterns on ErrorParameter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ErrorParameter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ErrorParameter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ErrorParameter value)  $default,){
final _that = this;
switch (_that) {
case _ErrorParameter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ErrorParameter value)?  $default,){
final _that = this;
switch (_that) {
case _ErrorParameter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true)  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ErrorParameter() when $default != null:
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true)  String value)  $default,) {final _that = this;
switch (_that) {
case _ErrorParameter():
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true)  String value)?  $default,) {final _that = this;
switch (_that) {
case _ErrorParameter() when $default != null:
return $default(_that.name,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _ErrorParameter extends ErrorParameter {
  const _ErrorParameter({@JsonKey(required: true, disallowNullValue: true) required this.name, @JsonKey(required: true, disallowNullValue: true) required this.value}): super(name: name, value: value);
  

@override@JsonKey(required: true, disallowNullValue: true) final  String name;
@override@JsonKey(required: true, disallowNullValue: true) final  String value;

/// Create a copy of ErrorParameter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorParameterCopyWith<_ErrorParameter> get copyWith => __$ErrorParameterCopyWithImpl<_ErrorParameter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorParameter&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,value);
}

@override
String toString() {
    return 'ErrorParameter(name: $name, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ErrorParameterCopyWith<$Res> implements $ErrorParameterCopyWith<$Res> {
  factory _$ErrorParameterCopyWith(_ErrorParameter value, $Res Function(_ErrorParameter) _then) = __$ErrorParameterCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String name,@JsonKey(required: true, disallowNullValue: true) String value
});




}
/// @nodoc
class __$ErrorParameterCopyWithImpl<$Res>
    implements _$ErrorParameterCopyWith<$Res> {
  __$ErrorParameterCopyWithImpl(this._self, this._then);

  final _ErrorParameter _self;
  final $Res Function(_ErrorParameter) _then;

/// Create a copy of ErrorParameter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? value = null,}) {
  return _then(_ErrorParameter(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
