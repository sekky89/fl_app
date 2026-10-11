// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VoucherDetail _$VoucherDetailFromJson(Map<String, dynamic> json) => _VoucherDetail(
  id: (json['id'] as num).toInt(),
  voucherId: (json['voucherId'] as num).toInt(),
  itemVariantId: (json['itemVariantId'] as num).toInt(),
  logisticsStockTypeId: (json['logisticsStockTypeId'] as num).toInt(),
  packageQuantity: (json['packageQuantity'] as num).toInt(),
  looseQuantity: (json['looseQuantity'] as num).toInt(),
  unitsPerPackage: (json['unitsPerPackage'] as num).toInt(),
  transactionLineNumber: (json['transactionLineNumber'] as num).toInt(),
  unitWeight: json['unitWeight'] as num?,
);

Map<String, dynamic> _$VoucherDetailToJson(_VoucherDetail instance) => <String, dynamic>{
  'id': instance.id,
  'voucherId': instance.voucherId,
  'itemVariantId': instance.itemVariantId,
  'logisticsStockTypeId': instance.logisticsStockTypeId,
  'packageQuantity': instance.packageQuantity,
  'looseQuantity': instance.looseQuantity,
  'unitsPerPackage': instance.unitsPerPackage,
  'transactionLineNumber': instance.transactionLineNumber,
  'unitWeight': instance.unitWeight,
};
