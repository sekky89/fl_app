// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_configuration_validator.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConfigurationIssue {

 ConfigurationIssueCode get code; String get subject;
/// Create a copy of ConfigurationIssue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigurationIssueCopyWith<ConfigurationIssue> get copyWith => _$ConfigurationIssueCopyWithImpl<ConfigurationIssue>(this as ConfigurationIssue, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConfigurationIssue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigurationIssue&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.subject, _this.subject) || other.subject == _this.subject));
}


@override
int get hashCode {
  final _this = this as ConfigurationIssue;
  return Object.hash(runtimeType,_this.code,_this.subject);
}

@override
String toString() {
  final _this = this as ConfigurationIssue;
  return 'ConfigurationIssue(code: ${_this.code}, subject: ${_this.subject})';
}


}

/// @nodoc
abstract mixin class $ConfigurationIssueCopyWith<$Res>  {
  factory $ConfigurationIssueCopyWith(ConfigurationIssue value, $Res Function(ConfigurationIssue) _then) = _$ConfigurationIssueCopyWithImpl;
@useResult
$Res call({
 ConfigurationIssueCode code, String subject
});




}
/// @nodoc
class _$ConfigurationIssueCopyWithImpl<$Res>
    implements $ConfigurationIssueCopyWith<$Res> {
  _$ConfigurationIssueCopyWithImpl(this._self, this._then);

  final ConfigurationIssue _self;
  final $Res Function(ConfigurationIssue) _then;

/// Create a copy of ConfigurationIssue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? subject = null,}) {
  return _then(ConfigurationIssue(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as ConfigurationIssueCode,null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigurationIssue].
extension ConfigurationIssuePatterns on ConfigurationIssue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigurationIssue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigurationIssue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigurationIssue value)  $default,){
final _that = this;
switch (_that) {
case _ConfigurationIssue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigurationIssue value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigurationIssue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ConfigurationIssueCode code,  String subject)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigurationIssue() when $default != null:
return $default(_that.code,_that.subject);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ConfigurationIssueCode code,  String subject)  $default,) {final _that = this;
switch (_that) {
case _ConfigurationIssue():
return $default(_that.code,_that.subject);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ConfigurationIssueCode code,  String subject)?  $default,) {final _that = this;
switch (_that) {
case _ConfigurationIssue() when $default != null:
return $default(_that.code,_that.subject);case _:
  return null;

}
}

}

/// @nodoc


class _ConfigurationIssue implements ConfigurationIssue {
  const _ConfigurationIssue(this.code, this.subject);
  

@override final  ConfigurationIssueCode code;
@override final  String subject;

/// Create a copy of ConfigurationIssue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigurationIssueCopyWith<_ConfigurationIssue> get copyWith => __$ConfigurationIssueCopyWithImpl<_ConfigurationIssue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigurationIssue&&(identical(other.code, code) || other.code == code)&&(identical(other.subject, subject) || other.subject == subject));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,subject);
}

@override
String toString() {
    return 'ConfigurationIssue(code: $code, subject: $subject)';
}


}

/// @nodoc
abstract mixin class _$ConfigurationIssueCopyWith<$Res> implements $ConfigurationIssueCopyWith<$Res> {
  factory _$ConfigurationIssueCopyWith(_ConfigurationIssue value, $Res Function(_ConfigurationIssue) _then) = __$ConfigurationIssueCopyWithImpl;
@override @useResult
$Res call({
 ConfigurationIssueCode code, String subject
});




}
/// @nodoc
class __$ConfigurationIssueCopyWithImpl<$Res>
    implements _$ConfigurationIssueCopyWith<$Res> {
  __$ConfigurationIssueCopyWithImpl(this._self, this._then);

  final _ConfigurationIssue _self;
  final $Res Function(_ConfigurationIssue) _then;

/// Create a copy of ConfigurationIssue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? subject = null,}) {
  return _then(_ConfigurationIssue(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as ConfigurationIssueCode,null == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
