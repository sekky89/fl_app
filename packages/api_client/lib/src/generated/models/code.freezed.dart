// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'code.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Code {


/// Create a copy of Code
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CodeCopyWith<Code> get copyWith => _$CodeCopyWithImpl<Code>(this as Code, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Code;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Code&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.codeTypeId, _this.codeTypeId) || other.codeTypeId == _this.codeTypeId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as Code;
  return Object.hash(runtimeType,_this.id,_this.codeTypeId,_this.code,_this.name);
}

@override
String toString() {
  final _this = this as Code;
  return 'Code(id: ${_this.id}, codeTypeId: ${_this.codeTypeId}, code: ${_this.code}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $CodeCopyWith<$Res>  {
  factory $CodeCopyWith(Code value, $Res Function(Code) _then) = _$CodeCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_id, toJson: Code._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_codeTypeId, toJson: Code._write_codeTypeId) int codeTypeId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name
});




}
/// @nodoc
class _$CodeCopyWithImpl<$Res>
    implements $CodeCopyWith<$Res> {
  _$CodeCopyWithImpl(this._self, this._then);

  final Code _self;
  final $Res Function(Code) _then;

/// Create a copy of Code
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? codeTypeId = null,Object? code = null,Object? name = null,}) {
  return _then(Code(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,codeTypeId: null == codeTypeId ? _self.codeTypeId : codeTypeId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Code].
extension CodePatterns on Code {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Code value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Code() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Code value)  $default,){
final _that = this;
switch (_that) {
case _Code():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Code value)?  $default,){
final _that = this;
switch (_that) {
case _Code() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_id, toJson: Code._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_codeTypeId, toJson: Code._write_codeTypeId)  int codeTypeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Code() when $default != null:
return $default(_that.id,_that.codeTypeId,_that.code,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_id, toJson: Code._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_codeTypeId, toJson: Code._write_codeTypeId)  int codeTypeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name)  $default,) {final _that = this;
switch (_that) {
case _Code():
return $default(_that.id,_that.codeTypeId,_that.code,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_id, toJson: Code._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_codeTypeId, toJson: Code._write_codeTypeId)  int codeTypeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name)?  $default,) {final _that = this;
switch (_that) {
case _Code() when $default != null:
return $default(_that.id,_that.codeTypeId,_that.code,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _Code extends Code {
  const _Code({@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_id, toJson: Code._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_codeTypeId, toJson: Code._write_codeTypeId) required this.codeTypeId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required this.name}): super(id: id, codeTypeId: codeTypeId, code: code, name: name);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_id, toJson: Code._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_codeTypeId, toJson: Code._write_codeTypeId) final  int codeTypeId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
@override@JsonKey(required: true, disallowNullValue: true) final  String name;

/// Create a copy of Code
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CodeCopyWith<_Code> get copyWith => __$CodeCopyWithImpl<_Code>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Code&&(identical(other.id, id) || other.id == id)&&(identical(other.codeTypeId, codeTypeId) || other.codeTypeId == codeTypeId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,codeTypeId,code,name);
}

@override
String toString() {
    return 'Code(id: $id, codeTypeId: $codeTypeId, code: $code, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CodeCopyWith<$Res> implements $CodeCopyWith<$Res> {
  factory _$CodeCopyWith(_Code value, $Res Function(_Code) _then) = __$CodeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_id, toJson: Code._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: Code._read_codeTypeId, toJson: Code._write_codeTypeId) int codeTypeId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name
});




}
/// @nodoc
class __$CodeCopyWithImpl<$Res>
    implements _$CodeCopyWith<$Res> {
  __$CodeCopyWithImpl(this._self, this._then);

  final _Code _self;
  final $Res Function(_Code) _then;

/// Create a copy of Code
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? codeTypeId = null,Object? code = null,Object? name = null,}) {
  return _then(_Code(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,codeTypeId: null == codeTypeId ? _self.codeTypeId : codeTypeId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
