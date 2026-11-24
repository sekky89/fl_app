// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_variant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ItemVariant {


/// Create a copy of ItemVariant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemVariantCopyWith<ItemVariant> get copyWith => _$ItemVariantCopyWithImpl<ItemVariant>(this as ItemVariant, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ItemVariant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemVariant&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemPackageId, _this.itemPackageId) || other.itemPackageId == _this.itemPackageId)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.specification, _this.specification) || other.specification == _this.specification));
}


@override
int get hashCode {
  final _this = this as ItemVariant;
  return Object.hash(runtimeType,_this.id,_this.itemPackageId,_this.origin,_this.specification);
}

@override
String toString() {
  final _this = this as ItemVariant;
  return 'ItemVariant(id: ${_this.id}, itemPackageId: ${_this.itemPackageId}, origin: ${_this.origin}, specification: ${_this.specification})';
}


}

/// @nodoc
abstract mixin class $ItemVariantCopyWith<$Res>  {
  factory $ItemVariantCopyWith(ItemVariant value, $Res Function(ItemVariant) _then) = _$ItemVariantCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_id, toJson: ItemVariant._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_itemPackageId, toJson: ItemVariant._write_itemPackageId) int itemPackageId,@JsonKey(required: true) String? origin,@JsonKey(required: true) String? specification
});




}
/// @nodoc
class _$ItemVariantCopyWithImpl<$Res>
    implements $ItemVariantCopyWith<$Res> {
  _$ItemVariantCopyWithImpl(this._self, this._then);

  final ItemVariant _self;
  final $Res Function(ItemVariant) _then;

/// Create a copy of ItemVariant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemPackageId = null,Object? origin = freezed,Object? specification = freezed,}) {
  return _then(ItemVariant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemPackageId: null == itemPackageId ? _self.itemPackageId : itemPackageId // ignore: cast_nullable_to_non_nullable
as int,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemVariant].
extension ItemVariantPatterns on ItemVariant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemVariant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemVariant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemVariant value)  $default,){
final _that = this;
switch (_that) {
case _ItemVariant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemVariant value)?  $default,){
final _that = this;
switch (_that) {
case _ItemVariant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_id, toJson: ItemVariant._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_itemPackageId, toJson: ItemVariant._write_itemPackageId)  int itemPackageId, @JsonKey(required: true)  String? origin, @JsonKey(required: true)  String? specification)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemVariant() when $default != null:
return $default(_that.id,_that.itemPackageId,_that.origin,_that.specification);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_id, toJson: ItemVariant._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_itemPackageId, toJson: ItemVariant._write_itemPackageId)  int itemPackageId, @JsonKey(required: true)  String? origin, @JsonKey(required: true)  String? specification)  $default,) {final _that = this;
switch (_that) {
case _ItemVariant():
return $default(_that.id,_that.itemPackageId,_that.origin,_that.specification);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_id, toJson: ItemVariant._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_itemPackageId, toJson: ItemVariant._write_itemPackageId)  int itemPackageId, @JsonKey(required: true)  String? origin, @JsonKey(required: true)  String? specification)?  $default,) {final _that = this;
switch (_that) {
case _ItemVariant() when $default != null:
return $default(_that.id,_that.itemPackageId,_that.origin,_that.specification);case _:
  return null;

}
}

}

/// @nodoc


class _ItemVariant extends ItemVariant {
  const _ItemVariant({@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_id, toJson: ItemVariant._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_itemPackageId, toJson: ItemVariant._write_itemPackageId) required this.itemPackageId, @JsonKey(required: true) required this.origin, @JsonKey(required: true) required this.specification}): super(id: id, itemPackageId: itemPackageId, origin: origin, specification: specification);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_id, toJson: ItemVariant._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_itemPackageId, toJson: ItemVariant._write_itemPackageId) final  int itemPackageId;
@override@JsonKey(required: true) final  String? origin;
@override@JsonKey(required: true) final  String? specification;

/// Create a copy of ItemVariant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemVariantCopyWith<_ItemVariant> get copyWith => __$ItemVariantCopyWithImpl<_ItemVariant>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemVariant&&(identical(other.id, id) || other.id == id)&&(identical(other.itemPackageId, itemPackageId) || other.itemPackageId == itemPackageId)&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.specification, specification) || other.specification == specification));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,itemPackageId,origin,specification);
}

@override
String toString() {
    return 'ItemVariant(id: $id, itemPackageId: $itemPackageId, origin: $origin, specification: $specification)';
}


}

/// @nodoc
abstract mixin class _$ItemVariantCopyWith<$Res> implements $ItemVariantCopyWith<$Res> {
  factory _$ItemVariantCopyWith(_ItemVariant value, $Res Function(_ItemVariant) _then) = __$ItemVariantCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_id, toJson: ItemVariant._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: ItemVariant._read_itemPackageId, toJson: ItemVariant._write_itemPackageId) int itemPackageId,@JsonKey(required: true) String? origin,@JsonKey(required: true) String? specification
});




}
/// @nodoc
class __$ItemVariantCopyWithImpl<$Res>
    implements _$ItemVariantCopyWith<$Res> {
  __$ItemVariantCopyWithImpl(this._self, this._then);

  final _ItemVariant _self;
  final $Res Function(_ItemVariant) _then;

/// Create a copy of ItemVariant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemPackageId = null,Object? origin = freezed,Object? specification = freezed,}) {
  return _then(_ItemVariant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemPackageId: null == itemPackageId ? _self.itemPackageId : itemPackageId // ignore: cast_nullable_to_non_nullable
as int,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
