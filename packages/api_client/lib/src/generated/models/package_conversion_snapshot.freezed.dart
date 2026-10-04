// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'package_conversion_snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PackageConversionSnapshot {

 String get parentProductId; String get childProductId; int get containedChildAtomsPerParentUnit; int get parentQuantityScale;
/// Create a copy of PackageConversionSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PackageConversionSnapshotCopyWith<PackageConversionSnapshot> get copyWith => _$PackageConversionSnapshotCopyWithImpl<PackageConversionSnapshot>(this as PackageConversionSnapshot, _$identity);

  /// Serializes this PackageConversionSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PackageConversionSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PackageConversionSnapshot&&(identical(other.parentProductId, _this.parentProductId) || other.parentProductId == _this.parentProductId)&&(identical(other.childProductId, _this.childProductId) || other.childProductId == _this.childProductId)&&(identical(other.containedChildAtomsPerParentUnit, _this.containedChildAtomsPerParentUnit) || other.containedChildAtomsPerParentUnit == _this.containedChildAtomsPerParentUnit)&&(identical(other.parentQuantityScale, _this.parentQuantityScale) || other.parentQuantityScale == _this.parentQuantityScale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PackageConversionSnapshot;
  return Object.hash(runtimeType,_this.parentProductId,_this.childProductId,_this.containedChildAtomsPerParentUnit,_this.parentQuantityScale);
}

@override
String toString() {
  final _this = this as PackageConversionSnapshot;
  return 'PackageConversionSnapshot(parentProductId: ${_this.parentProductId}, childProductId: ${_this.childProductId}, containedChildAtomsPerParentUnit: ${_this.containedChildAtomsPerParentUnit}, parentQuantityScale: ${_this.parentQuantityScale})';
}


}

