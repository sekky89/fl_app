// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'org_office_setting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrgOfficeSetting {


/// Create a copy of OrgOfficeSetting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgOfficeSettingCopyWith<OrgOfficeSetting> get copyWith => _$OrgOfficeSettingCopyWithImpl<OrgOfficeSetting>(this as OrgOfficeSetting, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrgOfficeSetting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgOfficeSetting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.orgOfficeId, _this.orgOfficeId) || other.orgOfficeId == _this.orgOfficeId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as OrgOfficeSetting;
  return Object.hash(runtimeType,_this.id,_this.orgOfficeId,_this.code,_this.value);
}

@override
String toString() {
  final _this = this as OrgOfficeSetting;
  return 'OrgOfficeSetting(id: ${_this.id}, orgOfficeId: ${_this.orgOfficeId}, code: ${_this.code}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $OrgOfficeSettingCopyWith<$Res>  {
  factory $OrgOfficeSettingCopyWith(OrgOfficeSetting value, $Res Function(OrgOfficeSetting) _then) = _$OrgOfficeSettingCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_id, toJson: OrgOfficeSetting._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_orgOfficeId, toJson: OrgOfficeSetting._write_orgOfficeId) int orgOfficeId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String value
});




}
/// @nodoc
class _$OrgOfficeSettingCopyWithImpl<$Res>
    implements $OrgOfficeSettingCopyWith<$Res> {
  _$OrgOfficeSettingCopyWithImpl(this._self, this._then);

  final OrgOfficeSetting _self;
  final $Res Function(OrgOfficeSetting) _then;

/// Create a copy of OrgOfficeSetting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orgOfficeId = null,Object? code = null,Object? value = null,}) {
  return _then(OrgOfficeSetting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orgOfficeId: null == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrgOfficeSetting].
extension OrgOfficeSettingPatterns on OrgOfficeSetting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgOfficeSetting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgOfficeSetting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgOfficeSetting value)  $default,){
final _that = this;
switch (_that) {
case _OrgOfficeSetting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgOfficeSetting value)?  $default,){
final _that = this;
switch (_that) {
case _OrgOfficeSetting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_id, toJson: OrgOfficeSetting._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_orgOfficeId, toJson: OrgOfficeSetting._write_orgOfficeId)  int orgOfficeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgOfficeSetting() when $default != null:
return $default(_that.id,_that.orgOfficeId,_that.code,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_id, toJson: OrgOfficeSetting._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_orgOfficeId, toJson: OrgOfficeSetting._write_orgOfficeId)  int orgOfficeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String value)  $default,) {final _that = this;
switch (_that) {
case _OrgOfficeSetting():
return $default(_that.id,_that.orgOfficeId,_that.code,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_id, toJson: OrgOfficeSetting._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_orgOfficeId, toJson: OrgOfficeSetting._write_orgOfficeId)  int orgOfficeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String value)?  $default,) {final _that = this;
switch (_that) {
case _OrgOfficeSetting() when $default != null:
return $default(_that.id,_that.orgOfficeId,_that.code,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _OrgOfficeSetting extends OrgOfficeSetting {
  const _OrgOfficeSetting({@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_id, toJson: OrgOfficeSetting._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_orgOfficeId, toJson: OrgOfficeSetting._write_orgOfficeId) required this.orgOfficeId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required this.value}): super(id: id, orgOfficeId: orgOfficeId, code: code, value: value);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_id, toJson: OrgOfficeSetting._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_orgOfficeId, toJson: OrgOfficeSetting._write_orgOfficeId) final  int orgOfficeId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
@override@JsonKey(required: true, disallowNullValue: true) final  String value;

/// Create a copy of OrgOfficeSetting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgOfficeSettingCopyWith<_OrgOfficeSetting> get copyWith => __$OrgOfficeSettingCopyWithImpl<_OrgOfficeSetting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgOfficeSetting&&(identical(other.id, id) || other.id == id)&&(identical(other.orgOfficeId, orgOfficeId) || other.orgOfficeId == orgOfficeId)&&(identical(other.code, code) || other.code == code)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,orgOfficeId,code,value);
}

@override
String toString() {
    return 'OrgOfficeSetting(id: $id, orgOfficeId: $orgOfficeId, code: $code, value: $value)';
}


}

/// @nodoc
abstract mixin class _$OrgOfficeSettingCopyWith<$Res> implements $OrgOfficeSettingCopyWith<$Res> {
  factory _$OrgOfficeSettingCopyWith(_OrgOfficeSetting value, $Res Function(_OrgOfficeSetting) _then) = __$OrgOfficeSettingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_id, toJson: OrgOfficeSetting._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: OrgOfficeSetting._read_orgOfficeId, toJson: OrgOfficeSetting._write_orgOfficeId) int orgOfficeId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String value
});




}
/// @nodoc
class __$OrgOfficeSettingCopyWithImpl<$Res>
    implements _$OrgOfficeSettingCopyWith<$Res> {
  __$OrgOfficeSettingCopyWithImpl(this._self, this._then);

  final _OrgOfficeSetting _self;
  final $Res Function(_OrgOfficeSetting) _then;

/// Create a copy of OrgOfficeSetting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orgOfficeId = null,Object? code = null,Object? value = null,}) {
  return _then(_OrgOfficeSetting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orgOfficeId: null == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
