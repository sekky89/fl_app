// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_candidate.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsCandidate {


/// Create a copy of LogisticsCandidate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsCandidateCopyWith<LogisticsCandidate> get copyWith => _$LogisticsCandidateCopyWithImpl<LogisticsCandidate>(this as LogisticsCandidate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsCandidate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsCandidate&&(identical(other.voucherDetailId, _this.voucherDetailId) || other.voucherDetailId == _this.voucherDetailId)&&(identical(other.voucherId, _this.voucherId) || other.voucherId == _this.voucherId)&&(identical(other.transactionId, _this.transactionId) || other.transactionId == _this.transactionId)&&(identical(other.voucherNumber, _this.voucherNumber) || other.voucherNumber == _this.voucherNumber)&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&(identical(other.itemVariantId, _this.itemVariantId) || other.itemVariantId == _this.itemVariantId)&&(identical(other.itemCode, _this.itemCode) || other.itemCode == _this.itemCode)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.specification, _this.specification) || other.specification == _this.specification)&&(identical(other.packageQuantity, _this.packageQuantity) || other.packageQuantity == _this.packageQuantity)&&(identical(other.looseQuantity, _this.looseQuantity) || other.looseQuantity == _this.looseQuantity)&&(identical(other.unitsPerPackage, _this.unitsPerPackage) || other.unitsPerPackage == _this.unitsPerPackage)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.logisticsStockTypeCode, _this.logisticsStockTypeCode) || other.logisticsStockTypeCode == _this.logisticsStockTypeCode)&&(identical(other.deliveryFromOfficeId, _this.deliveryFromOfficeId) || other.deliveryFromOfficeId == _this.deliveryFromOfficeId)&&(identical(other.deliveryToOfficeId, _this.deliveryToOfficeId) || other.deliveryToOfficeId == _this.deliveryToOfficeId)&&(identical(other.finalDeliveryToOfficeId, _this.finalDeliveryToOfficeId) || other.finalDeliveryToOfficeId == _this.finalDeliveryToOfficeId)&&(identical(other.workOrderId, _this.workOrderId) || other.workOrderId == _this.workOrderId));
}


@override
int get hashCode {
  final _this = this as LogisticsCandidate;
  return Object.hash(runtimeType,_this.voucherDetailId,_this.voucherId,_this.transactionId,_this.voucherNumber,_this.voucherType,_this.itemVariantId,_this.itemCode,_this.origin,_this.specification,_this.packageQuantity,_this.looseQuantity,_this.unitsPerPackage,_this.quantity,_this.logisticsStockTypeCode,_this.deliveryFromOfficeId,_this.deliveryToOfficeId,_this.finalDeliveryToOfficeId,_this.workOrderId);
}

@override
String toString() {
  final _this = this as LogisticsCandidate;
  return 'LogisticsCandidate(voucherDetailId: ${_this.voucherDetailId}, voucherId: ${_this.voucherId}, transactionId: ${_this.transactionId}, voucherNumber: ${_this.voucherNumber}, voucherType: ${_this.voucherType}, itemVariantId: ${_this.itemVariantId}, itemCode: ${_this.itemCode}, origin: ${_this.origin}, specification: ${_this.specification}, packageQuantity: ${_this.packageQuantity}, looseQuantity: ${_this.looseQuantity}, unitsPerPackage: ${_this.unitsPerPackage}, quantity: ${_this.quantity}, logisticsStockTypeCode: ${_this.logisticsStockTypeCode}, deliveryFromOfficeId: ${_this.deliveryFromOfficeId}, deliveryToOfficeId: ${_this.deliveryToOfficeId}, finalDeliveryToOfficeId: ${_this.finalDeliveryToOfficeId}, workOrderId: ${_this.workOrderId})';
}


}

