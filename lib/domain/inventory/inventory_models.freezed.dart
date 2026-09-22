// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryShelf {

 String get id; String get version; String get name; int get locationCount;
/// Create a copy of InventoryShelf
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryShelfCopyWith<InventoryShelf> get copyWith => _$InventoryShelfCopyWithImpl<InventoryShelf>(this as InventoryShelf, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryShelf;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryShelf&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.locationCount, _this.locationCount) || other.locationCount == _this.locationCount));
}


@override
int get hashCode {
  final _this = this as InventoryShelf;
  return Object.hash(runtimeType,_this.id,_this.version,_this.name,_this.locationCount);
}

@override
String toString() {
  final _this = this as InventoryShelf;
  return 'InventoryShelf(id: ${_this.id}, version: ${_this.version}, name: ${_this.name}, locationCount: ${_this.locationCount})';
}


}

/// @nodoc
abstract mixin class $InventoryShelfCopyWith<$Res>  {
  factory $InventoryShelfCopyWith(InventoryShelf value, $Res Function(InventoryShelf) _then) = _$InventoryShelfCopyWithImpl;
@useResult
$Res call({
 String id, String version, String name, int locationCount
});




}
/// @nodoc
class _$InventoryShelfCopyWithImpl<$Res>
    implements $InventoryShelfCopyWith<$Res> {
  _$InventoryShelfCopyWithImpl(this._self, this._then);

  final InventoryShelf _self;
  final $Res Function(InventoryShelf) _then;

/// Create a copy of InventoryShelf
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? version = null,Object? name = null,Object? locationCount = null,}) {
  return _then(InventoryShelf(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,locationCount: null == locationCount ? _self.locationCount : locationCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryShelf].
extension InventoryShelfPatterns on InventoryShelf {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryShelf value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryShelf() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryShelf value)  $default,){
final _that = this;
switch (_that) {
case _InventoryShelf():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryShelf value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryShelf() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String version,  String name,  int locationCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryShelf() when $default != null:
return $default(_that.id,_that.version,_that.name,_that.locationCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String version,  String name,  int locationCount)  $default,) {final _that = this;
switch (_that) {
case _InventoryShelf():
return $default(_that.id,_that.version,_that.name,_that.locationCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String version,  String name,  int locationCount)?  $default,) {final _that = this;
switch (_that) {
case _InventoryShelf() when $default != null:
return $default(_that.id,_that.version,_that.name,_that.locationCount);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryShelf extends InventoryShelf {
  const _InventoryShelf({required this.id, required this.version, required this.name, required this.locationCount}): super._();
  

@override final  String id;
@override final  String version;
@override final  String name;
@override final  int locationCount;

/// Create a copy of InventoryShelf
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryShelfCopyWith<_InventoryShelf> get copyWith => __$InventoryShelfCopyWithImpl<_InventoryShelf>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryShelf&&(identical(other.id, id) || other.id == id)&&(identical(other.version, version) || other.version == version)&&(identical(other.name, name) || other.name == name)&&(identical(other.locationCount, locationCount) || other.locationCount == locationCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,version,name,locationCount);
}

@override
String toString() {
    return 'InventoryShelf(id: $id, version: $version, name: $name, locationCount: $locationCount)';
}


}

/// @nodoc
abstract mixin class _$InventoryShelfCopyWith<$Res> implements $InventoryShelfCopyWith<$Res> {
  factory _$InventoryShelfCopyWith(_InventoryShelf value, $Res Function(_InventoryShelf) _then) = __$InventoryShelfCopyWithImpl;
@override @useResult
$Res call({
 String id, String version, String name, int locationCount
});




}
/// @nodoc
class __$InventoryShelfCopyWithImpl<$Res>
    implements _$InventoryShelfCopyWith<$Res> {
  __$InventoryShelfCopyWithImpl(this._self, this._then);

  final _InventoryShelf _self;
  final $Res Function(_InventoryShelf) _then;

/// Create a copy of InventoryShelf
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? version = null,Object? name = null,Object? locationCount = null,}) {
  return _then(_InventoryShelf(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,locationCount: null == locationCount ? _self.locationCount : locationCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$InventoryProduct {

 String get id; String get version; String get code; String get name; int get expectedQuantity; String get unit;
/// Create a copy of InventoryProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryProductCopyWith<InventoryProduct> get copyWith => _$InventoryProductCopyWithImpl<InventoryProduct>(this as InventoryProduct, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryProduct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryProduct&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.expectedQuantity, _this.expectedQuantity) || other.expectedQuantity == _this.expectedQuantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit));
}


@override
int get hashCode {
  final _this = this as InventoryProduct;
  return Object.hash(runtimeType,_this.id,_this.version,_this.code,_this.name,_this.expectedQuantity,_this.unit);
}

@override
String toString() {
  final _this = this as InventoryProduct;
  return 'InventoryProduct(id: ${_this.id}, version: ${_this.version}, code: ${_this.code}, name: ${_this.name}, expectedQuantity: ${_this.expectedQuantity}, unit: ${_this.unit})';
}


}

/// @nodoc
abstract mixin class $InventoryProductCopyWith<$Res>  {
  factory $InventoryProductCopyWith(InventoryProduct value, $Res Function(InventoryProduct) _then) = _$InventoryProductCopyWithImpl;
@useResult
$Res call({
 String id, String version, String code, String name, int expectedQuantity, String unit
});




}
/// @nodoc
class _$InventoryProductCopyWithImpl<$Res>
    implements $InventoryProductCopyWith<$Res> {
  _$InventoryProductCopyWithImpl(this._self, this._then);

  final InventoryProduct _self;
  final $Res Function(InventoryProduct) _then;

/// Create a copy of InventoryProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? version = null,Object? code = null,Object? name = null,Object? expectedQuantity = null,Object? unit = null,}) {
  return _then(InventoryProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expectedQuantity: null == expectedQuantity ? _self.expectedQuantity : expectedQuantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryProduct].
extension InventoryProductPatterns on InventoryProduct {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryProduct() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryProduct value)  $default,){
final _that = this;
switch (_that) {
case _InventoryProduct():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryProduct value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryProduct() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String version,  String code,  String name,  int expectedQuantity,  String unit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryProduct() when $default != null:
return $default(_that.id,_that.version,_that.code,_that.name,_that.expectedQuantity,_that.unit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String version,  String code,  String name,  int expectedQuantity,  String unit)  $default,) {final _that = this;
switch (_that) {
case _InventoryProduct():
return $default(_that.id,_that.version,_that.code,_that.name,_that.expectedQuantity,_that.unit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String version,  String code,  String name,  int expectedQuantity,  String unit)?  $default,) {final _that = this;
switch (_that) {
case _InventoryProduct() when $default != null:
return $default(_that.id,_that.version,_that.code,_that.name,_that.expectedQuantity,_that.unit);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryProduct extends InventoryProduct {
  const _InventoryProduct({required this.id, required this.version, required this.code, required this.name, required this.expectedQuantity, required this.unit}): super._();
  

@override final  String id;
@override final  String version;
@override final  String code;
@override final  String name;
@override final  int expectedQuantity;
@override final  String unit;

/// Create a copy of InventoryProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryProductCopyWith<_InventoryProduct> get copyWith => __$InventoryProductCopyWithImpl<_InventoryProduct>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.version, version) || other.version == version)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.expectedQuantity, expectedQuantity) || other.expectedQuantity == expectedQuantity)&&(identical(other.unit, unit) || other.unit == unit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,version,code,name,expectedQuantity,unit);
}

@override
String toString() {
    return 'InventoryProduct(id: $id, version: $version, code: $code, name: $name, expectedQuantity: $expectedQuantity, unit: $unit)';
}


}

/// @nodoc
abstract mixin class _$InventoryProductCopyWith<$Res> implements $InventoryProductCopyWith<$Res> {
  factory _$InventoryProductCopyWith(_InventoryProduct value, $Res Function(_InventoryProduct) _then) = __$InventoryProductCopyWithImpl;
@override @useResult
$Res call({
 String id, String version, String code, String name, int expectedQuantity, String unit
});




}
/// @nodoc
class __$InventoryProductCopyWithImpl<$Res>
    implements _$InventoryProductCopyWith<$Res> {
  __$InventoryProductCopyWithImpl(this._self, this._then);

  final _InventoryProduct _self;
  final $Res Function(_InventoryProduct) _then;

/// Create a copy of InventoryProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? version = null,Object? code = null,Object? name = null,Object? expectedQuantity = null,Object? unit = null,}) {
  return _then(_InventoryProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,expectedQuantity: null == expectedQuantity ? _self.expectedQuantity : expectedQuantity // ignore: cast_nullable_to_non_nullable
as int,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$InventoryScanResult {

 String get eventId; String get productCode;
/// Create a copy of InventoryScanResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryScanResultCopyWith<InventoryScanResult> get copyWith => _$InventoryScanResultCopyWithImpl<InventoryScanResult>(this as InventoryScanResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryScanResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryScanResult&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.productCode, _this.productCode) || other.productCode == _this.productCode));
}


@override
int get hashCode {
  final _this = this as InventoryScanResult;
  return Object.hash(runtimeType,_this.eventId,_this.productCode);
}

@override
String toString() {
  final _this = this as InventoryScanResult;
  return 'InventoryScanResult(eventId: ${_this.eventId}, productCode: ${_this.productCode})';
}


}

/// @nodoc
abstract mixin class $InventoryScanResultCopyWith<$Res>  {
  factory $InventoryScanResultCopyWith(InventoryScanResult value, $Res Function(InventoryScanResult) _then) = _$InventoryScanResultCopyWithImpl;
@useResult
$Res call({
 String eventId, String productCode
});




}
/// @nodoc
class _$InventoryScanResultCopyWithImpl<$Res>
    implements $InventoryScanResultCopyWith<$Res> {
  _$InventoryScanResultCopyWithImpl(this._self, this._then);

  final InventoryScanResult _self;
  final $Res Function(InventoryScanResult) _then;

/// Create a copy of InventoryScanResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? productCode = null,}) {
  return _then(InventoryScanResult(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,productCode: null == productCode ? _self.productCode : productCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryScanResult].
extension InventoryScanResultPatterns on InventoryScanResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryScanResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryScanResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryScanResult value)  $default,){
final _that = this;
switch (_that) {
case _InventoryScanResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryScanResult value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryScanResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String productCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryScanResult() when $default != null:
return $default(_that.eventId,_that.productCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String productCode)  $default,) {final _that = this;
switch (_that) {
case _InventoryScanResult():
return $default(_that.eventId,_that.productCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String productCode)?  $default,) {final _that = this;
switch (_that) {
case _InventoryScanResult() when $default != null:
return $default(_that.eventId,_that.productCode);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryScanResult implements InventoryScanResult {
  const _InventoryScanResult({required this.eventId, required this.productCode});
  

@override final  String eventId;
@override final  String productCode;

/// Create a copy of InventoryScanResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryScanResultCopyWith<_InventoryScanResult> get copyWith => __$InventoryScanResultCopyWithImpl<_InventoryScanResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryScanResult&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.productCode, productCode) || other.productCode == productCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,productCode);
}

@override
String toString() {
    return 'InventoryScanResult(eventId: $eventId, productCode: $productCode)';
}


}

/// @nodoc
abstract mixin class _$InventoryScanResultCopyWith<$Res> implements $InventoryScanResultCopyWith<$Res> {
  factory _$InventoryScanResultCopyWith(_InventoryScanResult value, $Res Function(_InventoryScanResult) _then) = __$InventoryScanResultCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String productCode
});




}
/// @nodoc
class __$InventoryScanResultCopyWithImpl<$Res>
    implements _$InventoryScanResultCopyWith<$Res> {
  __$InventoryScanResultCopyWithImpl(this._self, this._then);

  final _InventoryScanResult _self;
  final $Res Function(_InventoryScanResult) _then;

/// Create a copy of InventoryScanResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? productCode = null,}) {
  return _then(_InventoryScanResult(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,productCode: null == productCode ? _self.productCode : productCode // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$InventoryCountLine {

 InventoryProduct get product; int? get countedQuantity;
/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryCountLineCopyWith<InventoryCountLine> get copyWith => _$InventoryCountLineCopyWithImpl<InventoryCountLine>(this as InventoryCountLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryCountLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryCountLine&&(identical(other.product, _this.product) || other.product == _this.product)&&(identical(other.countedQuantity, _this.countedQuantity) || other.countedQuantity == _this.countedQuantity));
}


@override
int get hashCode {
  final _this = this as InventoryCountLine;
  return Object.hash(runtimeType,_this.product,_this.countedQuantity);
}

@override
String toString() {
  final _this = this as InventoryCountLine;
  return 'InventoryCountLine(product: ${_this.product}, countedQuantity: ${_this.countedQuantity})';
}


}

/// @nodoc
abstract mixin class $InventoryCountLineCopyWith<$Res>  {
  factory $InventoryCountLineCopyWith(InventoryCountLine value, $Res Function(InventoryCountLine) _then) = _$InventoryCountLineCopyWithImpl;
@useResult
$Res call({
 InventoryProduct product, int? countedQuantity
});


$InventoryProductCopyWith<$Res> get product;

}
/// @nodoc
class _$InventoryCountLineCopyWithImpl<$Res>
    implements $InventoryCountLineCopyWith<$Res> {
  _$InventoryCountLineCopyWithImpl(this._self, this._then);

  final InventoryCountLine _self;
  final $Res Function(InventoryCountLine) _then;

/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = null,Object? countedQuantity = freezed,}) {
  return _then(InventoryCountLine(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as InventoryProduct,countedQuantity: freezed == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryProductCopyWith<$Res> get product {
  
  return $InventoryProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [InventoryCountLine].
extension InventoryCountLinePatterns on InventoryCountLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryCountLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryCountLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryCountLine value)  $default,){
final _that = this;
switch (_that) {
case _InventoryCountLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryCountLine value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryCountLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventoryProduct product,  int? countedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryCountLine() when $default != null:
return $default(_that.product,_that.countedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventoryProduct product,  int? countedQuantity)  $default,) {final _that = this;
switch (_that) {
case _InventoryCountLine():
return $default(_that.product,_that.countedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventoryProduct product,  int? countedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _InventoryCountLine() when $default != null:
return $default(_that.product,_that.countedQuantity);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryCountLine extends InventoryCountLine {
  const _InventoryCountLine({required this.product, this.countedQuantity}): super._();
  

@override final  InventoryProduct product;
@override final  int? countedQuantity;

/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryCountLineCopyWith<_InventoryCountLine> get copyWith => __$InventoryCountLineCopyWithImpl<_InventoryCountLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryCountLine&&(identical(other.product, product) || other.product == product)&&(identical(other.countedQuantity, countedQuantity) || other.countedQuantity == countedQuantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product,countedQuantity);
}

@override
String toString() {
    return 'InventoryCountLine(product: $product, countedQuantity: $countedQuantity)';
}


}

/// @nodoc
abstract mixin class _$InventoryCountLineCopyWith<$Res> implements $InventoryCountLineCopyWith<$Res> {
  factory _$InventoryCountLineCopyWith(_InventoryCountLine value, $Res Function(_InventoryCountLine) _then) = __$InventoryCountLineCopyWithImpl;
@override @useResult
$Res call({
 InventoryProduct product, int? countedQuantity
});


@override $InventoryProductCopyWith<$Res> get product;

}
/// @nodoc
class __$InventoryCountLineCopyWithImpl<$Res>
    implements _$InventoryCountLineCopyWith<$Res> {
  __$InventoryCountLineCopyWithImpl(this._self, this._then);

  final _InventoryCountLine _self;
  final $Res Function(_InventoryCountLine) _then;

/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = null,Object? countedQuantity = freezed,}) {
  return _then(_InventoryCountLine(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as InventoryProduct,countedQuantity: freezed == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of InventoryCountLine
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryProductCopyWith<$Res> get product {
  
  return $InventoryProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

/// @nodoc
mixin _$InventorySubmissionLine {

 String get productId; String get expectedVersion; int get quantity;
/// Create a copy of InventorySubmissionLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventorySubmissionLineCopyWith<InventorySubmissionLine> get copyWith => _$InventorySubmissionLineCopyWithImpl<InventorySubmissionLine>(this as InventorySubmissionLine, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventorySubmissionLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventorySubmissionLine&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.expectedVersion, _this.expectedVersion) || other.expectedVersion == _this.expectedVersion)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as InventorySubmissionLine;
  return Object.hash(runtimeType,_this.productId,_this.expectedVersion,_this.quantity);
}

@override
String toString() {
  final _this = this as InventorySubmissionLine;
  return 'InventorySubmissionLine(productId: ${_this.productId}, expectedVersion: ${_this.expectedVersion}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $InventorySubmissionLineCopyWith<$Res>  {
  factory $InventorySubmissionLineCopyWith(InventorySubmissionLine value, $Res Function(InventorySubmissionLine) _then) = _$InventorySubmissionLineCopyWithImpl;
@useResult
$Res call({
 String productId, String expectedVersion, int quantity
});




}
/// @nodoc
class _$InventorySubmissionLineCopyWithImpl<$Res>
    implements $InventorySubmissionLineCopyWith<$Res> {
  _$InventorySubmissionLineCopyWithImpl(this._self, this._then);

  final InventorySubmissionLine _self;
  final $Res Function(InventorySubmissionLine) _then;

/// Create a copy of InventorySubmissionLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? expectedVersion = null,Object? quantity = null,}) {
  return _then(InventorySubmissionLine(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InventorySubmissionLine].
extension InventorySubmissionLinePatterns on InventorySubmissionLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventorySubmissionLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventorySubmissionLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventorySubmissionLine value)  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventorySubmissionLine value)?  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String expectedVersion,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventorySubmissionLine() when $default != null:
return $default(_that.productId,_that.expectedVersion,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String expectedVersion,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionLine():
return $default(_that.productId,_that.expectedVersion,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String expectedVersion,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionLine() when $default != null:
return $default(_that.productId,_that.expectedVersion,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _InventorySubmissionLine implements InventorySubmissionLine {
  const _InventorySubmissionLine({required this.productId, required this.expectedVersion, required this.quantity});
  

@override final  String productId;
@override final  String expectedVersion;
@override final  int quantity;

/// Create a copy of InventorySubmissionLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventorySubmissionLineCopyWith<_InventorySubmissionLine> get copyWith => __$InventorySubmissionLineCopyWithImpl<_InventorySubmissionLine>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventorySubmissionLine&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.expectedVersion, expectedVersion) || other.expectedVersion == expectedVersion)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,productId,expectedVersion,quantity);
}

@override
String toString() {
    return 'InventorySubmissionLine(productId: $productId, expectedVersion: $expectedVersion, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$InventorySubmissionLineCopyWith<$Res> implements $InventorySubmissionLineCopyWith<$Res> {
  factory _$InventorySubmissionLineCopyWith(_InventorySubmissionLine value, $Res Function(_InventorySubmissionLine) _then) = __$InventorySubmissionLineCopyWithImpl;
@override @useResult
$Res call({
 String productId, String expectedVersion, int quantity
});




}
/// @nodoc
class __$InventorySubmissionLineCopyWithImpl<$Res>
    implements _$InventorySubmissionLineCopyWith<$Res> {
  __$InventorySubmissionLineCopyWithImpl(this._self, this._then);

  final _InventorySubmissionLine _self;
  final $Res Function(_InventorySubmissionLine) _then;

/// Create a copy of InventorySubmissionLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? expectedVersion = null,Object? quantity = null,}) {
  return _then(_InventorySubmissionLine(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$InventorySubmissionRequest {

 String get operationId; String get shelfId;
/// Create a copy of InventorySubmissionRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventorySubmissionRequestCopyWith<InventorySubmissionRequest> get copyWith => _$InventorySubmissionRequestCopyWithImpl<InventorySubmissionRequest>(this as InventorySubmissionRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventorySubmissionRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventorySubmissionRequest&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.operationId, _this.operationId) || other.operationId == _this.operationId)&&(identical(other.shelfId, _this.shelfId) || other.shelfId == _this.shelfId));
}


@override
int get hashCode {
  final _this = this as InventorySubmissionRequest;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.lines),_this.operationId,_this.shelfId);
}

@override
String toString() {
  final _this = this as InventorySubmissionRequest;
  return 'InventorySubmissionRequest(lines: ${_this.lines}, operationId: ${_this.operationId}, shelfId: ${_this.shelfId})';
}


}

/// @nodoc
abstract mixin class $InventorySubmissionRequestCopyWith<$Res>  {
  factory $InventorySubmissionRequestCopyWith(InventorySubmissionRequest value, $Res Function(InventorySubmissionRequest) _then) = _$InventorySubmissionRequestCopyWithImpl;
@useResult
$Res call({
 String operationId, String shelfId, List<InventorySubmissionLine> lines
});




}
/// @nodoc
class _$InventorySubmissionRequestCopyWithImpl<$Res>
    implements $InventorySubmissionRequestCopyWith<$Res> {
  _$InventorySubmissionRequestCopyWithImpl(this._self, this._then);

  final InventorySubmissionRequest _self;
  final $Res Function(InventorySubmissionRequest) _then;

/// Create a copy of InventorySubmissionRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operationId = null,Object? shelfId = null,Object? lines = null,}) {
  return _then(InventorySubmissionRequest(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,shelfId: null == shelfId ? _self.shelfId : shelfId // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventorySubmissionLine>,
  ));
}

}


/// Adds pattern-matching-related methods to [InventorySubmissionRequest].
extension InventorySubmissionRequestPatterns on InventorySubmissionRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventorySubmissionRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventorySubmissionRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventorySubmissionRequest value)  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventorySubmissionRequest value)?  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String operationId,  String shelfId,  List<InventorySubmissionLine> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventorySubmissionRequest() when $default != null:
return $default(_that.operationId,_that.shelfId,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String operationId,  String shelfId,  List<InventorySubmissionLine> lines)  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionRequest():
return $default(_that.operationId,_that.shelfId,_that.lines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String operationId,  String shelfId,  List<InventorySubmissionLine> lines)?  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionRequest() when $default != null:
return $default(_that.operationId,_that.shelfId,_that.lines);case _:
  return null;

}
}

}

/// @nodoc


class _InventorySubmissionRequest extends InventorySubmissionRequest {
   _InventorySubmissionRequest({required this.operationId, required this.shelfId, required  List<InventorySubmissionLine> lines}): super._(lines: lines);
  

@override final  String operationId;
@override final  String shelfId;

/// Create a copy of InventorySubmissionRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventorySubmissionRequestCopyWith<_InventorySubmissionRequest> get copyWith => __$InventorySubmissionRequestCopyWithImpl<_InventorySubmissionRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventorySubmissionRequest&&(identical(other.operationId, operationId) || other.operationId == operationId)&&(identical(other.shelfId, shelfId) || other.shelfId == shelfId)&&const DeepCollectionEquality().equals(other.lines, lines));
}


@override
int get hashCode {
    return Object.hash(runtimeType,operationId,shelfId,const DeepCollectionEquality().hash(lines));
}

@override
String toString() {
    return 'InventorySubmissionRequest(operationId: $operationId, shelfId: $shelfId, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$InventorySubmissionRequestCopyWith<$Res> implements $InventorySubmissionRequestCopyWith<$Res> {
  factory _$InventorySubmissionRequestCopyWith(_InventorySubmissionRequest value, $Res Function(_InventorySubmissionRequest) _then) = __$InventorySubmissionRequestCopyWithImpl;
@override @useResult
$Res call({
 String operationId, String shelfId, List<InventorySubmissionLine> lines
});




}
/// @nodoc
class __$InventorySubmissionRequestCopyWithImpl<$Res>
    implements _$InventorySubmissionRequestCopyWith<$Res> {
  __$InventorySubmissionRequestCopyWithImpl(this._self, this._then);

  final _InventorySubmissionRequest _self;
  final $Res Function(_InventorySubmissionRequest) _then;

/// Create a copy of InventorySubmissionRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operationId = null,Object? shelfId = null,Object? lines = null,}) {
  return _then(_InventorySubmissionRequest(
operationId: null == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as String,shelfId: null == shelfId ? _self.shelfId : shelfId // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventorySubmissionLine>,
  ));
}


}

/// @nodoc
mixin _$InventorySubmissionReceipt {

 String get submissionId;
/// Create a copy of InventorySubmissionReceipt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventorySubmissionReceiptCopyWith<InventorySubmissionReceipt> get copyWith => _$InventorySubmissionReceiptCopyWithImpl<InventorySubmissionReceipt>(this as InventorySubmissionReceipt, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventorySubmissionReceipt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventorySubmissionReceipt&&(identical(other.submissionId, _this.submissionId) || other.submissionId == _this.submissionId));
}


@override
int get hashCode {
  final _this = this as InventorySubmissionReceipt;
  return Object.hash(runtimeType,_this.submissionId);
}

@override
String toString() {
  final _this = this as InventorySubmissionReceipt;
  return 'InventorySubmissionReceipt(submissionId: ${_this.submissionId})';
}


}

/// @nodoc
abstract mixin class $InventorySubmissionReceiptCopyWith<$Res>  {
  factory $InventorySubmissionReceiptCopyWith(InventorySubmissionReceipt value, $Res Function(InventorySubmissionReceipt) _then) = _$InventorySubmissionReceiptCopyWithImpl;
@useResult
$Res call({
 String submissionId
});




}
/// @nodoc
class _$InventorySubmissionReceiptCopyWithImpl<$Res>
    implements $InventorySubmissionReceiptCopyWith<$Res> {
  _$InventorySubmissionReceiptCopyWithImpl(this._self, this._then);

  final InventorySubmissionReceipt _self;
  final $Res Function(InventorySubmissionReceipt) _then;

/// Create a copy of InventorySubmissionReceipt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? submissionId = null,}) {
  return _then(InventorySubmissionReceipt(
submissionId: null == submissionId ? _self.submissionId : submissionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InventorySubmissionReceipt].
extension InventorySubmissionReceiptPatterns on InventorySubmissionReceipt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventorySubmissionReceipt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventorySubmissionReceipt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventorySubmissionReceipt value)  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionReceipt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventorySubmissionReceipt value)?  $default,){
final _that = this;
switch (_that) {
case _InventorySubmissionReceipt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String submissionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventorySubmissionReceipt() when $default != null:
return $default(_that.submissionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String submissionId)  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionReceipt():
return $default(_that.submissionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String submissionId)?  $default,) {final _that = this;
switch (_that) {
case _InventorySubmissionReceipt() when $default != null:
return $default(_that.submissionId);case _:
  return null;

}
}

}

/// @nodoc


class _InventorySubmissionReceipt implements InventorySubmissionReceipt {
  const _InventorySubmissionReceipt({required this.submissionId});
  

@override final  String submissionId;

/// Create a copy of InventorySubmissionReceipt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventorySubmissionReceiptCopyWith<_InventorySubmissionReceipt> get copyWith => __$InventorySubmissionReceiptCopyWithImpl<_InventorySubmissionReceipt>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventorySubmissionReceipt&&(identical(other.submissionId, submissionId) || other.submissionId == submissionId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,submissionId);
}

@override
String toString() {
    return 'InventorySubmissionReceipt(submissionId: $submissionId)';
}


}

/// @nodoc
abstract mixin class _$InventorySubmissionReceiptCopyWith<$Res> implements $InventorySubmissionReceiptCopyWith<$Res> {
  factory _$InventorySubmissionReceiptCopyWith(_InventorySubmissionReceipt value, $Res Function(_InventorySubmissionReceipt) _then) = __$InventorySubmissionReceiptCopyWithImpl;
@override @useResult
$Res call({
 String submissionId
});




}
/// @nodoc
class __$InventorySubmissionReceiptCopyWithImpl<$Res>
    implements _$InventorySubmissionReceiptCopyWith<$Res> {
  __$InventorySubmissionReceiptCopyWithImpl(this._self, this._then);

  final _InventorySubmissionReceipt _self;
  final $Res Function(_InventorySubmissionReceipt) _then;

/// Create a copy of InventorySubmissionReceipt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? submissionId = null,}) {
  return _then(_InventorySubmissionReceipt(
submissionId: null == submissionId ? _self.submissionId : submissionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
