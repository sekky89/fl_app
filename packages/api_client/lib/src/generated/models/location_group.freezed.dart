// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationGroup {


/// Create a copy of LocationGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationGroupCopyWith<LocationGroup> get copyWith => _$LocationGroupCopyWithImpl<LocationGroup>(this as LocationGroup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocationGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationGroup&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as LocationGroup;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as LocationGroup;
  return 'LocationGroup(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $LocationGroupCopyWith<$Res>  {
  factory $LocationGroupCopyWith(LocationGroup value, $Res Function(LocationGroup) _then) = _$LocationGroupCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LocationGroup._read_id, toJson: LocationGroup._write_id) int id
});




}
/// @nodoc
class _$LocationGroupCopyWithImpl<$Res>
    implements $LocationGroupCopyWith<$Res> {
  _$LocationGroupCopyWithImpl(this._self, this._then);

  final LocationGroup _self;
  final $Res Function(LocationGroup) _then;

/// Create a copy of LocationGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(LocationGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationGroup].
extension LocationGroupPatterns on LocationGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationGroup value)  $default,){
final _that = this;
switch (_that) {
case _LocationGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationGroup value)?  $default,){
final _that = this;
switch (_that) {
case _LocationGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LocationGroup._read_id, toJson: LocationGroup._write_id)  int id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationGroup() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LocationGroup._read_id, toJson: LocationGroup._write_id)  int id)  $default,) {final _that = this;
switch (_that) {
case _LocationGroup():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LocationGroup._read_id, toJson: LocationGroup._write_id)  int id)?  $default,) {final _that = this;
switch (_that) {
case _LocationGroup() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _LocationGroup extends LocationGroup {
  const _LocationGroup({@JsonKey(required: true, disallowNullValue: true, fromJson: LocationGroup._read_id, toJson: LocationGroup._write_id) required this.id}): super(id: id);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: LocationGroup._read_id, toJson: LocationGroup._write_id) final  int id;

/// Create a copy of LocationGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationGroupCopyWith<_LocationGroup> get copyWith => __$LocationGroupCopyWithImpl<_LocationGroup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationGroup&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'LocationGroup(id: $id)';
}


}

/// @nodoc
abstract mixin class _$LocationGroupCopyWith<$Res> implements $LocationGroupCopyWith<$Res> {
  factory _$LocationGroupCopyWith(_LocationGroup value, $Res Function(_LocationGroup) _then) = __$LocationGroupCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LocationGroup._read_id, toJson: LocationGroup._write_id) int id
});




}
/// @nodoc
class __$LocationGroupCopyWithImpl<$Res>
    implements _$LocationGroupCopyWith<$Res> {
  __$LocationGroupCopyWithImpl(this._self, this._then);

  final _LocationGroup _self;
  final $Res Function(_LocationGroup) _then;

/// Create a copy of LocationGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_LocationGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
