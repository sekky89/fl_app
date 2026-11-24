// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voucher_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VoucherDetail {


/// Create a copy of VoucherDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoucherDetailCopyWith<VoucherDetail> get copyWith => _$VoucherDetailCopyWithImpl<VoucherDetail>(this as VoucherDetail, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VoucherDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoucherDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.voucherId, _this.voucherId) || other.voucherId == _this.voucherId)&&(identical(other.itemVariantId, _this.itemVariantId) || other.itemVariantId == _this.itemVariantId)&&(identical(other.logisticsStockTypeId, _this.logisticsStockTypeId) || other.logisticsStockTypeId == _this.logisticsStockTypeId)&&(identical(other.packageQuantity, _this.packageQuantity) || other.packageQuantity == _this.packageQuantity)&&(identical(other.looseQuantity, _this.looseQuantity) || other.looseQuantity == _this.looseQuantity)&&(identical(other.unitsPerPackage, _this.unitsPerPackage) || other.unitsPerPackage == _this.unitsPerPackage)&&(identical(other.transactionLineNumber, _this.transactionLineNumber) || other.transactionLineNumber == _this.transactionLineNumber)&&(identical(other.unitWeight, _this.unitWeight) || other.unitWeight == _this.unitWeight));
}


@override
int get hashCode {
  final _this = this as VoucherDetail;
  return Object.hash(runtimeType,_this.id,_this.voucherId,_this.itemVariantId,_this.logisticsStockTypeId,_this.packageQuantity,_this.looseQuantity,_this.unitsPerPackage,_this.transactionLineNumber,_this.unitWeight);
}

@override
String toString() {
  final _this = this as VoucherDetail;
  return 'VoucherDetail(id: ${_this.id}, voucherId: ${_this.voucherId}, itemVariantId: ${_this.itemVariantId}, logisticsStockTypeId: ${_this.logisticsStockTypeId}, packageQuantity: ${_this.packageQuantity}, looseQuantity: ${_this.looseQuantity}, unitsPerPackage: ${_this.unitsPerPackage}, transactionLineNumber: ${_this.transactionLineNumber}, unitWeight: ${_this.unitWeight})';
}


}

