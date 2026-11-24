// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_org_relation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserOrgRelation {


/// Create a copy of UserOrgRelation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserOrgRelationCopyWith<UserOrgRelation> get copyWith => _$UserOrgRelationCopyWithImpl<UserOrgRelation>(this as UserOrgRelation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserOrgRelation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserOrgRelation&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId));
}


@override
int get hashCode {
  final _this = this as UserOrgRelation;
  return Object.hash(runtimeType,_this.id,_this.orgId,_this.userId);
}

@override
String toString() {
  final _this = this as UserOrgRelation;
  return 'UserOrgRelation(id: ${_this.id}, orgId: ${_this.orgId}, userId: ${_this.userId})';
}


}

/// @nodoc
abstract mixin class $UserOrgRelationCopyWith<$Res>  {
  factory $UserOrgRelationCopyWith(UserOrgRelation value, $Res Function(UserOrgRelation) _then) = _$UserOrgRelationCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_id, toJson: UserOrgRelation._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_orgId, toJson: UserOrgRelation._write_orgId) int orgId,@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_userId, toJson: UserOrgRelation._write_userId) int userId
});




}
/// @nodoc
class _$UserOrgRelationCopyWithImpl<$Res>
    implements $UserOrgRelationCopyWith<$Res> {
  _$UserOrgRelationCopyWithImpl(this._self, this._then);

  final UserOrgRelation _self;
  final $Res Function(UserOrgRelation) _then;

/// Create a copy of UserOrgRelation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? orgId = null,Object? userId = null,}) {
  return _then(UserOrgRelation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserOrgRelation].
extension UserOrgRelationPatterns on UserOrgRelation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserOrgRelation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserOrgRelation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserOrgRelation value)  $default,){
final _that = this;
switch (_that) {
case _UserOrgRelation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserOrgRelation value)?  $default,){
final _that = this;
switch (_that) {
case _UserOrgRelation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_id, toJson: UserOrgRelation._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_orgId, toJson: UserOrgRelation._write_orgId)  int orgId, @JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_userId, toJson: UserOrgRelation._write_userId)  int userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserOrgRelation() when $default != null:
return $default(_that.id,_that.orgId,_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_id, toJson: UserOrgRelation._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_orgId, toJson: UserOrgRelation._write_orgId)  int orgId, @JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_userId, toJson: UserOrgRelation._write_userId)  int userId)  $default,) {final _that = this;
switch (_that) {
case _UserOrgRelation():
return $default(_that.id,_that.orgId,_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_id, toJson: UserOrgRelation._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_orgId, toJson: UserOrgRelation._write_orgId)  int orgId, @JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_userId, toJson: UserOrgRelation._write_userId)  int userId)?  $default,) {final _that = this;
switch (_that) {
case _UserOrgRelation() when $default != null:
return $default(_that.id,_that.orgId,_that.userId);case _:
  return null;

}
}

}

/// @nodoc


class _UserOrgRelation extends UserOrgRelation {
  const _UserOrgRelation({@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_id, toJson: UserOrgRelation._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_orgId, toJson: UserOrgRelation._write_orgId) required this.orgId, @JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_userId, toJson: UserOrgRelation._write_userId) required this.userId}): super(id: id, orgId: orgId, userId: userId);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_id, toJson: UserOrgRelation._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_orgId, toJson: UserOrgRelation._write_orgId) final  int orgId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_userId, toJson: UserOrgRelation._write_userId) final  int userId;

/// Create a copy of UserOrgRelation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserOrgRelationCopyWith<_UserOrgRelation> get copyWith => __$UserOrgRelationCopyWithImpl<_UserOrgRelation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserOrgRelation&&(identical(other.id, id) || other.id == id)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,orgId,userId);
}

@override
String toString() {
    return 'UserOrgRelation(id: $id, orgId: $orgId, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$UserOrgRelationCopyWith<$Res> implements $UserOrgRelationCopyWith<$Res> {
  factory _$UserOrgRelationCopyWith(_UserOrgRelation value, $Res Function(_UserOrgRelation) _then) = __$UserOrgRelationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_id, toJson: UserOrgRelation._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_orgId, toJson: UserOrgRelation._write_orgId) int orgId,@JsonKey(required: true, disallowNullValue: true, fromJson: UserOrgRelation._read_userId, toJson: UserOrgRelation._write_userId) int userId
});




}
/// @nodoc
class __$UserOrgRelationCopyWithImpl<$Res>
    implements _$UserOrgRelationCopyWith<$Res> {
  __$UserOrgRelationCopyWithImpl(this._self, this._then);

  final _UserOrgRelation _self;
  final $Res Function(_UserOrgRelation) _then;

/// Create a copy of UserOrgRelation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? orgId = null,Object? userId = null,}) {
  return _then(_UserOrgRelation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
