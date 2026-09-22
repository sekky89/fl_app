// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_reference.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemReference {

 String get itemId; String get version; String get title;
/// Create a copy of ItemReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemReferenceCopyWith<ItemReference> get copyWith => _$ItemReferenceCopyWithImpl<ItemReference>(this as ItemReference, _$identity);

  /// Serializes this ItemReference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemReference;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemReference&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemReference;
  return Object.hash(runtimeType,_this.itemId,_this.version,_this.title);
}

@override
String toString() {
  final _this = this as ItemReference;
  return 'ItemReference(itemId: ${_this.itemId}, version: ${_this.version}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $ItemReferenceCopyWith<$Res>  {
  factory $ItemReferenceCopyWith(ItemReference value, $Res Function(ItemReference) _then) = _$ItemReferenceCopyWithImpl;
@useResult
$Res call({
 String itemId, String version, String title
});




}
/// @nodoc
class _$ItemReferenceCopyWithImpl<$Res>
    implements $ItemReferenceCopyWith<$Res> {
  _$ItemReferenceCopyWithImpl(this._self, this._then);

  final ItemReference _self;
  final $Res Function(ItemReference) _then;

/// Create a copy of ItemReference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? version = null,Object? title = null,}) {
  return _then(ItemReference(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemReference].
extension ItemReferencePatterns on ItemReference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemReference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemReference() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemReference value)  $default,){
final _that = this;
switch (_that) {
case _ItemReference():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemReference value)?  $default,){
final _that = this;
switch (_that) {
case _ItemReference() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String version,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemReference() when $default != null:
return $default(_that.itemId,_that.version,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String version,  String title)  $default,) {final _that = this;
switch (_that) {
case _ItemReference():
return $default(_that.itemId,_that.version,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String version,  String title)?  $default,) {final _that = this;
switch (_that) {
case _ItemReference() when $default != null:
return $default(_that.itemId,_that.version,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemReference implements ItemReference {
  const _ItemReference({required this.itemId, required this.version, required this.title});
  factory _ItemReference.fromJson(Map<String, dynamic> json) => _$ItemReferenceFromJson(json);

@override final  String itemId;
@override final  String version;
@override final  String title;

/// Create a copy of ItemReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemReferenceCopyWith<_ItemReference> get copyWith => __$ItemReferenceCopyWithImpl<_ItemReference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemReferenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemReference&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.version, version) || other.version == version)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,version,title);
}

@override
String toString() {
    return 'ItemReference(itemId: $itemId, version: $version, title: $title)';
}


}

/// @nodoc
abstract mixin class _$ItemReferenceCopyWith<$Res> implements $ItemReferenceCopyWith<$Res> {
  factory _$ItemReferenceCopyWith(_ItemReference value, $Res Function(_ItemReference) _then) = __$ItemReferenceCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String version, String title
});




}
/// @nodoc
class __$ItemReferenceCopyWithImpl<$Res>
    implements _$ItemReferenceCopyWith<$Res> {
  __$ItemReferenceCopyWithImpl(this._self, this._then);

  final _ItemReference _self;
  final $Res Function(_ItemReference) _then;

/// Create a copy of ItemReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? version = null,Object? title = null,}) {
  return _then(_ItemReference(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
