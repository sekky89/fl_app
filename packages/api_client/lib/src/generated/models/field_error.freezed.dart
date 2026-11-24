// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FieldError {


/// Create a copy of FieldError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FieldErrorCopyWith<FieldError> get copyWith => _$FieldErrorCopyWithImpl<FieldError>(this as FieldError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FieldError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FieldError&&(identical(other.targetItemId, _this.targetItemId) || other.targetItemId == _this.targetItemId)&&(identical(other.fieldId, _this.fieldId) || other.fieldId == _this.fieldId)&&(identical(other.code, _this.code) || other.code == _this.code)&&const DeepCollectionEquality().equals(other.parameters, _this.parameters));
}


@override
int get hashCode {
  final _this = this as FieldError;
  return Object.hash(runtimeType,_this.targetItemId,_this.fieldId,_this.code,const DeepCollectionEquality().hash(_this.parameters));
}

@override
String toString() {
  final _this = this as FieldError;
  return 'FieldError(targetItemId: ${_this.targetItemId}, fieldId: ${_this.fieldId}, code: ${_this.code}, parameters: ${_this.parameters})';
}


}

/// @nodoc
abstract mixin class $FieldErrorCopyWith<$Res>  {
  factory $FieldErrorCopyWith(FieldError value, $Res Function(FieldError) _then) = _$FieldErrorCopyWithImpl;
@useResult
$Res call({
@JsonKey(disallowNullValue: true, includeIfNull: false) String? targetItemId,@JsonKey(required: true, fromJson: FieldError._read_fieldId, toJson: FieldError._write_fieldId) TechnicalId fieldId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) List<ErrorParameter> parameters
});


$TechnicalIdCopyWith<$Res> get fieldId;

}
/// @nodoc
class _$FieldErrorCopyWithImpl<$Res>
    implements $FieldErrorCopyWith<$Res> {
  _$FieldErrorCopyWithImpl(this._self, this._then);

  final FieldError _self;
  final $Res Function(FieldError) _then;

/// Create a copy of FieldError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetItemId = freezed,Object? fieldId = null,Object? code = null,Object? parameters = null,}) {
  return _then(FieldError(
targetItemId: freezed == targetItemId ? _self.targetItemId : targetItemId // ignore: cast_nullable_to_non_nullable
as String?,fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as TechnicalId,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,parameters: null == parameters ? _self.parameters : parameters // ignore: cast_nullable_to_non_nullable
as List<ErrorParameter>,
  ));
}
/// Create a copy of FieldError
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get fieldId {
  
  return $TechnicalIdCopyWith<$Res>(_self.fieldId, (value) {
    return _then(_self.copyWith(fieldId: value));
  });
}
}


/// Adds pattern-matching-related methods to [FieldError].
extension FieldErrorPatterns on FieldError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FieldError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FieldError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FieldError value)  $default,){
final _that = this;
switch (_that) {
case _FieldError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FieldError value)?  $default,){
final _that = this;
switch (_that) {
case _FieldError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(disallowNullValue: true, includeIfNull: false)  String? targetItemId, @JsonKey(required: true, fromJson: FieldError._read_fieldId, toJson: FieldError._write_fieldId)  TechnicalId fieldId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  List<ErrorParameter> parameters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FieldError() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(disallowNullValue: true, includeIfNull: false)  String? targetItemId, @JsonKey(required: true, fromJson: FieldError._read_fieldId, toJson: FieldError._write_fieldId)  TechnicalId fieldId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  List<ErrorParameter> parameters)  $default,) {final _that = this;
switch (_that) {
case _FieldError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(disallowNullValue: true, includeIfNull: false)  String? targetItemId, @JsonKey(required: true, fromJson: FieldError._read_fieldId, toJson: FieldError._write_fieldId)  TechnicalId fieldId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  List<ErrorParameter> parameters)?  $default,) {final _that = this;
switch (_that) {
case _FieldError() when $default != null:
return $default(_that.targetItemId,_that.fieldId,_that.code,_that.parameters);case _:
  return null;

}
}

}

/// @nodoc


class _FieldError extends FieldError {
  const _FieldError({@JsonKey(disallowNullValue: true, includeIfNull: false) this.targetItemId, @JsonKey(required: true, fromJson: FieldError._read_fieldId, toJson: FieldError._write_fieldId) required this.fieldId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required  List<ErrorParameter> parameters}): _parameters = parameters,super(targetItemId: targetItemId, fieldId: fieldId, code: code, parameters: parameters);
  

/// Item whose action input failed validation; omitted for request-wide fields
@override@JsonKey(disallowNullValue: true, includeIfNull: false) final  String? targetItemId;
@override@JsonKey(required: true, fromJson: FieldError._read_fieldId, toJson: FieldError._write_fieldId) final  TechnicalId fieldId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
 final  List<ErrorParameter> _parameters;
@override@JsonKey(required: true, disallowNullValue: true) List<ErrorParameter> get parameters {
  if (_parameters is EqualUnmodifiableListView) return _parameters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parameters);
}


/// Create a copy of FieldError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FieldErrorCopyWith<_FieldError> get copyWith => __$FieldErrorCopyWithImpl<_FieldError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FieldError&&(identical(other.targetItemId, targetItemId) || other.targetItemId == targetItemId)&&(identical(other.fieldId, fieldId) || other.fieldId == fieldId)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.parameters, _parameters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,targetItemId,fieldId,code,const DeepCollectionEquality().hash(_parameters));
}

@override
String toString() {
    return 'FieldError(targetItemId: $targetItemId, fieldId: $fieldId, code: $code, parameters: $parameters)';
}


}

/// @nodoc
abstract mixin class _$FieldErrorCopyWith<$Res> implements $FieldErrorCopyWith<$Res> {
  factory _$FieldErrorCopyWith(_FieldError value, $Res Function(_FieldError) _then) = __$FieldErrorCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(disallowNullValue: true, includeIfNull: false) String? targetItemId,@JsonKey(required: true, fromJson: FieldError._read_fieldId, toJson: FieldError._write_fieldId) TechnicalId fieldId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) List<ErrorParameter> parameters
});


@override $TechnicalIdCopyWith<$Res> get fieldId;

}
/// @nodoc
class __$FieldErrorCopyWithImpl<$Res>
    implements _$FieldErrorCopyWith<$Res> {
  __$FieldErrorCopyWithImpl(this._self, this._then);

  final _FieldError _self;
  final $Res Function(_FieldError) _then;

/// Create a copy of FieldError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetItemId = freezed,Object? fieldId = null,Object? code = null,Object? parameters = null,}) {
  return _then(_FieldError(
targetItemId: freezed == targetItemId ? _self.targetItemId : targetItemId // ignore: cast_nullable_to_non_nullable
as String?,fieldId: null == fieldId ? _self.fieldId : fieldId // ignore: cast_nullable_to_non_nullable
as TechnicalId,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,parameters: null == parameters ? _self._parameters : parameters // ignore: cast_nullable_to_non_nullable
as List<ErrorParameter>,
  ));
}

/// Create a copy of FieldError
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get fieldId {
  
  return $TechnicalIdCopyWith<$Res>(_self.fieldId, (value) {
    return _then(_self.copyWith(fieldId: value));
  });
}
}

// dart format on