/// @nodoc
abstract mixin class $LogisticsCandidateCopyWith<$Res>  {
  factory $LogisticsCandidateCopyWith(LogisticsCandidate value, $Res Function(LogisticsCandidate) _then) = _$LogisticsCandidateCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherDetailId, toJson: LogisticsCandidate._write_voucherDetailId) int voucherDetailId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherId, toJson: LogisticsCandidate._write_voucherId) int voucherId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_transactionId, toJson: LogisticsCandidate._write_transactionId) int transactionId,@JsonKey(required: true, disallowNullValue: true) String voucherNumber,@JsonKey(required: true, disallowNullValue: true) String voucherType,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_itemVariantId, toJson: LogisticsCandidate._write_itemVariantId) int itemVariantId,@JsonKey(required: true, disallowNullValue: true) String itemCode,@JsonKey(required: true) String? origin,@JsonKey(required: true) String? specification,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_packageQuantity, toJson: LogisticsCandidate._write_packageQuantity) int packageQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_looseQuantity, toJson: LogisticsCandidate._write_looseQuantity) int looseQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_unitsPerPackage, toJson: LogisticsCandidate._write_unitsPerPackage) int unitsPerPackage,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_quantity, toJson: LogisticsCandidate._write_quantity) int quantity,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_logisticsStockTypeCode, toJson: LogisticsCandidate._write_logisticsStockTypeCode) LogisticsCandidateLogisticsStockTypeCode logisticsStockTypeCode,@JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryFromOfficeId, toJson: LogisticsCandidate._write_deliveryFromOfficeId) int? deliveryFromOfficeId,@JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryToOfficeId, toJson: LogisticsCandidate._write_deliveryToOfficeId) int? deliveryToOfficeId,@JsonKey(required: true, fromJson: LogisticsCandidate._read_finalDeliveryToOfficeId, toJson: LogisticsCandidate._write_finalDeliveryToOfficeId) int? finalDeliveryToOfficeId,@JsonKey(required: true, fromJson: LogisticsCandidate._read_workOrderId, toJson: LogisticsCandidate._write_workOrderId) int? workOrderId
});




}
/// @nodoc
class _$LogisticsCandidateCopyWithImpl<$Res>
    implements $LogisticsCandidateCopyWith<$Res> {
  _$LogisticsCandidateCopyWithImpl(this._self, this._then);

  final LogisticsCandidate _self;
  final $Res Function(LogisticsCandidate) _then;

/// Create a copy of LogisticsCandidate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherDetailId = null,Object? voucherId = null,Object? transactionId = null,Object? voucherNumber = null,Object? voucherType = null,Object? itemVariantId = null,Object? itemCode = null,Object? origin = freezed,Object? specification = freezed,Object? packageQuantity = null,Object? looseQuantity = null,Object? unitsPerPackage = null,Object? quantity = null,Object? logisticsStockTypeCode = null,Object? deliveryFromOfficeId = freezed,Object? deliveryToOfficeId = freezed,Object? finalDeliveryToOfficeId = freezed,Object? workOrderId = freezed,}) {
  return _then(LogisticsCandidate(
voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as int,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as int,voucherNumber: null == voucherNumber ? _self.voucherNumber : voucherNumber // ignore: cast_nullable_to_non_nullable
as String,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,packageQuantity: null == packageQuantity ? _self.packageQuantity : packageQuantity // ignore: cast_nullable_to_non_nullable
as int,looseQuantity: null == looseQuantity ? _self.looseQuantity : looseQuantity // ignore: cast_nullable_to_non_nullable
as int,unitsPerPackage: null == unitsPerPackage ? _self.unitsPerPackage : unitsPerPackage // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,logisticsStockTypeCode: null == logisticsStockTypeCode ? _self.logisticsStockTypeCode : logisticsStockTypeCode // ignore: cast_nullable_to_non_nullable
as LogisticsCandidateLogisticsStockTypeCode,deliveryFromOfficeId: freezed == deliveryFromOfficeId ? _self.deliveryFromOfficeId : deliveryFromOfficeId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,finalDeliveryToOfficeId: freezed == finalDeliveryToOfficeId ? _self.finalDeliveryToOfficeId : finalDeliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,workOrderId: freezed == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsCandidate].
extension LogisticsCandidatePatterns on LogisticsCandidate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsCandidate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsCandidate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsCandidate value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsCandidate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsCandidate value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsCandidate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherDetailId, toJson: LogisticsCandidate._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherId, toJson: LogisticsCandidate._write_voucherId)  int voucherId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_transactionId, toJson: LogisticsCandidate._write_transactionId)  int transactionId, @JsonKey(required: true, disallowNullValue: true)  String voucherNumber, @JsonKey(required: true, disallowNullValue: true)  String voucherType, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_itemVariantId, toJson: LogisticsCandidate._write_itemVariantId)  int itemVariantId, @JsonKey(required: true, disallowNullValue: true)  String itemCode, @JsonKey(required: true)  String? origin, @JsonKey(required: true)  String? specification, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_packageQuantity, toJson: LogisticsCandidate._write_packageQuantity)  int packageQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_looseQuantity, toJson: LogisticsCandidate._write_looseQuantity)  int looseQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_unitsPerPackage, toJson: LogisticsCandidate._write_unitsPerPackage)  int unitsPerPackage, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_quantity, toJson: LogisticsCandidate._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_logisticsStockTypeCode, toJson: LogisticsCandidate._write_logisticsStockTypeCode)  LogisticsCandidateLogisticsStockTypeCode logisticsStockTypeCode, @JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryFromOfficeId, toJson: LogisticsCandidate._write_deliveryFromOfficeId)  int? deliveryFromOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryToOfficeId, toJson: LogisticsCandidate._write_deliveryToOfficeId)  int? deliveryToOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_finalDeliveryToOfficeId, toJson: LogisticsCandidate._write_finalDeliveryToOfficeId)  int? finalDeliveryToOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_workOrderId, toJson: LogisticsCandidate._write_workOrderId)  int? workOrderId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsCandidate() when $default != null:
return $default(_that.voucherDetailId,_that.voucherId,_that.transactionId,_that.voucherNumber,_that.voucherType,_that.itemVariantId,_that.itemCode,_that.origin,_that.specification,_that.packageQuantity,_that.looseQuantity,_that.unitsPerPackage,_that.quantity,_that.logisticsStockTypeCode,_that.deliveryFromOfficeId,_that.deliveryToOfficeId,_that.finalDeliveryToOfficeId,_that.workOrderId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherDetailId, toJson: LogisticsCandidate._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherId, toJson: LogisticsCandidate._write_voucherId)  int voucherId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_transactionId, toJson: LogisticsCandidate._write_transactionId)  int transactionId, @JsonKey(required: true, disallowNullValue: true)  String voucherNumber, @JsonKey(required: true, disallowNullValue: true)  String voucherType, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_itemVariantId, toJson: LogisticsCandidate._write_itemVariantId)  int itemVariantId, @JsonKey(required: true, disallowNullValue: true)  String itemCode, @JsonKey(required: true)  String? origin, @JsonKey(required: true)  String? specification, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_packageQuantity, toJson: LogisticsCandidate._write_packageQuantity)  int packageQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_looseQuantity, toJson: LogisticsCandidate._write_looseQuantity)  int looseQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_unitsPerPackage, toJson: LogisticsCandidate._write_unitsPerPackage)  int unitsPerPackage, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_quantity, toJson: LogisticsCandidate._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_logisticsStockTypeCode, toJson: LogisticsCandidate._write_logisticsStockTypeCode)  LogisticsCandidateLogisticsStockTypeCode logisticsStockTypeCode, @JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryFromOfficeId, toJson: LogisticsCandidate._write_deliveryFromOfficeId)  int? deliveryFromOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryToOfficeId, toJson: LogisticsCandidate._write_deliveryToOfficeId)  int? deliveryToOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_finalDeliveryToOfficeId, toJson: LogisticsCandidate._write_finalDeliveryToOfficeId)  int? finalDeliveryToOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_workOrderId, toJson: LogisticsCandidate._write_workOrderId)  int? workOrderId)  $default,) {final _that = this;
switch (_that) {
case _LogisticsCandidate():
return $default(_that.voucherDetailId,_that.voucherId,_that.transactionId,_that.voucherNumber,_that.voucherType,_that.itemVariantId,_that.itemCode,_that.origin,_that.specification,_that.packageQuantity,_that.looseQuantity,_that.unitsPerPackage,_that.quantity,_that.logisticsStockTypeCode,_that.deliveryFromOfficeId,_that.deliveryToOfficeId,_that.finalDeliveryToOfficeId,_that.workOrderId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherDetailId, toJson: LogisticsCandidate._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherId, toJson: LogisticsCandidate._write_voucherId)  int voucherId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_transactionId, toJson: LogisticsCandidate._write_transactionId)  int transactionId, @JsonKey(required: true, disallowNullValue: true)  String voucherNumber, @JsonKey(required: true, disallowNullValue: true)  String voucherType, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_itemVariantId, toJson: LogisticsCandidate._write_itemVariantId)  int itemVariantId, @JsonKey(required: true, disallowNullValue: true)  String itemCode, @JsonKey(required: true)  String? origin, @JsonKey(required: true)  String? specification, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_packageQuantity, toJson: LogisticsCandidate._write_packageQuantity)  int packageQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_looseQuantity, toJson: LogisticsCandidate._write_looseQuantity)  int looseQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_unitsPerPackage, toJson: LogisticsCandidate._write_unitsPerPackage)  int unitsPerPackage, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_quantity, toJson: LogisticsCandidate._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_logisticsStockTypeCode, toJson: LogisticsCandidate._write_logisticsStockTypeCode)  LogisticsCandidateLogisticsStockTypeCode logisticsStockTypeCode, @JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryFromOfficeId, toJson: LogisticsCandidate._write_deliveryFromOfficeId)  int? deliveryFromOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryToOfficeId, toJson: LogisticsCandidate._write_deliveryToOfficeId)  int? deliveryToOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_finalDeliveryToOfficeId, toJson: LogisticsCandidate._write_finalDeliveryToOfficeId)  int? finalDeliveryToOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_workOrderId, toJson: LogisticsCandidate._write_workOrderId)  int? workOrderId)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsCandidate() when $default != null:
return $default(_that.voucherDetailId,_that.voucherId,_that.transactionId,_that.voucherNumber,_that.voucherType,_that.itemVariantId,_that.itemCode,_that.origin,_that.specification,_that.packageQuantity,_that.looseQuantity,_that.unitsPerPackage,_that.quantity,_that.logisticsStockTypeCode,_that.deliveryFromOfficeId,_that.deliveryToOfficeId,_that.finalDeliveryToOfficeId,_that.workOrderId);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsCandidate extends LogisticsCandidate {
  const _LogisticsCandidate({@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherDetailId, toJson: LogisticsCandidate._write_voucherDetailId) required this.voucherDetailId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherId, toJson: LogisticsCandidate._write_voucherId) required this.voucherId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_transactionId, toJson: LogisticsCandidate._write_transactionId) required this.transactionId, @JsonKey(required: true, disallowNullValue: true) required this.voucherNumber, @JsonKey(required: true, disallowNullValue: true) required this.voucherType, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_itemVariantId, toJson: LogisticsCandidate._write_itemVariantId) required this.itemVariantId, @JsonKey(required: true, disallowNullValue: true) required this.itemCode, @JsonKey(required: true) required this.origin, @JsonKey(required: true) required this.specification, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_packageQuantity, toJson: LogisticsCandidate._write_packageQuantity) required this.packageQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_looseQuantity, toJson: LogisticsCandidate._write_looseQuantity) required this.looseQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_unitsPerPackage, toJson: LogisticsCandidate._write_unitsPerPackage) required this.unitsPerPackage, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_quantity, toJson: LogisticsCandidate._write_quantity) required this.quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_logisticsStockTypeCode, toJson: LogisticsCandidate._write_logisticsStockTypeCode) required this.logisticsStockTypeCode, @JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryFromOfficeId, toJson: LogisticsCandidate._write_deliveryFromOfficeId) required this.deliveryFromOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryToOfficeId, toJson: LogisticsCandidate._write_deliveryToOfficeId) required this.deliveryToOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_finalDeliveryToOfficeId, toJson: LogisticsCandidate._write_finalDeliveryToOfficeId) required this.finalDeliveryToOfficeId, @JsonKey(required: true, fromJson: LogisticsCandidate._read_workOrderId, toJson: LogisticsCandidate._write_workOrderId) required this.workOrderId}): super(voucherDetailId: voucherDetailId, voucherId: voucherId, transactionId: transactionId, voucherNumber: voucherNumber, voucherType: voucherType, itemVariantId: itemVariantId, itemCode: itemCode, origin: origin, specification: specification, packageQuantity: packageQuantity, looseQuantity: looseQuantity, unitsPerPackage: unitsPerPackage, quantity: quantity, logisticsStockTypeCode: logisticsStockTypeCode, deliveryFromOfficeId: deliveryFromOfficeId, deliveryToOfficeId: deliveryToOfficeId, finalDeliveryToOfficeId: finalDeliveryToOfficeId, workOrderId: workOrderId);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherDetailId, toJson: LogisticsCandidate._write_voucherDetailId) final  int voucherDetailId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherId, toJson: LogisticsCandidate._write_voucherId) final  int voucherId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_transactionId, toJson: LogisticsCandidate._write_transactionId) final  int transactionId;
