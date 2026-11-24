// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'validation_error_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValidationErrorResponse {


/// Create a copy of ValidationErrorResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidationErrorResponseCopyWith<ValidationErrorResponse> get copyWith => _$ValidationErrorResponseCopyWithImpl<ValidationErrorResponse>(this as ValidationErrorResponse, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ValidationErrorResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidationErrorResponse&&(identical(other.errorId, _this.errorId) || other.errorId == _this.errorId)&&(identical(other.code, _this.code) || other.code == _this.code)&&const DeepCollectionEquality().equals(other.parameters, _this.parameters)&&(identical(other.retryable, _this.retryable) || other.retryable == _this.retryable)&&const DeepCollectionEquality().equals(other.fieldErrors, _this.fieldErrors));
}


@override
int get hashCode {
  final _this = this as ValidationErrorResponse;
  return Object.hash(runtimeType,_this.errorId,_this.code,const DeepCollectionEquality().hash(_this.parameters),_this.retryable,const DeepCollectionEquality().hash(_this.fieldErrors));
}

@override
String toString() {
  final _this = this as ValidationErrorResponse;
  return 'ValidationErrorResponse(errorId: ${_this.errorId}, code: ${_this.code}, parameters: ${_this.parameters}, retryable: ${_this.retryable}, fieldErrors: ${_this.fieldErrors})';
}


}

/// @nodoc
abstract mixin class $ValidationErrorResponseCopyWith<$Res>  {
  factory $ValidationErrorResponseCopyWith(ValidationErrorResponse value, $Res Function(ValidationErrorResponse) _then) = _$ValidationErrorResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String errorId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) List<ErrorParameter> parameters,@JsonKey(required: true, disallowNullValue: true) bool retryable,@JsonKey(required: true, disallowNullValue: true) List<FieldError> fieldErrors
});




}
/// @nodoc
class _$ValidationErrorResponseCopyWithImpl<$Res>
    implements $ValidationErrorResponseCopyWith<$Res> {
  _$ValidationErrorResponseCopyWithImpl(this._self, this._then);

  final ValidationErrorResponse _self;
  final $Res Function(ValidationErrorResponse) _then;

/// Create a copy of ValidationErrorResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? errorId = null,Object? code = null,Object? parameters = null,Object? retryable = null,Object? fieldErrors = null,}) {
  return _then(ValidationErrorResponse(
errorId: null == errorId ? _self.errorId : errorId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,parameters: null == parameters ? _self.parameters : parameters // ignore: cast_nullable_to_non_nullable
as List<ErrorParameter>,retryable: null == retryable ? _self.retryable : retryable // ignore: cast_nullable_to_non_nullable
as bool,fieldErrors: null == fieldErrors ? _self.fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as List<FieldError>,
  ));
}

}


