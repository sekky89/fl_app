// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_count.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryCount {


/// Create a copy of InventoryCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryCountCopyWith<InventoryCount> get copyWith => _$InventoryCountCopyWithImpl<InventoryCount>(this as InventoryCount, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryCount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryCount&&(identical(other.inventoryCountId, _this.inventoryCountId) || other.inventoryCountId == _this.inventoryCountId)&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId)&&(identical(other.baselineQuantity, _this.baselineQuantity) || other.baselineQuantity == _this.baselineQuantity)&&(identical(other.countedQuantity, _this.countedQuantity) || other.countedQuantity == _this.countedQuantity)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.approvedAt, _this.approvedAt) || other.approvedAt == _this.approvedAt));
}


@override
int get hashCode {
  final _this = this as InventoryCount;
  return Object.hash(runtimeType,_this.inventoryCountId,_this.stockBalanceId,_this.baselineQuantity,_this.countedQuantity,_this.version,_this.approvedAt);
}

@override
String toString() {
  final _this = this as InventoryCount;
  return 'InventoryCount(inventoryCountId: ${_this.inventoryCountId}, stockBalanceId: ${_this.stockBalanceId}, baselineQuantity: ${_this.baselineQuantity}, countedQuantity: ${_this.countedQuantity}, version: ${_this.version}, approvedAt: ${_this.approvedAt})';
}


}

/// @nodoc
abstract mixin class $InventoryCountCopyWith<$Res>  {
  factory $InventoryCountCopyWith(InventoryCount value, $Res Function(InventoryCount) _then) = _$InventoryCountCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_inventoryCountId, toJson: InventoryCount._write_inventoryCountId) int inventoryCountId,@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_stockBalanceId, toJson: InventoryCount._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_baselineQuantity, toJson: InventoryCount._write_baselineQuantity) int baselineQuantity,@JsonKey(required: true, fromJson: InventoryCount._read_countedQuantity, toJson: InventoryCount._write_countedQuantity) int? countedQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_version, toJson: InventoryCount._write_version) int version,@JsonKey(required: true, fromJson: InventoryCount._read_approvedAt, toJson: InventoryCount._write_approvedAt) DateTime? approvedAt
});




}
/// @nodoc
class _$InventoryCountCopyWithImpl<$Res>
    implements $InventoryCountCopyWith<$Res> {
  _$InventoryCountCopyWithImpl(this._self, this._then);

  final InventoryCount _self;
  final $Res Function(InventoryCount) _then;

/// Create a copy of InventoryCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inventoryCountId = null,Object? stockBalanceId = null,Object? baselineQuantity = null,Object? countedQuantity = freezed,Object? version = null,Object? approvedAt = freezed,}) {
  return _then(InventoryCount(
inventoryCountId: null == inventoryCountId ? _self.inventoryCountId : inventoryCountId // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,baselineQuantity: null == baselineQuantity ? _self.baselineQuantity : baselineQuantity // ignore: cast_nullable_to_non_nullable
as int,countedQuantity: freezed == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as int?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryCount].
extension InventoryCountPatterns on InventoryCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryCount value)  $default,){
final _that = this;
switch (_that) {
case _InventoryCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryCount value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_inventoryCountId, toJson: InventoryCount._write_inventoryCountId)  int inventoryCountId, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_stockBalanceId, toJson: InventoryCount._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_baselineQuantity, toJson: InventoryCount._write_baselineQuantity)  int baselineQuantity, @JsonKey(required: true, fromJson: InventoryCount._read_countedQuantity, toJson: InventoryCount._write_countedQuantity)  int? countedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_version, toJson: InventoryCount._write_version)  int version, @JsonKey(required: true, fromJson: InventoryCount._read_approvedAt, toJson: InventoryCount._write_approvedAt)  DateTime? approvedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryCount() when $default != null:
return $default(_that.inventoryCountId,_that.stockBalanceId,_that.baselineQuantity,_that.countedQuantity,_that.version,_that.approvedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_inventoryCountId, toJson: InventoryCount._write_inventoryCountId)  int inventoryCountId, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_stockBalanceId, toJson: InventoryCount._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_baselineQuantity, toJson: InventoryCount._write_baselineQuantity)  int baselineQuantity, @JsonKey(required: true, fromJson: InventoryCount._read_countedQuantity, toJson: InventoryCount._write_countedQuantity)  int? countedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_version, toJson: InventoryCount._write_version)  int version, @JsonKey(required: true, fromJson: InventoryCount._read_approvedAt, toJson: InventoryCount._write_approvedAt)  DateTime? approvedAt)  $default,) {final _that = this;
switch (_that) {
case _InventoryCount():
return $default(_that.inventoryCountId,_that.stockBalanceId,_that.baselineQuantity,_that.countedQuantity,_that.version,_that.approvedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_inventoryCountId, toJson: InventoryCount._write_inventoryCountId)  int inventoryCountId, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_stockBalanceId, toJson: InventoryCount._write_stockBalanceId)  int stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_baselineQuantity, toJson: InventoryCount._write_baselineQuantity)  int baselineQuantity, @JsonKey(required: true, fromJson: InventoryCount._read_countedQuantity, toJson: InventoryCount._write_countedQuantity)  int? countedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_version, toJson: InventoryCount._write_version)  int version, @JsonKey(required: true, fromJson: InventoryCount._read_approvedAt, toJson: InventoryCount._write_approvedAt)  DateTime? approvedAt)?  $default,) {final _that = this;
switch (_that) {
case _InventoryCount() when $default != null:
return $default(_that.inventoryCountId,_that.stockBalanceId,_that.baselineQuantity,_that.countedQuantity,_that.version,_that.approvedAt);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryCount extends InventoryCount {
  const _InventoryCount({@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_inventoryCountId, toJson: InventoryCount._write_inventoryCountId) required this.inventoryCountId, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_stockBalanceId, toJson: InventoryCount._write_stockBalanceId) required this.stockBalanceId, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_baselineQuantity, toJson: InventoryCount._write_baselineQuantity) required this.baselineQuantity, @JsonKey(required: true, fromJson: InventoryCount._read_countedQuantity, toJson: InventoryCount._write_countedQuantity) required this.countedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_version, toJson: InventoryCount._write_version) required this.version, @JsonKey(required: true, fromJson: InventoryCount._read_approvedAt, toJson: InventoryCount._write_approvedAt) required this.approvedAt}): super(inventoryCountId: inventoryCountId, stockBalanceId: stockBalanceId, baselineQuantity: baselineQuantity, countedQuantity: countedQuantity, version: version, approvedAt: approvedAt);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_inventoryCountId, toJson: InventoryCount._write_inventoryCountId) final  int inventoryCountId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_stockBalanceId, toJson: InventoryCount._write_stockBalanceId) final  int stockBalanceId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_baselineQuantity, toJson: InventoryCount._write_baselineQuantity) final  int baselineQuantity;
