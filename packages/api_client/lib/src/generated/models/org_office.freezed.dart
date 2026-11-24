// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'org_office.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrgOffice {


/// Create a copy of OrgOffice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgOfficeCopyWith<OrgOffice> get copyWith => _$OrgOfficeCopyWithImpl<OrgOffice>(this as OrgOffice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrgOffice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgOffice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as OrgOffice;
  return Object.hash(runtimeType,_this.id,_this.orgId,_this.code,_this.name);
}

@override
String toString() {
  final _this = this as OrgOffice;
  return 'OrgOffice(id: ${_this.id}, orgId: ${_this.orgId}, code: ${_this.code}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $OrgOfficeCopyWith<$Res>  {
  factory $OrgOfficeCopyWith(OrgOffice value, $Res Function(OrgOffice) _then) = _$OrgOfficeCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_id, toJson: OrgOffice._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_orgId, toJson: OrgOffice._write_orgId) int orgId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name
});




}
/// @nodoc
class _$OrgOfficeCopyWithImpl<$Res>
    implements $OrgOfficeCopyWith<$Res> {
  _$OrgOfficeCopyWithImpl(this._self, this._then);

  final OrgOffice _self;
  final $Res Function(OrgOffice) _then;

/// Create a copy of OrgOffice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orgId = null,Object? code = null,Object? name = null,}) {
  return _then(OrgOffice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrgOffice].
extension OrgOfficePatterns on OrgOffice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgOffice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgOffice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgOffice value)  $default,){
final _that = this;
switch (_that) {
case _OrgOffice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgOffice value)?  $default,){
final _that = this;
switch (_that) {
case _OrgOffice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_id, toJson: OrgOffice._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_orgId, toJson: OrgOffice._write_orgId)  int orgId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgOffice() when $default != null:
return $default(_that.id,_that.orgId,_that.code,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_id, toJson: OrgOffice._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_orgId, toJson: OrgOffice._write_orgId)  int orgId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name)  $default,) {final _that = this;
switch (_that) {
case _OrgOffice():
return $default(_that.id,_that.orgId,_that.code,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_id, toJson: OrgOffice._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_orgId, toJson: OrgOffice._write_orgId)  int orgId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name)?  $default,) {final _that = this;
switch (_that) {
case _OrgOffice() when $default != null:
return $default(_that.id,_that.orgId,_that.code,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _OrgOffice extends OrgOffice {
  const _OrgOffice({@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_id, toJson: OrgOffice._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_orgId, toJson: OrgOffice._write_orgId) required this.orgId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required this.name}): super(id: id, orgId: orgId, code: code, name: name);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_id, toJson: OrgOffice._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_orgId, toJson: OrgOffice._write_orgId) final  int orgId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
@override@JsonKey(required: true, disallowNullValue: true) final  String name;

/// Create a copy of OrgOffice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgOfficeCopyWith<_OrgOffice> get copyWith => __$OrgOfficeCopyWithImpl<_OrgOffice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgOffice&&(identical(other.id, id) || other.id == id)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,orgId,code,name);
}

@override
String toString() {
    return 'OrgOffice(id: $id, orgId: $orgId, code: $code, name: $name)';
}


}

/// @nodoc
abstract mixin class _$OrgOfficeCopyWith<$Res> implements $OrgOfficeCopyWith<$Res> {
  factory _$OrgOfficeCopyWith(_OrgOffice value, $Res Function(_OrgOffice) _then) = __$OrgOfficeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_id, toJson: OrgOffice._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOffice._read_orgId, toJson: OrgOffice._write_orgId) int orgId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name
});




}
/// @nodoc
class __$OrgOfficeCopyWithImpl<$Res>
    implements _$OrgOfficeCopyWith<$Res> {
  __$OrgOfficeCopyWithImpl(this._self, this._then);

  final _OrgOffice _self;
  final $Res Function(_OrgOffice) _then;

/// Create a copy of OrgOffice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orgId = null,Object? code = null,Object? name = null,}) {
  return _then(_OrgOffice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