/// @nodoc
abstract mixin class $VoucherDetailCopyWith<$Res>  {
  factory $VoucherDetailCopyWith(VoucherDetail value, $Res Function(VoucherDetail) _then) = _$VoucherDetailCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_id, toJson: VoucherDetail._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_voucherId, toJson: VoucherDetail._write_voucherId) int voucherId,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_itemVariantId, toJson: VoucherDetail._write_itemVariantId) int itemVariantId,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_logisticsStockTypeId, toJson: VoucherDetail._write_logisticsStockTypeId) int logisticsStockTypeId,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_packageQuantity, toJson: VoucherDetail._write_packageQuantity) int packageQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_looseQuantity, toJson: VoucherDetail._write_looseQuantity) int looseQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_unitsPerPackage, toJson: VoucherDetail._write_unitsPerPackage) int unitsPerPackage,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_transactionLineNumber, toJson: VoucherDetail._write_transactionLineNumber) int transactionLineNumber,@JsonKey(required: true) num? unitWeight
});




}
/// @nodoc
class _$VoucherDetailCopyWithImpl<$Res>
    implements $VoucherDetailCopyWith<$Res> {
  _$VoucherDetailCopyWithImpl(this._self, this._then);

  final VoucherDetail _self;
  final $Res Function(VoucherDetail) _then;

/// Create a copy of VoucherDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? voucherId = null,Object? itemVariantId = null,Object? logisticsStockTypeId = null,Object? packageQuantity = null,Object? looseQuantity = null,Object? unitsPerPackage = null,Object? transactionLineNumber = null,Object? unitWeight = freezed,}) {
  return _then(VoucherDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,logisticsStockTypeId: null == logisticsStockTypeId ? _self.logisticsStockTypeId : logisticsStockTypeId // ignore: cast_nullable_to_non_nullable
as int,packageQuantity: null == packageQuantity ? _self.packageQuantity : packageQuantity // ignore: cast_nullable_to_non_nullable
as int,looseQuantity: null == looseQuantity ? _self.looseQuantity : looseQuantity // ignore: cast_nullable_to_non_nullable
as int,unitsPerPackage: null == unitsPerPackage ? _self.unitsPerPackage : unitsPerPackage // ignore: cast_nullable_to_non_nullable
as int,transactionLineNumber: null == transactionLineNumber ? _self.transactionLineNumber : transactionLineNumber // ignore: cast_nullable_to_non_nullable
as int,unitWeight: freezed == unitWeight ? _self.unitWeight : unitWeight // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}

}


/// Adds pattern-matching-related methods to [VoucherDetail].
extension VoucherDetailPatterns on VoucherDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoucherDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoucherDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoucherDetail value)  $default,){
final _that = this;
switch (_that) {
case _VoucherDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoucherDetail value)?  $default,){
final _that = this;
switch (_that) {
case _VoucherDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_id, toJson: VoucherDetail._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_voucherId, toJson: VoucherDetail._write_voucherId)  int voucherId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_itemVariantId, toJson: VoucherDetail._write_itemVariantId)  int itemVariantId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_logisticsStockTypeId, toJson: VoucherDetail._write_logisticsStockTypeId)  int logisticsStockTypeId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_packageQuantity, toJson: VoucherDetail._write_packageQuantity)  int packageQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_looseQuantity, toJson: VoucherDetail._write_looseQuantity)  int looseQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_unitsPerPackage, toJson: VoucherDetail._write_unitsPerPackage)  int unitsPerPackage, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_transactionLineNumber, toJson: VoucherDetail._write_transactionLineNumber)  int transactionLineNumber, @JsonKey(required: true)  num? unitWeight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoucherDetail() when $default != null:
return $default(_that.id,_that.voucherId,_that.itemVariantId,_that.logisticsStockTypeId,_that.packageQuantity,_that.looseQuantity,_that.unitsPerPackage,_that.transactionLineNumber,_that.unitWeight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_id, toJson: VoucherDetail._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_voucherId, toJson: VoucherDetail._write_voucherId)  int voucherId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_itemVariantId, toJson: VoucherDetail._write_itemVariantId)  int itemVariantId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_logisticsStockTypeId, toJson: VoucherDetail._write_logisticsStockTypeId)  int logisticsStockTypeId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_packageQuantity, toJson: VoucherDetail._write_packageQuantity)  int packageQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_looseQuantity, toJson: VoucherDetail._write_looseQuantity)  int looseQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_unitsPerPackage, toJson: VoucherDetail._write_unitsPerPackage)  int unitsPerPackage, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_transactionLineNumber, toJson: VoucherDetail._write_transactionLineNumber)  int transactionLineNumber, @JsonKey(required: true)  num? unitWeight)  $default,) {final _that = this;
switch (_that) {
case _VoucherDetail():
return $default(_that.id,_that.voucherId,_that.itemVariantId,_that.logisticsStockTypeId,_that.packageQuantity,_that.looseQuantity,_that.unitsPerPackage,_that.transactionLineNumber,_that.unitWeight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_id, toJson: VoucherDetail._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_voucherId, toJson: VoucherDetail._write_voucherId)  int voucherId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_itemVariantId, toJson: VoucherDetail._write_itemVariantId)  int itemVariantId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_logisticsStockTypeId, toJson: VoucherDetail._write_logisticsStockTypeId)  int logisticsStockTypeId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_packageQuantity, toJson: VoucherDetail._write_packageQuantity)  int packageQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_looseQuantity, toJson: VoucherDetail._write_looseQuantity)  int looseQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_unitsPerPackage, toJson: VoucherDetail._write_unitsPerPackage)  int unitsPerPackage, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_transactionLineNumber, toJson: VoucherDetail._write_transactionLineNumber)  int transactionLineNumber, @JsonKey(required: true)  num? unitWeight)?  $default,) {final _that = this;
switch (_that) {
case _VoucherDetail() when $default != null:
return $default(_that.id,_that.voucherId,_that.itemVariantId,_that.logisticsStockTypeId,_that.packageQuantity,_that.looseQuantity,_that.unitsPerPackage,_that.transactionLineNumber,_that.unitWeight);case _:
  return null;

}
}

}

/// @nodoc


class _VoucherDetail extends VoucherDetail {
  const _VoucherDetail({@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_id, toJson: VoucherDetail._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_voucherId, toJson: VoucherDetail._write_voucherId) required this.voucherId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_itemVariantId, toJson: VoucherDetail._write_itemVariantId) required this.itemVariantId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_logisticsStockTypeId, toJson: VoucherDetail._write_logisticsStockTypeId) required this.logisticsStockTypeId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_packageQuantity, toJson: VoucherDetail._write_packageQuantity) required this.packageQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_looseQuantity, toJson: VoucherDetail._write_looseQuantity) required this.looseQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_unitsPerPackage, toJson: VoucherDetail._write_unitsPerPackage) required this.unitsPerPackage, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_transactionLineNumber, toJson: VoucherDetail._write_transactionLineNumber) required this.transactionLineNumber, @JsonKey(required: true) required this.unitWeight}): super(id: id, voucherId: voucherId, itemVariantId: itemVariantId, logisticsStockTypeId: logisticsStockTypeId, packageQuantity: packageQuantity, looseQuantity: looseQuantity, unitsPerPackage: unitsPerPackage, transactionLineNumber: transactionLineNumber, unitWeight: unitWeight);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_id, toJson: VoucherDetail._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_voucherId, toJson: VoucherDetail._write_voucherId) final  int voucherId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_itemVariantId, toJson: VoucherDetail._write_itemVariantId) final  int itemVariantId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_logisticsStockTypeId, toJson: VoucherDetail._write_logisticsStockTypeId) final  int logisticsStockTypeId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_packageQuantity, toJson: VoucherDetail._write_packageQuantity) final  int packageQuantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_looseQuantity, toJson: VoucherDetail._write_looseQuantity) final  int looseQuantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_unitsPerPackage, toJson: VoucherDetail._write_unitsPerPackage) final  int unitsPerPackage;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_transactionLineNumber, toJson: VoucherDetail._write_transactionLineNumber) final  int transactionLineNumber;