@override@JsonKey(required: true, fromJson: InventoryCount._read_countedQuantity, toJson: InventoryCount._write_countedQuantity) final  int? countedQuantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_version, toJson: InventoryCount._write_version) final  int version;
@override@JsonKey(required: true, fromJson: InventoryCount._read_approvedAt, toJson: InventoryCount._write_approvedAt) final  DateTime? approvedAt;

/// Create a copy of InventoryCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryCountCopyWith<_InventoryCount> get copyWith => __$InventoryCountCopyWithImpl<_InventoryCount>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryCount&&(identical(other.inventoryCountId, inventoryCountId) || other.inventoryCountId == inventoryCountId)&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId)&&(identical(other.baselineQuantity, baselineQuantity) || other.baselineQuantity == baselineQuantity)&&(identical(other.countedQuantity, countedQuantity) || other.countedQuantity == countedQuantity)&&(identical(other.version, version) || other.version == version)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,inventoryCountId,stockBalanceId,baselineQuantity,countedQuantity,version,approvedAt);
}

@override
String toString() {
    return 'InventoryCount(inventoryCountId: $inventoryCountId, stockBalanceId: $stockBalanceId, baselineQuantity: $baselineQuantity, countedQuantity: $countedQuantity, version: $version, approvedAt: $approvedAt)';
}


}

/// @nodoc
abstract mixin class _$InventoryCountCopyWith<$Res> implements $InventoryCountCopyWith<$Res> {
  factory _$InventoryCountCopyWith(_InventoryCount value, $Res Function(_InventoryCount) _then) = __$InventoryCountCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_inventoryCountId, toJson: InventoryCount._write_inventoryCountId) int inventoryCountId,@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_stockBalanceId, toJson: InventoryCount._write_stockBalanceId) int stockBalanceId,@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_baselineQuantity, toJson: InventoryCount._write_baselineQuantity) int baselineQuantity,@JsonKey(required: true, fromJson: InventoryCount._read_countedQuantity, toJson: InventoryCount._write_countedQuantity) int? countedQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: InventoryCount._read_version, toJson: InventoryCount._write_version) int version,@JsonKey(required: true, fromJson: InventoryCount._read_approvedAt, toJson: InventoryCount._write_approvedAt) DateTime? approvedAt
});




}
/// @nodoc
class __$InventoryCountCopyWithImpl<$Res>
    implements _$InventoryCountCopyWith<$Res> {
  __$InventoryCountCopyWithImpl(this._self, this._then);

  final _InventoryCount _self;
  final $Res Function(_InventoryCount) _then;

/// Create a copy of InventoryCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inventoryCountId = null,Object? stockBalanceId = null,Object? baselineQuantity = null,Object? countedQuantity = freezed,Object? version = null,Object? approvedAt = freezed,}) {
  return _then(_InventoryCount(
inventoryCountId: null == inventoryCountId ? _self.inventoryCountId : inventoryCountId // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,baselineQuantity: null == baselineQuantity ? _self.baselineQuantity : baselineQuantity // ignore: cast_nullable_to_non_nullable
as int,countedQuantity: freezed == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as int?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
