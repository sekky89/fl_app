// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_item_variant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsItemVariant {


/// Create a copy of LogisticsItemVariant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsItemVariantCopyWith<LogisticsItemVariant> get copyWith => _$LogisticsItemVariantCopyWithImpl<LogisticsItemVariant>(this as LogisticsItemVariant, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsItemVariant;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsItemVariant&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemCode, _this.itemCode) || other.itemCode == _this.itemCode)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.specification, _this.specification) || other.specification == _this.specification)&&(identical(other.packageQuantity, _this.packageQuantity) || other.packageQuantity == _this.packageQuantity));
}


@override
int get hashCode {
  final _this = this as LogisticsItemVariant;
  return Object.hash(runtimeType,_this.id,_this.itemCode,_this.origin,_this.specification,_this.packageQuantity);
}

@override
String toString() {
  final _this = this as LogisticsItemVariant;
  return 'LogisticsItemVariant(id: ${_this.id}, itemCode: ${_this.itemCode}, origin: ${_this.origin}, specification: ${_this.specification}, packageQuantity: ${_this.packageQuantity})';
}


}

/// @nodoc
abstract mixin class $LogisticsItemVariantCopyWith<$Res>  {
  factory $LogisticsItemVariantCopyWith(LogisticsItemVariant value, $Res Function(LogisticsItemVariant) _then) = _$LogisticsItemVariantCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_id, toJson: LogisticsItemVariant._write_id) int id,@JsonKey(required: true, disallowNullValue: true) String itemCode,@JsonKey(required: true) String? origin,@JsonKey(required: true) String? specification,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_packageQuantity, toJson: LogisticsItemVariant._write_packageQuantity) int packageQuantity
});




}
/// @nodoc
class _$LogisticsItemVariantCopyWithImpl<$Res>
    implements $LogisticsItemVariantCopyWith<$Res> {
  _$LogisticsItemVariantCopyWithImpl(this._self, this._then);

  final LogisticsItemVariant _self;
  final $Res Function(LogisticsItemVariant) _then;

/// Create a copy of LogisticsItemVariant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemCode = null,Object? origin = freezed,Object? specification = freezed,Object? packageQuantity = null,}) {
  return _then(LogisticsItemVariant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,packageQuantity: null == packageQuantity ? _self.packageQuantity : packageQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsItemVariant].
extension LogisticsItemVariantPatterns on LogisticsItemVariant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsItemVariant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsItemVariant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsItemVariant value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsItemVariant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsItemVariant value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsItemVariant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_id, toJson: LogisticsItemVariant._write_id)  int id, @JsonKey(required: true, disallowNullValue: true)  String itemCode, @JsonKey(required: true)  String? origin, @JsonKey(required: true)  String? specification, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_packageQuantity, toJson: LogisticsItemVariant._write_packageQuantity)  int packageQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsItemVariant() when $default != null:
return $default(_that.id,_that.itemCode,_that.origin,_that.specification,_that.packageQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_id, toJson: LogisticsItemVariant._write_id)  int id, @JsonKey(required: true, disallowNullValue: true)  String itemCode, @JsonKey(required: true)  String? origin, @JsonKey(required: true)  String? specification, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_packageQuantity, toJson: LogisticsItemVariant._write_packageQuantity)  int packageQuantity)  $default,) {final _that = this;
switch (_that) {
case _LogisticsItemVariant():
return $default(_that.id,_that.itemCode,_that.origin,_that.specification,_that.packageQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_id, toJson: LogisticsItemVariant._write_id)  int id, @JsonKey(required: true, disallowNullValue: true)  String itemCode, @JsonKey(required: true)  String? origin, @JsonKey(required: true)  String? specification, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_packageQuantity, toJson: LogisticsItemVariant._write_packageQuantity)  int packageQuantity)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsItemVariant() when $default != null:
return $default(_that.id,_that.itemCode,_that.origin,_that.specification,_that.packageQuantity);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsItemVariant extends LogisticsItemVariant {
  const _LogisticsItemVariant({@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_id, toJson: LogisticsItemVariant._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true) required this.itemCode, @JsonKey(required: true) required this.origin, @JsonKey(required: true) required this.specification, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_packageQuantity, toJson: LogisticsItemVariant._write_packageQuantity) required this.packageQuantity}): super(id: id, itemCode: itemCode, origin: origin, specification: specification, packageQuantity: packageQuantity);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_id, toJson: LogisticsItemVariant._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true) final  String itemCode;
@override@JsonKey(required: true) final  String? origin;
@override@JsonKey(required: true) final  String? specification;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_packageQuantity, toJson: LogisticsItemVariant._write_packageQuantity) final  int packageQuantity;

/// Create a copy of LogisticsItemVariant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsItemVariantCopyWith<_LogisticsItemVariant> get copyWith => __$LogisticsItemVariantCopyWithImpl<_LogisticsItemVariant>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsItemVariant&&(identical(other.id, id) || other.id == id)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.specification, specification) || other.specification == specification)&&(identical(other.packageQuantity, packageQuantity) || other.packageQuantity == packageQuantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,itemCode,origin,specification,packageQuantity);
}

@override
String toString() {
    return 'LogisticsItemVariant(id: $id, itemCode: $itemCode, origin: $origin, specification: $specification, packageQuantity: $packageQuantity)';
}


}

/// @nodoc
abstract mixin class _$LogisticsItemVariantCopyWith<$Res> implements $LogisticsItemVariantCopyWith<$Res> {
  factory _$LogisticsItemVariantCopyWith(_LogisticsItemVariant value, $Res Function(_LogisticsItemVariant) _then) = __$LogisticsItemVariantCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_id, toJson: LogisticsItemVariant._write_id) int id,@JsonKey(required: true, disallowNullValue: true) String itemCode,@JsonKey(required: true) String? origin,@JsonKey(required: true) String? specification,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsItemVariant._read_packageQuantity, toJson: LogisticsItemVariant._write_packageQuantity) int packageQuantity
});




}
/// @nodoc
class __$LogisticsItemVariantCopyWithImpl<$Res>
    implements _$LogisticsItemVariantCopyWith<$Res> {
  __$LogisticsItemVariantCopyWithImpl(this._self, this._then);

  final _LogisticsItemVariant _self;
  final $Res Function(_LogisticsItemVariant) _then;

/// Create a copy of LogisticsItemVariant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemCode = null,Object? origin = freezed,Object? specification = freezed,Object? packageQuantity = null,}) {
  return _then(_LogisticsItemVariant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,packageQuantity: null == packageQuantity ? _self.packageQuantity : packageQuantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
