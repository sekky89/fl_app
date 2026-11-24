// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_master.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationMaster {


/// Create a copy of LocationMaster
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationMasterCopyWith<LocationMaster> get copyWith => _$LocationMasterCopyWithImpl<LocationMaster>(this as LocationMaster, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocationMaster;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationMaster&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.parentLocationId, _this.parentLocationId) || other.parentLocationId == _this.parentLocationId));
}


@override
int get hashCode {
  final _this = this as LocationMaster;
  return Object.hash(runtimeType,_this.name,_this.id,_this.parentLocationId);
}

@override
String toString() {
  final _this = this as LocationMaster;
  return 'LocationMaster(name: ${_this.name}, id: ${_this.id}, parentLocationId: ${_this.parentLocationId})';
}


}

/// @nodoc
abstract mixin class $LocationMasterCopyWith<$Res>  {
  factory $LocationMasterCopyWith(LocationMaster value, $Res Function(LocationMaster) _then) = _$LocationMasterCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true) String? name,@JsonKey(required: true, disallowNullValue: true, fromJson: LocationMaster._read_id, toJson: LocationMaster._write_id) int id,@JsonKey(required: true, fromJson: LocationMaster._read_parentLocationId, toJson: LocationMaster._write_parentLocationId) int? parentLocationId
});




}
/// @nodoc
class _$LocationMasterCopyWithImpl<$Res>
    implements $LocationMasterCopyWith<$Res> {
  _$LocationMasterCopyWithImpl(this._self, this._then);

  final LocationMaster _self;
  final $Res Function(LocationMaster) _then;

/// Create a copy of LocationMaster
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? id = null,Object? parentLocationId = freezed,}) {
  return _then(LocationMaster(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,parentLocationId: freezed == parentLocationId ? _self.parentLocationId : parentLocationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationMaster].
extension LocationMasterPatterns on LocationMaster {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationMaster value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationMaster() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationMaster value)  $default,){
final _that = this;
switch (_that) {
case _LocationMaster():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationMaster value)?  $default,){
final _that = this;
switch (_that) {
case _LocationMaster() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true)  String? name, @JsonKey(required: true, disallowNullValue: true, fromJson: LocationMaster._read_id, toJson: LocationMaster._write_id)  int id, @JsonKey(required: true, fromJson: LocationMaster._read_parentLocationId, toJson: LocationMaster._write_parentLocationId)  int? parentLocationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationMaster() when $default != null:
return $default(_that.name,_that.id,_that.parentLocationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true)  String? name, @JsonKey(required: true, disallowNullValue: true, fromJson: LocationMaster._read_id, toJson: LocationMaster._write_id)  int id, @JsonKey(required: true, fromJson: LocationMaster._read_parentLocationId, toJson: LocationMaster._write_parentLocationId)  int? parentLocationId)  $default,) {final _that = this;
switch (_that) {
case _LocationMaster():
return $default(_that.name,_that.id,_that.parentLocationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true)  String? name, @JsonKey(required: true, disallowNullValue: true, fromJson: LocationMaster._read_id, toJson: LocationMaster._write_id)  int id, @JsonKey(required: true, fromJson: LocationMaster._read_parentLocationId, toJson: LocationMaster._write_parentLocationId)  int? parentLocationId)?  $default,) {final _that = this;
switch (_that) {
case _LocationMaster() when $default != null:
return $default(_that.name,_that.id,_that.parentLocationId);case _:
  return null;

}
}

}

/// @nodoc


class _LocationMaster extends LocationMaster {
  const _LocationMaster({@JsonKey(required: true) required this.name, @JsonKey(required: true, disallowNullValue: true, fromJson: LocationMaster._read_id, toJson: LocationMaster._write_id) required this.id, @JsonKey(required: true, fromJson: LocationMaster._read_parentLocationId, toJson: LocationMaster._write_parentLocationId) required this.parentLocationId}): super(name: name, id: id, parentLocationId: parentLocationId);
  

@override@JsonKey(required: true) final  String? name;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LocationMaster._read_id, toJson: LocationMaster._write_id) final  int id;
@override@JsonKey(required: true, fromJson: LocationMaster._read_parentLocationId, toJson: LocationMaster._write_parentLocationId) final  int? parentLocationId;

/// Create a copy of LocationMaster
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationMasterCopyWith<_LocationMaster> get copyWith => __$LocationMasterCopyWithImpl<_LocationMaster>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationMaster&&(identical(other.name, name) || other.name == name)&&(identical(other.id, id) || other.id == id)&&(identical(other.parentLocationId, parentLocationId) || other.parentLocationId == parentLocationId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,id,parentLocationId);
}

@override
String toString() {
    return 'LocationMaster(name: $name, id: $id, parentLocationId: $parentLocationId)';
}


}

/// @nodoc
abstract mixin class _$LocationMasterCopyWith<$Res> implements $LocationMasterCopyWith<$Res> {
  factory _$LocationMasterCopyWith(_LocationMaster value, $Res Function(_LocationMaster) _then) = __$LocationMasterCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true) String? name,@JsonKey(required: true, disallowNullValue: true, fromJson: LocationMaster._read_id, toJson: LocationMaster._write_id) int id,@JsonKey(required: true, fromJson: LocationMaster._read_parentLocationId, toJson: LocationMaster._write_parentLocationId) int? parentLocationId
});




}
/// @nodoc
class __$LocationMasterCopyWithImpl<$Res>
    implements _$LocationMasterCopyWith<$Res> {
  __$LocationMasterCopyWithImpl(this._self, this._then);

  final _LocationMaster _self;
  final $Res Function(_LocationMaster) _then;

/// Create a copy of LocationMaster
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? id = null,Object? parentLocationId = freezed,}) {
  return _then(_LocationMaster(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,parentLocationId: freezed == parentLocationId ? _self.parentLocationId : parentLocationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
