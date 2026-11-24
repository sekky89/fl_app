// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_organization.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsOrganization {


/// Create a copy of LogisticsOrganization
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsOrganizationCopyWith<LogisticsOrganization> get copyWith => _$LogisticsOrganizationCopyWithImpl<LogisticsOrganization>(this as LogisticsOrganization, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsOrganization;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsOrganization&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as LogisticsOrganization;
  return Object.hash(runtimeType,_this.id,_this.code,_this.name);
}

@override
String toString() {
  final _this = this as LogisticsOrganization;
  return 'LogisticsOrganization(id: ${_this.id}, code: ${_this.code}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $LogisticsOrganizationCopyWith<$Res>  {
  factory $LogisticsOrganizationCopyWith(LogisticsOrganization value, $Res Function(LogisticsOrganization) _then) = _$LogisticsOrganizationCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsOrganization._read_id, toJson: LogisticsOrganization._write_id) int id,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name
});




}
/// @nodoc
class _$LogisticsOrganizationCopyWithImpl<$Res>
    implements $LogisticsOrganizationCopyWith<$Res> {
  _$LogisticsOrganizationCopyWithImpl(this._self, this._then);

  final LogisticsOrganization _self;
  final $Res Function(LogisticsOrganization) _then;

/// Create a copy of LogisticsOrganization
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,}) {
  return _then(LogisticsOrganization(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsOrganization].
extension LogisticsOrganizationPatterns on LogisticsOrganization {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsOrganization value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsOrganization() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsOrganization value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsOrganization():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsOrganization value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsOrganization() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsOrganization._read_id, toJson: LogisticsOrganization._write_id)  int id, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsOrganization() when $default != null:
return $default(_that.id,_that.code,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsOrganization._read_id, toJson: LogisticsOrganization._write_id)  int id, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name)  $default,) {final _that = this;
switch (_that) {
case _LogisticsOrganization():
return $default(_that.id,_that.code,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsOrganization._read_id, toJson: LogisticsOrganization._write_id)  int id, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsOrganization() when $default != null:
return $default(_that.id,_that.code,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsOrganization extends LogisticsOrganization {
  const _LogisticsOrganization({@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsOrganization._read_id, toJson: LogisticsOrganization._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required this.name}): super(id: id, code: code, name: name);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsOrganization._read_id, toJson: LogisticsOrganization._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
@override@JsonKey(required: true, disallowNullValue: true) final  String name;

/// Create a copy of LogisticsOrganization
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsOrganizationCopyWith<_LogisticsOrganization> get copyWith => __$LogisticsOrganizationCopyWithImpl<_LogisticsOrganization>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsOrganization&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,code,name);
}

@override
String toString() {
    return 'LogisticsOrganization(id: $id, code: $code, name: $name)';
}


}

/// @nodoc
abstract mixin class _$LogisticsOrganizationCopyWith<$Res> implements $LogisticsOrganizationCopyWith<$Res> {
  factory _$LogisticsOrganizationCopyWith(_LogisticsOrganization value, $Res Function(_LogisticsOrganization) _then) = __$LogisticsOrganizationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsOrganization._read_id, toJson: LogisticsOrganization._write_id) int id,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name
});




}
/// @nodoc
class __$LogisticsOrganizationCopyWithImpl<$Res>
    implements _$LogisticsOrganizationCopyWith<$Res> {
  __$LogisticsOrganizationCopyWithImpl(this._self, this._then);

  final _LogisticsOrganization _self;
  final $Res Function(_LogisticsOrganization) _then;

/// Create a copy of LogisticsOrganization
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,}) {
  return _then(_LogisticsOrganization(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
