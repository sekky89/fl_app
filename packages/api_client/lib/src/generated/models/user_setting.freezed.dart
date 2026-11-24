// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_setting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserSetting {


/// Create a copy of UserSetting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSettingCopyWith<UserSetting> get copyWith => _$UserSettingCopyWithImpl<UserSetting>(this as UserSetting, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserSetting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSetting&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as UserSetting;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.code,_this.value);
}

@override
String toString() {
  final _this = this as UserSetting;
  return 'UserSetting(id: ${_this.id}, userId: ${_this.userId}, code: ${_this.code}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $UserSettingCopyWith<$Res>  {
  factory $UserSettingCopyWith(UserSetting value, $Res Function(UserSetting) _then) = _$UserSettingCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_id, toJson: UserSetting._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_userId, toJson: UserSetting._write_userId) int userId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String value
});




}
/// @nodoc
class _$UserSettingCopyWithImpl<$Res>
    implements $UserSettingCopyWith<$Res> {
  _$UserSettingCopyWithImpl(this._self, this._then);

  final UserSetting _self;
  final $Res Function(UserSetting) _then;

/// Create a copy of UserSetting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? code = null,Object? value = null,}) {
  return _then(UserSetting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSetting].
extension UserSettingPatterns on UserSetting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSetting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSetting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSetting value)  $default,){
final _that = this;
switch (_that) {
case _UserSetting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSetting value)?  $default,){
final _that = this;
switch (_that) {
case _UserSetting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_id, toJson: UserSetting._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_userId, toJson: UserSetting._write_userId)  int userId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSetting() when $default != null:
return $default(_that.id,_that.userId,_that.code,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_id, toJson: UserSetting._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_userId, toJson: UserSetting._write_userId)  int userId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String value)  $default,) {final _that = this;
switch (_that) {
case _UserSetting():
return $default(_that.id,_that.userId,_that.code,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_id, toJson: UserSetting._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_userId, toJson: UserSetting._write_userId)  int userId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String value)?  $default,) {final _that = this;
switch (_that) {
case _UserSetting() when $default != null:
return $default(_that.id,_that.userId,_that.code,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _UserSetting extends UserSetting {
  const _UserSetting({@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_id, toJson: UserSetting._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_userId, toJson: UserSetting._write_userId) required this.userId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required this.value}): super(id: id, userId: userId, code: code, value: value);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_id, toJson: UserSetting._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_userId, toJson: UserSetting._write_userId) final  int userId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
@override@JsonKey(required: true, disallowNullValue: true) final  String value;

/// Create a copy of UserSetting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSettingCopyWith<_UserSetting> get copyWith => __$UserSettingCopyWithImpl<_UserSetting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSetting&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.code, code) || other.code == code)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,code,value);
}

@override
String toString() {
    return 'UserSetting(id: $id, userId: $userId, code: $code, value: $value)';
}


}

/// @nodoc
abstract mixin class _$UserSettingCopyWith<$Res> implements $UserSettingCopyWith<$Res> {
  factory _$UserSettingCopyWith(_UserSetting value, $Res Function(_UserSetting) _then) = __$UserSettingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_id, toJson: UserSetting._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: UserSetting._read_userId, toJson: UserSetting._write_userId) int userId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String value
});




}
/// @nodoc
class __$UserSettingCopyWithImpl<$Res>
    implements _$UserSettingCopyWith<$Res> {
  __$UserSettingCopyWithImpl(this._self, this._then);

  final _UserSetting _self;
  final $Res Function(_UserSetting) _then;

/// Create a copy of UserSetting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? code = null,Object? value = null,}) {
  return _then(_UserSetting(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