/// @nodoc
abstract mixin class $PackageConversionSnapshotCopyWith<$Res>  {
  factory $PackageConversionSnapshotCopyWith(PackageConversionSnapshot value, $Res Function(PackageConversionSnapshot) _then) = _$PackageConversionSnapshotCopyWithImpl;
@useResult
$Res call({
 String parentProductId, String childProductId, int containedChildAtomsPerParentUnit, int parentQuantityScale
});




}
/// @nodoc
class _$PackageConversionSnapshotCopyWithImpl<$Res>
    implements $PackageConversionSnapshotCopyWith<$Res> {
  _$PackageConversionSnapshotCopyWithImpl(this._self, this._then);

  final PackageConversionSnapshot _self;
  final $Res Function(PackageConversionSnapshot) _then;

/// Create a copy of PackageConversionSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parentProductId = null,Object? childProductId = null,Object? containedChildAtomsPerParentUnit = null,Object? parentQuantityScale = null,}) {
  return _then(PackageConversionSnapshot(
parentProductId: null == parentProductId ? _self.parentProductId : parentProductId // ignore: cast_nullable_to_non_nullable
as String,childProductId: null == childProductId ? _self.childProductId : childProductId // ignore: cast_nullable_to_non_nullable
as String,containedChildAtomsPerParentUnit: null == containedChildAtomsPerParentUnit ? _self.containedChildAtomsPerParentUnit : containedChildAtomsPerParentUnit // ignore: cast_nullable_to_non_nullable
as int,parentQuantityScale: null == parentQuantityScale ? _self.parentQuantityScale : parentQuantityScale // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PackageConversionSnapshot].
extension PackageConversionSnapshotPatterns on PackageConversionSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PackageConversionSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PackageConversionSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PackageConversionSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _PackageConversionSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PackageConversionSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _PackageConversionSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String parentProductId,  String childProductId,  int containedChildAtomsPerParentUnit,  int parentQuantityScale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PackageConversionSnapshot() when $default != null:
return $default(_that.parentProductId,_that.childProductId,_that.containedChildAtomsPerParentUnit,_that.parentQuantityScale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String parentProductId,  String childProductId,  int containedChildAtomsPerParentUnit,  int parentQuantityScale)  $default,) {final _that = this;
switch (_that) {
case _PackageConversionSnapshot():
return $default(_that.parentProductId,_that.childProductId,_that.containedChildAtomsPerParentUnit,_that.parentQuantityScale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String parentProductId,  String childProductId,  int containedChildAtomsPerParentUnit,  int parentQuantityScale)?  $default,) {final _that = this;
switch (_that) {
case _PackageConversionSnapshot() when $default != null:
return $default(_that.parentProductId,_that.childProductId,_that.containedChildAtomsPerParentUnit,_that.parentQuantityScale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PackageConversionSnapshot implements PackageConversionSnapshot {
  const _PackageConversionSnapshot({required this.parentProductId, required this.childProductId, required this.containedChildAtomsPerParentUnit, required this.parentQuantityScale});
  factory _PackageConversionSnapshot.fromJson(Map<String, dynamic> json) => _$PackageConversionSnapshotFromJson(json);

@override final  String parentProductId;
@override final  String childProductId;
@override final  int containedChildAtomsPerParentUnit;
@override final  int parentQuantityScale;

/// Create a copy of PackageConversionSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PackageConversionSnapshotCopyWith<_PackageConversionSnapshot> get copyWith => __$PackageConversionSnapshotCopyWithImpl<_PackageConversionSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PackageConversionSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PackageConversionSnapshot&&(identical(other.parentProductId, parentProductId) || other.parentProductId == parentProductId)&&(identical(other.childProductId, childProductId) || other.childProductId == childProductId)&&(identical(other.containedChildAtomsPerParentUnit, containedChildAtomsPerParentUnit) || other.containedChildAtomsPerParentUnit == containedChildAtomsPerParentUnit)&&(identical(other.parentQuantityScale, parentQuantityScale) || other.parentQuantityScale == parentQuantityScale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,parentProductId,childProductId,containedChildAtomsPerParentUnit,parentQuantityScale);
}

@override
String toString() {
    return 'PackageConversionSnapshot(parentProductId: $parentProductId, childProductId: $childProductId, containedChildAtomsPerParentUnit: $containedChildAtomsPerParentUnit, parentQuantityScale: $parentQuantityScale)';
}


}

/// @nodoc
abstract mixin class _$PackageConversionSnapshotCopyWith<$Res> implements $PackageConversionSnapshotCopyWith<$Res> {
  factory _$PackageConversionSnapshotCopyWith(_PackageConversionSnapshot value, $Res Function(_PackageConversionSnapshot) _then) = __$PackageConversionSnapshotCopyWithImpl;
@override @useResult
$Res call({
 String parentProductId, String childProductId, int containedChildAtomsPerParentUnit, int parentQuantityScale
});




}
/// @nodoc
class __$PackageConversionSnapshotCopyWithImpl<$Res>
    implements _$PackageConversionSnapshotCopyWith<$Res> {
  __$PackageConversionSnapshotCopyWithImpl(this._self, this._then);

  final _PackageConversionSnapshot _self;
  final $Res Function(_PackageConversionSnapshot) _then;

/// Create a copy of PackageConversionSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parentProductId = null,Object? childProductId = null,Object? containedChildAtomsPerParentUnit = null,Object? parentQuantityScale = null,}) {
  return _then(_PackageConversionSnapshot(
parentProductId: null == parentProductId ? _self.parentProductId : parentProductId // ignore: cast_nullable_to_non_nullable
as String,childProductId: null == childProductId ? _self.childProductId : childProductId // ignore: cast_nullable_to_non_nullable
as String,containedChildAtomsPerParentUnit: null == containedChildAtomsPerParentUnit ? _self.containedChildAtomsPerParentUnit : containedChildAtomsPerParentUnit // ignore: cast_nullable_to_non_nullable
as int,parentQuantityScale: null == parentQuantityScale ? _self.parentQuantityScale : parentQuantityScale // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
