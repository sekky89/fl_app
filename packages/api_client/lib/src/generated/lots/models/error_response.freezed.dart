// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ErrorResponse {


/// Create a copy of ErrorResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorResponseCopyWith<ErrorResponse> get copyWith => _$ErrorResponseCopyWithImpl<ErrorResponse>(this as ErrorResponse, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ErrorResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorResponse&&(identical(other.errorId, _this.errorId) || other.errorId == _this.errorId)&&(identical(other.code, _this.code) || other.code == _this.code)&&const DeepCollectionEquality().equals(other.parameters, _this.parameters)&&(identical(other.retryable, _this.retryable) || other.retryable == _this.retryable));
}


@override
int get hashCode {
  final _this = this as ErrorResponse;
  return Object.hash(runtimeType,_this.errorId,_this.code,const DeepCollectionEquality().hash(_this.parameters),_this.retryable);
}

@override
String toString() {
  final _this = this as ErrorResponse;
  return 'ErrorResponse(errorId: ${_this.errorId}, code: ${_this.code}, parameters: ${_this.parameters}, retryable: ${_this.retryable})';
}


}

/// @nodoc
abstract mixin class $ErrorResponseCopyWith<$Res>  {
  factory $ErrorResponseCopyWith(ErrorResponse value, $Res Function(ErrorResponse) _then) = _$ErrorResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String errorId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) List<ErrorParameter> parameters,@JsonKey(required: true, disallowNullValue: true) bool retryable
});




}
/// @nodoc
class _$ErrorResponseCopyWithImpl<$Res>
    implements $ErrorResponseCopyWith<$Res> {
  _$ErrorResponseCopyWithImpl(this._self, this._then);

  final ErrorResponse _self;
  final $Res Function(ErrorResponse) _then;

/// Create a copy of ErrorResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? errorId = null,Object? code = null,Object? parameters = null,Object? retryable = null,}) {
  return _then(ErrorResponse(
errorId: null == errorId ? _self.errorId : errorId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,parameters: null == parameters ? _self.parameters : parameters // ignore: cast_nullable_to_non_nullable
as List<ErrorParameter>,retryable: null == retryable ? _self.retryable : retryable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ErrorResponse].
extension ErrorResponsePatterns on ErrorResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ErrorResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ErrorResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ErrorResponse value)  $default,){
final _that = this;
switch (_that) {
case _ErrorResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ErrorResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ErrorResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  String errorId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  List<ErrorParameter> parameters, @JsonKey(required: true, disallowNullValue: true)  bool retryable)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ErrorResponse() when $default != null:
return $default(_that.errorId,_that.code,_that.parameters,_that.retryable);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  String errorId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  List<ErrorParameter> parameters, @JsonKey(required: true, disallowNullValue: true)  bool retryable)  $default,) {final _that = this;
switch (_that) {
case _ErrorResponse():
return $default(_that.errorId,_that.code,_that.parameters,_that.retryable);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  String errorId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  List<ErrorParameter> parameters, @JsonKey(required: true, disallowNullValue: true)  bool retryable)?  $default,) {final _that = this;
switch (_that) {
case _ErrorResponse() when $default != null:
return $default(_that.errorId,_that.code,_that.parameters,_that.retryable);case _:
  return null;

}
}

}

/// @nodoc


class _ErrorResponse extends ErrorResponse {
  const _ErrorResponse({@JsonKey(required: true, disallowNullValue: true) required this.errorId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required  List<ErrorParameter> parameters, @JsonKey(required: true, disallowNullValue: true) required this.retryable}): _parameters = parameters,super(errorId: errorId, code: code, parameters: parameters, retryable: retryable);
  

@override@JsonKey(required: true, disallowNullValue: true) final  String errorId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
 final  List<ErrorParameter> _parameters;
@override@JsonKey(required: true, disallowNullValue: true) List<ErrorParameter> get parameters {
  if (_parameters is EqualUnmodifiableListView) return _parameters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parameters);
}

@override@JsonKey(required: true, disallowNullValue: true) final  bool retryable;

/// Create a copy of ErrorResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorResponseCopyWith<_ErrorResponse> get copyWith => __$ErrorResponseCopyWithImpl<_ErrorResponse>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ErrorResponse&&(identical(other.errorId, errorId) || other.errorId == errorId)&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.parameters, _parameters)&&(identical(other.retryable, retryable) || other.retryable == retryable));
}


@override
int get hashCode {
    return Object.hash(runtimeType,errorId,code,const DeepCollectionEquality().hash(_parameters),retryable);
}

@override
String toString() {
    return 'ErrorResponse(errorId: $errorId, code: $code, parameters: $parameters, retryable: $retryable)';
}


}

/// @nodoc
abstract mixin class _$ErrorResponseCopyWith<$Res> implements $ErrorResponseCopyWith<$Res> {
  factory _$ErrorResponseCopyWith(_ErrorResponse value, $Res Function(_ErrorResponse) _then) = __$ErrorResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String errorId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) List<ErrorParameter> parameters,@JsonKey(required: true, disallowNullValue: true) bool retryable
});




}
/// @nodoc
class __$ErrorResponseCopyWithImpl<$Res>
    implements _$ErrorResponseCopyWith<$Res> {
  __$ErrorResponseCopyWithImpl(this._self, this._then);

  final _ErrorResponse _self;
  final $Res Function(_ErrorResponse) _then;

/// Create a copy of ErrorResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? errorId = null,Object? code = null,Object? parameters = null,Object? retryable = null,}) {
  return _then(_ErrorResponse(
errorId: null == errorId ? _self.errorId : errorId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,parameters: null == parameters ? _self._parameters : parameters // ignore: cast_nullable_to_non_nullable
as List<ErrorParameter>,retryable: null == retryable ? _self.retryable : retryable // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
