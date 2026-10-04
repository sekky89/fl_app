// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_product_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateProductRequest {

 String get productFamilyId; String get code; String get name; String get packageKind; String get unitLabel; int get quantityScale; bool get active;
/// Create a copy of CreateProductRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateProductRequestCopyWith<CreateProductRequest> get copyWith => _$CreateProductRequestCopyWithImpl<CreateProductRequest>(this as CreateProductRequest, _$identity);

  /// Serializes this CreateProductRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateProductRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateProductRequest&&(identical(other.productFamilyId, _this.productFamilyId) || other.productFamilyId == _this.productFamilyId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.packageKind, _this.packageKind) || other.packageKind == _this.packageKind)&&(identical(other.unitLabel, _this.unitLabel) || other.unitLabel == _this.unitLabel)&&(identical(other.quantityScale, _this.quantityScale) || other.quantityScale == _this.quantityScale)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateProductRequest;
  return Object.hash(runtimeType,_this.productFamilyId,_this.code,_this.name,_this.packageKind,_this.unitLabel,_this.quantityScale,_this.active);
}

@override
String toString() {
  final _this = this as CreateProductRequest;
  return 'CreateProductRequest(productFamilyId: ${_this.productFamilyId}, code: ${_this.code}, name: ${_this.name}, packageKind: ${_this.packageKind}, unitLabel: ${_this.unitLabel}, quantityScale: ${_this.quantityScale}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $CreateProductRequestCopyWith<$Res>  {
  factory $CreateProductRequestCopyWith(CreateProductRequest value, $Res Function(CreateProductRequest) _then) = _$CreateProductRequestCopyWithImpl;
@useResult
$Res call({
 String productFamilyId, String code, String name, String packageKind, String unitLabel, int quantityScale, bool active
});




}
/// @nodoc
class _$CreateProductRequestCopyWithImpl<$Res>
    implements $CreateProductRequestCopyWith<$Res> {
  _$CreateProductRequestCopyWithImpl(this._self, this._then);

  final CreateProductRequest _self;
  final $Res Function(CreateProductRequest) _then;

/// Create a copy of CreateProductRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productFamilyId = null,Object? code = null,Object? name = null,Object? packageKind = null,Object? unitLabel = null,Object? quantityScale = null,Object? active = null,}) {
  return _then(CreateProductRequest(
productFamilyId: null == productFamilyId ? _self.productFamilyId : productFamilyId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,packageKind: null == packageKind ? _self.packageKind : packageKind // ignore: cast_nullable_to_non_nullable
as String,unitLabel: null == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String,quantityScale: null == quantityScale ? _self.quantityScale : quantityScale // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateProductRequest].
extension CreateProductRequestPatterns on CreateProductRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateProductRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateProductRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateProductRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateProductRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateProductRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateProductRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productFamilyId,  String code,  String name,  String packageKind,  String unitLabel,  int quantityScale,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateProductRequest() when $default != null:
return $default(_that.productFamilyId,_that.code,_that.name,_that.packageKind,_that.unitLabel,_that.quantityScale,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productFamilyId,  String code,  String name,  String packageKind,  String unitLabel,  int quantityScale,  bool active)  $default,) {final _that = this;
switch (_that) {
case _CreateProductRequest():
return $default(_that.productFamilyId,_that.code,_that.name,_that.packageKind,_that.unitLabel,_that.quantityScale,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productFamilyId,  String code,  String name,  String packageKind,  String unitLabel,  int quantityScale,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _CreateProductRequest() when $default != null:
return $default(_that.productFamilyId,_that.code,_that.name,_that.packageKind,_that.unitLabel,_that.quantityScale,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateProductRequest implements CreateProductRequest {
  const _CreateProductRequest({required this.productFamilyId, required this.code, required this.name, required this.packageKind, required this.unitLabel, required this.quantityScale, required this.active});
  factory _CreateProductRequest.fromJson(Map<String, dynamic> json) => _$CreateProductRequestFromJson(json);

@override final  String productFamilyId;
@override final  String code;
@override final  String name;
@override final  String packageKind;
@override final  String unitLabel;
@override final  int quantityScale;
@override final  bool active;

/// Create a copy of CreateProductRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateProductRequestCopyWith<_CreateProductRequest> get copyWith => __$CreateProductRequestCopyWithImpl<_CreateProductRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateProductRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateProductRequest&&(identical(other.productFamilyId, productFamilyId) || other.productFamilyId == productFamilyId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.packageKind, packageKind) || other.packageKind == packageKind)&&(identical(other.unitLabel, unitLabel) || other.unitLabel == unitLabel)&&(identical(other.quantityScale, quantityScale) || other.quantityScale == quantityScale)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productFamilyId,code,name,packageKind,unitLabel,quantityScale,active);
}

@override
String toString() {
    return 'CreateProductRequest(productFamilyId: $productFamilyId, code: $code, name: $name, packageKind: $packageKind, unitLabel: $unitLabel, quantityScale: $quantityScale, active: $active)';
}


}

/// @nodoc
abstract mixin class _$CreateProductRequestCopyWith<$Res> implements $CreateProductRequestCopyWith<$Res> {
  factory _$CreateProductRequestCopyWith(_CreateProductRequest value, $Res Function(_CreateProductRequest) _then) = __$CreateProductRequestCopyWithImpl;
@override @useResult
$Res call({
 String productFamilyId, String code, String name, String packageKind, String unitLabel, int quantityScale, bool active
});




}
/// @nodoc
class __$CreateProductRequestCopyWithImpl<$Res>
    implements _$CreateProductRequestCopyWith<$Res> {
  __$CreateProductRequestCopyWithImpl(this._self, this._then);

  final _CreateProductRequest _self;
  final $Res Function(_CreateProductRequest) _then;

/// Create a copy of CreateProductRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productFamilyId = null,Object? code = null,Object? name = null,Object? packageKind = null,Object? unitLabel = null,Object? quantityScale = null,Object? active = null,}) {
  return _then(_CreateProductRequest(
productFamilyId: null == productFamilyId ? _self.productFamilyId : productFamilyId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,packageKind: null == packageKind ? _self.packageKind : packageKind // ignore: cast_nullable_to_non_nullable
as String,unitLabel: null == unitLabel ? _self.unitLabel : unitLabel // ignore: cast_nullable_to_non_nullable
as String,quantityScale: null == quantityScale ? _self.quantityScale : quantityScale // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