@override@JsonKey(required: true, disallowNullValue: true) final  String voucherNumber;
@override@JsonKey(required: true, disallowNullValue: true) final  String voucherType;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_itemVariantId, toJson: LogisticsCandidate._write_itemVariantId) final  int itemVariantId;
@override@JsonKey(required: true, disallowNullValue: true) final  String itemCode;
@override@JsonKey(required: true) final  String? origin;
@override@JsonKey(required: true) final  String? specification;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_packageQuantity, toJson: LogisticsCandidate._write_packageQuantity) final  int packageQuantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_looseQuantity, toJson: LogisticsCandidate._write_looseQuantity) final  int looseQuantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_unitsPerPackage, toJson: LogisticsCandidate._write_unitsPerPackage) final  int unitsPerPackage;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_quantity, toJson: LogisticsCandidate._write_quantity) final  int quantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_logisticsStockTypeCode, toJson: LogisticsCandidate._write_logisticsStockTypeCode) final  LogisticsCandidateLogisticsStockTypeCode logisticsStockTypeCode;
@override@JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryFromOfficeId, toJson: LogisticsCandidate._write_deliveryFromOfficeId) final  int? deliveryFromOfficeId;
@override@JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryToOfficeId, toJson: LogisticsCandidate._write_deliveryToOfficeId) final  int? deliveryToOfficeId;
@override@JsonKey(required: true, fromJson: LogisticsCandidate._read_finalDeliveryToOfficeId, toJson: LogisticsCandidate._write_finalDeliveryToOfficeId) final  int? finalDeliveryToOfficeId;
@override@JsonKey(required: true, fromJson: LogisticsCandidate._read_workOrderId, toJson: LogisticsCandidate._write_workOrderId) final  int? workOrderId;

