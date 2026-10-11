// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_package.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemPackage {

 int get id; int get itemId; int get packageUnitId;/// Content quantity per package; fractional values are forbidden.
 int get packageQuantity; int get contentUnitId; String? get janCode; String? get itfCode; String? get gtin;
/// Create a copy of ItemPackage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemPackageCopyWith<ItemPackage> get copyWith => _$ItemPackageCopyWithImpl<ItemPackage>(this as ItemPackage, _$identity);

  /// Serializes this ItemPackage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ItemPackage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPackage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.packageUnitId, _this.packageUnitId) || other.packageUnitId == _this.packageUnitId)&&(identical(other.packageQuantity, _this.packageQuantity) || other.packageQuantity == _this.packageQuantity)&&(identical(other.contentUnitId, _this.contentUnitId) || other.contentUnitId == _this.contentUnitId)&&(identical(other.janCode, _this.janCode) || other.janCode == _this.janCode)&&(identical(other.itfCode, _this.itfCode) || other.itfCode == _this.itfCode)&&(identical(other.gtin, _this.gtin) || other.gtin == _this.gtin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ItemPackage;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.packageUnitId,_this.packageQuantity,_this.contentUnitId,_this.janCode,_this.itfCode,_this.gtin);
}

@override
String toString() {
  final _this = this as ItemPackage;
  return 'ItemPackage(id: ${_this.id}, itemId: ${_this.itemId}, packageUnitId: ${_this.packageUnitId}, packageQuantity: ${_this.packageQuantity}, contentUnitId: ${_this.contentUnitId}, janCode: ${_this.janCode}, itfCode: ${_this.itfCode}, gtin: ${_this.gtin})';
}


}