/// Planned unit weight; measurement unit and precision are deferred.
@override@JsonKey(required: true) final  num? unitWeight;

/// Create a copy of VoucherDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoucherDetailCopyWith<_VoucherDetail> get copyWith => __$VoucherDetailCopyWithImpl<_VoucherDetail>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoucherDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.voucherId, voucherId) || other.voucherId == voucherId)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId)&&(identical(other.logisticsStockTypeId, logisticsStockTypeId) || other.logisticsStockTypeId == logisticsStockTypeId)&&(identical(other.packageQuantity, packageQuantity) || other.packageQuantity == packageQuantity)&&(identical(other.looseQuantity, looseQuantity) || other.looseQuantity == looseQuantity)&&(identical(other.unitsPerPackage, unitsPerPackage) || other.unitsPerPackage == unitsPerPackage)&&(identical(other.transactionLineNumber, transactionLineNumber) || other.transactionLineNumber == transactionLineNumber)&&(identical(other.unitWeight, unitWeight) || other.unitWeight == unitWeight));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,voucherId,itemVariantId,logisticsStockTypeId,packageQuantity,looseQuantity,unitsPerPackage,transactionLineNumber,unitWeight);
}

@override
String toString() {
    return 'VoucherDetail(id: $id, voucherId: $voucherId, itemVariantId: $itemVariantId, logisticsStockTypeId: $logisticsStockTypeId, packageQuantity: $packageQuantity, looseQuantity: $looseQuantity, unitsPerPackage: $unitsPerPackage, transactionLineNumber: $transactionLineNumber, unitWeight: $unitWeight)';
}


}

/// @nodoc
abstract mixin class _$VoucherDetailCopyWith<$Res> implements $VoucherDetailCopyWith<$Res> {
  factory _$VoucherDetailCopyWith(_VoucherDetail value, $Res Function(_VoucherDetail) _then) = __$VoucherDetailCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_id, toJson: VoucherDetail._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_voucherId, toJson: VoucherDetail._write_voucherId) int voucherId,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_itemVariantId, toJson: VoucherDetail._write_itemVariantId) int itemVariantId,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_logisticsStockTypeId, toJson: VoucherDetail._write_logisticsStockTypeId) int logisticsStockTypeId,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_packageQuantity, toJson: VoucherDetail._write_packageQuantity) int packageQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_looseQuantity, toJson: VoucherDetail._write_looseQuantity) int looseQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_unitsPerPackage, toJson: VoucherDetail._write_unitsPerPackage) int unitsPerPackage,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherDetail._read_transactionLineNumber, toJson: VoucherDetail._write_transactionLineNumber) int transactionLineNumber,@JsonKey(required: true) num? unitWeight
});




}
/// @nodoc
class __$VoucherDetailCopyWithImpl<$Res>
    implements _$VoucherDetailCopyWith<$Res> {
  __$VoucherDetailCopyWithImpl(this._self, this._then);

  final _VoucherDetail _self;
  final $Res Function(_VoucherDetail) _then;

/// Create a copy of VoucherDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? voucherId = null,Object? itemVariantId = null,Object? logisticsStockTypeId = null,Object? packageQuantity = null,Object? looseQuantity = null,Object? unitsPerPackage = null,Object? transactionLineNumber = null,Object? unitWeight = freezed,}) {
  return _then(_VoucherDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,logisticsStockTypeId: null == logisticsStockTypeId ? _self.logisticsStockTypeId : logisticsStockTypeId // ignore: cast_nullable_to_non_nullable
as int,packageQuantity: null == packageQuantity ? _self.packageQuantity : packageQuantity // ignore: cast_nullable_to_non_nullable
as int,looseQuantity: null == looseQuantity ? _self.looseQuantity : looseQuantity // ignore: cast_nullable_to_non_nullable
as int,unitsPerPackage: null == unitsPerPackage ? _self.unitsPerPackage : unitsPerPackage // ignore: cast_nullable_to_non_nullable
as int,transactionLineNumber: null == transactionLineNumber ? _self.transactionLineNumber : transactionLineNumber // ignore: cast_nullable_to_non_nullable
as int,unitWeight: freezed == unitWeight ? _self.unitWeight : unitWeight // ignore: cast_nullable_to_non_nullable
as num?,
  ));
}


}

// dart format on