/// Create a copy of LogisticsCandidate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsCandidateCopyWith<_LogisticsCandidate> get copyWith => __$LogisticsCandidateCopyWithImpl<_LogisticsCandidate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsCandidate&&(identical(other.voucherDetailId, voucherDetailId) || other.voucherDetailId == voucherDetailId)&&(identical(other.voucherId, voucherId) || other.voucherId == voucherId)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.voucherNumber, voucherNumber) || other.voucherNumber == voucherNumber)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId)&&(identical(other.itemCode, itemCode) || other.itemCode == itemCode)&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.specification, specification) || other.specification == specification)&&(identical(other.packageQuantity, packageQuantity) || other.packageQuantity == packageQuantity)&&(identical(other.looseQuantity, looseQuantity) || other.looseQuantity == looseQuantity)&&(identical(other.unitsPerPackage, unitsPerPackage) || other.unitsPerPackage == unitsPerPackage)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.logisticsStockTypeCode, logisticsStockTypeCode) || other.logisticsStockTypeCode == logisticsStockTypeCode)&&(identical(other.deliveryFromOfficeId, deliveryFromOfficeId) || other.deliveryFromOfficeId == deliveryFromOfficeId)&&(identical(other.deliveryToOfficeId, deliveryToOfficeId) || other.deliveryToOfficeId == deliveryToOfficeId)&&(identical(other.finalDeliveryToOfficeId, finalDeliveryToOfficeId) || other.finalDeliveryToOfficeId == finalDeliveryToOfficeId)&&(identical(other.workOrderId, workOrderId) || other.workOrderId == workOrderId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,voucherDetailId,voucherId,transactionId,voucherNumber,voucherType,itemVariantId,itemCode,origin,specification,packageQuantity,looseQuantity,unitsPerPackage,quantity,logisticsStockTypeCode,deliveryFromOfficeId,deliveryToOfficeId,finalDeliveryToOfficeId,workOrderId);
}