/// @nodoc
abstract mixin class $ItemPackageCopyWith<$Res>  {
  factory $ItemPackageCopyWith(ItemPackage value, $Res Function(ItemPackage) _then) = _$ItemPackageCopyWithImpl;
@useResult
$Res call({
 int id, int itemId, int packageUnitId, int packageQuantity, int contentUnitId, String? janCode, String? itfCode, String? gtin
});




}
/// @nodoc
class _$ItemPackageCopyWithImpl<$Res>
    implements $ItemPackageCopyWith<$Res> {
  _$ItemPackageCopyWithImpl(this._self, this._then);

  final ItemPackage _self;
  final $Res Function(ItemPackage) _then;

/// Create a copy of ItemPackage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? packageUnitId = null,Object? packageQuantity = null,Object? contentUnitId = null,Object? janCode = freezed,Object? itfCode = freezed,Object? gtin = freezed,}) {
  return _then(ItemPackage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as int,packageUnitId: null == packageUnitId ? _self.packageUnitId : packageUnitId // ignore: cast_nullable_to_non_nullable
as int,packageQuantity: null == packageQuantity ? _self.packageQuantity : packageQuantity // ignore: cast_nullable_to_non_nullable
as int,contentUnitId: null == contentUnitId ? _self.contentUnitId : contentUnitId // ignore: cast_nullable_to_non_nullable
as int,janCode: freezed == janCode ? _self.janCode : janCode // ignore: cast_nullable_to_non_nullable
as String?,itfCode: freezed == itfCode ? _self.itfCode : itfCode // ignore: cast_nullable_to_non_nullable
as String?,gtin: freezed == gtin ? _self.gtin : gtin // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemPackage].
extension ItemPackagePatterns on ItemPackage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemPackage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemPackage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemPackage value)  $default,){
final _that = this;
switch (_that) {
case _ItemPackage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemPackage value)?  $default,){
final _that = this;
switch (_that) {
case _ItemPackage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int itemId,  int packageUnitId,  int packageQuantity,  int contentUnitId,  String? janCode,  String? itfCode,  String? gtin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemPackage() when $default != null:
return $default(_that.id,_that.itemId,_that.packageUnitId,_that.packageQuantity,_that.contentUnitId,_that.janCode,_that.itfCode,_that.gtin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int itemId,  int packageUnitId,  int packageQuantity,  int contentUnitId,  String? janCode,  String? itfCode,  String? gtin)  $default,) {final _that = this;
switch (_that) {
case _ItemPackage():
return $default(_that.id,_that.itemId,_that.packageUnitId,_that.packageQuantity,_that.contentUnitId,_that.janCode,_that.itfCode,_that.gtin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int itemId,  int packageUnitId,  int packageQuantity,  int contentUnitId,  String? janCode,  String? itfCode,  String? gtin)?  $default,) {final _that = this;
switch (_that) {
case _ItemPackage() when $default != null:
return $default(_that.id,_that.itemId,_that.packageUnitId,_that.packageQuantity,_that.contentUnitId,_that.janCode,_that.itfCode,_that.gtin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemPackage implements ItemPackage {
  const _ItemPackage({required this.id, required this.itemId, required this.packageUnitId, required this.packageQuantity, required this.contentUnitId, required this.janCode, required this.itfCode, required this.gtin});
  factory _ItemPackage.fromJson(Map<String, dynamic> json) => _$ItemPackageFromJson(json);

@override final  int id;
@override final  int itemId;
@override final  int packageUnitId;
/// Content quantity per package; fractional values are forbidden.
@override final  int packageQuantity;
@override final  int contentUnitId;
@override final  String? janCode;
@override final  String? itfCode;
@override final  String? gtin;

/// Create a copy of ItemPackage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemPackageCopyWith<_ItemPackage> get copyWith => __$ItemPackageCopyWithImpl<_ItemPackage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemPackageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemPackage&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.packageUnitId, packageUnitId) || other.packageUnitId == packageUnitId)&&(identical(other.packageQuantity, packageQuantity) || other.packageQuantity == packageQuantity)&&(identical(other.contentUnitId, contentUnitId) || other.contentUnitId == contentUnitId)&&(identical(other.janCode, janCode) || other.janCode == janCode)&&(identical(other.itfCode, itfCode) || other.itfCode == itfCode)&&(identical(other.gtin, gtin) || other.gtin == gtin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,packageUnitId,packageQuantity,contentUnitId,janCode,itfCode,gtin);
}

@override
String toString() {
    return 'ItemPackage(id: $id, itemId: $itemId, packageUnitId: $packageUnitId, packageQuantity: $packageQuantity, contentUnitId: $contentUnitId, janCode: $janCode, itfCode: $itfCode, gtin: $gtin)';
}


}

/// @nodoc
abstract mixin class _$ItemPackageCopyWith<$Res> implements $ItemPackageCopyWith<$Res> {
  factory _$ItemPackageCopyWith(_ItemPackage value, $Res Function(_ItemPackage) _then) = __$ItemPackageCopyWithImpl;
@override @useResult
$Res call({
 int id, int itemId, int packageUnitId, int packageQuantity, int contentUnitId, String? janCode, String? itfCode, String? gtin
});




}
/// @nodoc
class __$ItemPackageCopyWithImpl<$Res>
    implements _$ItemPackageCopyWith<$Res> {
  __$ItemPackageCopyWithImpl(this._self, this._then);

  final _ItemPackage _self;
  final $Res Function(_ItemPackage) _then;

/// Create a copy of ItemPackage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? packageUnitId = null,Object? packageQuantity = null,Object? contentUnitId = null,Object? janCode = freezed,Object? itfCode = freezed,Object? gtin = freezed,}) {
  return _then(_ItemPackage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as int,packageUnitId: null == packageUnitId ? _self.packageUnitId : packageUnitId // ignore: cast_nullable_to_non_nullable
as int,packageQuantity: null == packageQuantity ? _self.packageQuantity : packageQuantity // ignore: cast_nullable_to_non_nullable
as int,contentUnitId: null == contentUnitId ? _self.contentUnitId : contentUnitId // ignore: cast_nullable_to_non_nullable
as int,janCode: freezed == janCode ? _self.janCode : janCode // ignore: cast_nullable_to_non_nullable
as String?,itfCode: freezed == itfCode ? _self.itfCode : itfCode // ignore: cast_nullable_to_non_nullable
as String?,gtin: freezed == gtin ? _self.gtin : gtin // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
