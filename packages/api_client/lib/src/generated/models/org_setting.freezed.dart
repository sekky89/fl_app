// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'org_setting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrgSetting {


/// Create a copy of OrgSetting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrgSettingCopyWith<OrgSetting> get copyWith => _$OrgSettingCopyWithImpl<OrgSetting>(this as OrgSetting, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrgSetting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrgSetting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as OrgSetting;
  return Object.hash(runtimeType,_this.id,_this.orgId,_this.code,_this.value);
}

@override
String toString() {
  final _this = this as OrgSetting;
  return 'OrgSetting(id: ${_this.id}, orgId: ${_this.orgId}, code: ${_this.code}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $OrgSettingCopyWith<$Res>  {
  factory $OrgSettingCopyWith(OrgSetting value, $Res Function(OrgSetting) _then) = _$OrgSettingCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_id, toJson: OrgSetting._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_orgId, toJson: OrgSetting._write_orgId) int orgId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String value
});




}
/// @nodoc
class _$OrgSettingCopyWithImpl<$Res>
    implements $OrgSettingCopyWith<$Res> {
  _$OrgSettingCopyWithImpl(this._self, this._then);

  final OrgSetting _self;
  final $Res Function(OrgSetting) _then;

/// Create a copy of OrgSetting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orgId = null,Object? code = null,Object? value = null,}) {
  return _then(OrgSetting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OrgSetting].
extension OrgSettingPatterns on OrgSetting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrgSetting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrgSetting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrgSetting value)  $default,){
final _that = this;
switch (_that) {
case _OrgSetting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrgSetting value)?  $default,){
final _that = this;
switch (_that) {
case _OrgSetting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_id, toJson: OrgSetting._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_orgId, toJson: OrgSetting._write_orgId)  int orgId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrgSetting() when $default != null:
return $default(_that.id,_that.orgId,_that.code,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_id, toJson: OrgSetting._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_orgId, toJson: OrgSetting._write_orgId)  int orgId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String value)  $default,) {final _that = this;
switch (_that) {
case _OrgSetting():
return $default(_that.id,_that.orgId,_that.code,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_id, toJson: OrgSetting._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_orgId, toJson: OrgSetting._write_orgId)  int orgId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String value)?  $default,) {final _that = this;
switch (_that) {
case _OrgSetting() when $default != null:
return $default(_that.id,_that.orgId,_that.code,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _OrgSetting extends OrgSetting {
  const _OrgSetting({@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_id, toJson: OrgSetting._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_orgId, toJson: OrgSetting._write_orgId) required this.orgId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required this.value}): super(id: id, orgId: orgId, code: code, value: value);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_id, toJson: OrgSetting._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_orgId, toJson: OrgSetting._write_orgId) final  int orgId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
@override@JsonKey(required: true, disallowNullValue: true) final  String value;

/// Create a copy of OrgSetting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrgSettingCopyWith<_OrgSetting> get copyWith => __$OrgSettingCopyWithImpl<_OrgSetting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrgSetting&&(identical(other.id, id) || other.id == id)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.code, code) || other.code == code)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,orgId,code,value);
}

@override
String toString() {
    return 'OrgSetting(id: $id, orgId: $orgId, code: $code, value: $value)';
}


}

/// @nodoc
abstract mixin class _$OrgSettingCopyWith<$Res> implements $OrgSettingCopyWith<$Res> {
  factory _$OrgSettingCopyWith(_OrgSetting value, $Res Function(_OrgSetting) _then) = __$OrgSettingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_id, toJson: OrgSetting._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: OrgSetting._read_orgId, toJson: OrgSetting._write_orgId) int orgId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String value
});




}
/// @nodoc
class __$OrgSettingCopyWithImpl<$Res>
    implements _$OrgSettingCopyWith<$Res> {
  __$OrgSettingCopyWithImpl(this._self, this._then);

  final _OrgSetting _self;
  final $Res Function(_OrgSetting) _then;

/// Create a copy of OrgSetting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orgId = null,Object? code = null,Object? value = null,}) {
  return _then(_OrgSetting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