@override
String toString() {
    return 'LogisticsCandidate(voucherDetailId: $voucherDetailId, voucherId: $voucherId, transactionId: $transactionId, voucherNumber: $voucherNumber, voucherType: $voucherType, itemVariantId: $itemVariantId, itemCode: $itemCode, origin: $origin, specification: $specification, packageQuantity: $packageQuantity, looseQuantity: $looseQuantity, unitsPerPackage: $unitsPerPackage, quantity: $quantity, logisticsStockTypeCode: $logisticsStockTypeCode, deliveryFromOfficeId: $deliveryFromOfficeId, deliveryToOfficeId: $deliveryToOfficeId, finalDeliveryToOfficeId: $finalDeliveryToOfficeId, workOrderId: $workOrderId)';
}


}

/// @nodoc
abstract mixin class _$LogisticsCandidateCopyWith<$Res> implements $LogisticsCandidateCopyWith<$Res> {
  factory _$LogisticsCandidateCopyWith(_LogisticsCandidate value, $Res Function(_LogisticsCandidate) _then) = __$LogisticsCandidateCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherDetailId, toJson: LogisticsCandidate._write_voucherDetailId) int voucherDetailId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_voucherId, toJson: LogisticsCandidate._write_voucherId) int voucherId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_transactionId, toJson: LogisticsCandidate._write_transactionId) int transactionId,@JsonKey(required: true, disallowNullValue: true) String voucherNumber,@JsonKey(required: true, disallowNullValue: true) String voucherType,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_itemVariantId, toJson: LogisticsCandidate._write_itemVariantId) int itemVariantId,@JsonKey(required: true, disallowNullValue: true) String itemCode,@JsonKey(required: true) String? origin,@JsonKey(required: true) String? specification,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_packageQuantity, toJson: LogisticsCandidate._write_packageQuantity) int packageQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_looseQuantity, toJson: LogisticsCandidate._write_looseQuantity) int looseQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_unitsPerPackage, toJson: LogisticsCandidate._write_unitsPerPackage) int unitsPerPackage,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_quantity, toJson: LogisticsCandidate._write_quantity) int quantity,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsCandidate._read_logisticsStockTypeCode, toJson: LogisticsCandidate._write_logisticsStockTypeCode) LogisticsCandidateLogisticsStockTypeCode logisticsStockTypeCode,@JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryFromOfficeId, toJson: LogisticsCandidate._write_deliveryFromOfficeId) int? deliveryFromOfficeId,@JsonKey(required: true, fromJson: LogisticsCandidate._read_deliveryToOfficeId, toJson: LogisticsCandidate._write_deliveryToOfficeId) int? deliveryToOfficeId,@JsonKey(required: true, fromJson: LogisticsCandidate._read_finalDeliveryToOfficeId, toJson: LogisticsCandidate._write_finalDeliveryToOfficeId) int? finalDeliveryToOfficeId,@JsonKey(required: true, fromJson: LogisticsCandidate._read_workOrderId, toJson: LogisticsCandidate._write_workOrderId) int? workOrderId
});




}
/// @nodoc
class __$LogisticsCandidateCopyWithImpl<$Res>
    implements _$LogisticsCandidateCopyWith<$Res> {
  __$LogisticsCandidateCopyWithImpl(this._self, this._then);

  final _LogisticsCandidate _self;
  final $Res Function(_LogisticsCandidate) _then;

/// Create a copy of LogisticsCandidate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherDetailId = null,Object? voucherId = null,Object? transactionId = null,Object? voucherNumber = null,Object? voucherType = null,Object? itemVariantId = null,Object? itemCode = null,Object? origin = freezed,Object? specification = freezed,Object? packageQuantity = null,Object? looseQuantity = null,Object? unitsPerPackage = null,Object? quantity = null,Object? logisticsStockTypeCode = null,Object? deliveryFromOfficeId = freezed,Object? deliveryToOfficeId = freezed,Object? finalDeliveryToOfficeId = freezed,Object? workOrderId = freezed,}) {
  return _then(_LogisticsCandidate(
voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as int,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as int,voucherNumber: null == voucherNumber ? _self.voucherNumber : voucherNumber // ignore: cast_nullable_to_non_nullable
as String,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,itemCode: null == itemCode ? _self.itemCode : itemCode // ignore: cast_nullable_to_non_nullable
as String,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String?,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,packageQuantity: null == packageQuantity ? _self.packageQuantity : packageQuantity // ignore: cast_nullable_to_non_nullable
as int,looseQuantity: null == looseQuantity ? _self.looseQuantity : looseQuantity // ignore: cast_nullable_to_non_nullable
as int,unitsPerPackage: null == unitsPerPackage ? _self.unitsPerPackage : unitsPerPackage // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,logisticsStockTypeCode: null == logisticsStockTypeCode ? _self.logisticsStockTypeCode : logisticsStockTypeCode // ignore: cast_nullable_to_non_nullable
as LogisticsCandidateLogisticsStockTypeCode,deliveryFromOfficeId: freezed == deliveryFromOfficeId ? _self.deliveryFromOfficeId : deliveryFromOfficeId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,finalDeliveryToOfficeId: freezed == finalDeliveryToOfficeId ? _self.finalDeliveryToOfficeId : finalDeliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,workOrderId: freezed == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