/// Adds pattern-matching-related methods to [ValidationErrorResponse].
extension ValidationErrorResponsePatterns on ValidationErrorResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValidationErrorResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValidationErrorResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValidationErrorResponse value)  $default,){
final _that = this;
switch (_that) {
case _ValidationErrorResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValidationErrorResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ValidationErrorResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  String errorId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  List<ErrorParameter> parameters, @JsonKey(required: true, disallowNullValue: true)  bool retryable, @JsonKey(required: true, disallowNullValue: true)  List<FieldError> fieldErrors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ValidationErrorResponse() when $default != null:
return $default(_that.errorId,_that.code,_that.parameters,_that.retryable,_that.fieldErrors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  String errorId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  List<ErrorParameter> parameters, @JsonKey(required: true, disallowNullValue: true)  bool retryable, @JsonKey(required: true, disallowNullValue: true)  List<FieldError> fieldErrors)  $default,) {final _that = this;
switch (_that) {
case _ValidationErrorResponse():
return $default(_that.errorId,_that.code,_that.parameters,_that.retryable,_that.fieldErrors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  String errorId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  List<ErrorParameter> parameters, @JsonKey(required: true, disallowNullValue: true)  bool retryable, @JsonKey(required: true, disallowNullValue: true)  List<FieldError> fieldErrors)?  $default,) {final _that = this;
switch (_that) {
case _ValidationErrorResponse() when $default != null:
return $default(_that.errorId,_that.code,_that.parameters,_that.retryable,_that.fieldErrors);case _:
  return null;

}
}

}

/// @nodoc


class _ValidationErrorResponse extends ValidationErrorResponse {
  const _ValidationErrorResponse({@JsonKey(required: true, disallowNullValue: true) required this.errorId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required  List<ErrorParameter> parameters, @JsonKey(required: true, disallowNullValue: true) required this.retryable, @JsonKey(required: true, disallowNullValue: true) required  List<FieldError> fieldErrors}): _parameters = parameters,_fieldErrors = fieldErrors,super(errorId: errorId, code: code, parameters: parameters, retryable: retryable, fieldErrors: fieldErrors);
  

@override@JsonKey(required: true, disallowNullValue: true) final  String errorId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
 final  List<ErrorParameter> _parameters;
@override@JsonKey(required: true, disallowNullValue: true) List<ErrorParameter> get parameters {
  if (_parameters is EqualUnmodifiableListView) return _parameters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parameters);
}

@override@JsonKey(required: true, disallowNullValue: true) final  bool retryable;
 final  List<FieldError> _fieldErrors;
@override@JsonKey(required: true, disallowNullValue: true) List<FieldError> get fieldErrors {
  if (_fieldErrors is EqualUnmodifiableListView) return _fieldErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_fieldErrors);
}


/// Create a copy of ValidationErrorResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValidationErrorResponseCopyWith<_ValidationErrorResponse> get copyWith => __$ValidationErrorResponseCopyWithImpl<_ValidationErrorResponse>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValidationErrorResponse&&(identical(other.errorId, errorId) || other.errorId == errorId)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.parameters, _parameters)&&(identical(other.retryable, retryable) || other.retryable == retryable)&&const DeepCollectionEquality().equals(other.fieldErrors, _fieldErrors));
}


@override
int get hashCode {
    return Object.hash(runtimeType,errorId,code,const DeepCollectionEquality().hash(_parameters),retryable,const DeepCollectionEquality().hash(_fieldErrors));
}

@override
String toString() {
    return 'ValidationErrorResponse(errorId: $errorId, code: $code, parameters: $parameters, retryable: $retryable, fieldErrors: $fieldErrors)';
}


}

/// @nodoc
abstract mixin class _$ValidationErrorResponseCopyWith<$Res> implements $ValidationErrorResponseCopyWith<$Res> {
  factory _$ValidationErrorResponseCopyWith(_ValidationErrorResponse value, $Res Function(_ValidationErrorResponse) _then) = __$ValidationErrorResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String errorId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) List<ErrorParameter> parameters,@JsonKey(required: true, disallowNullValue: true) bool retryable,@JsonKey(required: true, disallowNullValue: true) List<FieldError> fieldErrors
});




}
/// @nodoc
class __$ValidationErrorResponseCopyWithImpl<$Res>
    implements _$ValidationErrorResponseCopyWith<$Res> {
  __$ValidationErrorResponseCopyWithImpl(this._self, this._then);

  final _ValidationErrorResponse _self;
  final $Res Function(_ValidationErrorResponse) _then;

/// Create a copy of ValidationErrorResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? errorId = null,Object? code = null,Object? parameters = null,Object? retryable = null,Object? fieldErrors = null,}) {
  return _then(_ValidationErrorResponse(
errorId: null == errorId ? _self.errorId : errorId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,parameters: null == parameters ? _self._parameters : parameters // ignore: cast_nullable_to_non_nullable
as List<ErrorParameter>,retryable: null == retryable ? _self.retryable : retryable // ignore: cast_nullable_to_non_nullable
as bool,fieldErrors: null == fieldErrors ? _self._fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as List<FieldError>,
  ));
}


}

// dart format on
