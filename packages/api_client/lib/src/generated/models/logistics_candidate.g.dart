// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_candidate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogisticsCandidate _$LogisticsCandidateFromJson(Map<String, dynamic> json) => _LogisticsCandidate(
  voucherDetailId: (json['voucherDetailId'] as num).toInt(),
  voucherId: (json['voucherId'] as num).toInt(),
  transactionId: (json['transactionId'] as num).toInt(),
  voucherNumber: json['voucherNumber'] as String,
  voucherType: json['voucherType'] as String,
  itemVariantId: (json['itemVariantId'] as num).toInt(),
  itemCode: json['itemCode'] as String,
  origin: json['origin'] as String?,
  specification: json['specification'] as String?,
  packageQuantity: (json['packageQuantity'] as num).toInt(),
  looseQuantity: (json['looseQuantity'] as num).toInt(),
  unitsPerPackage: (json['unitsPerPackage'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
  logisticsStockTypeCode: LogisticsCandidateLogisticsStockTypeCode.fromJson(json['logisticsStockTypeCode'] as String),
  deliveryFromOfficeId: (json['deliveryFromOfficeId'] as num?)?.toInt(),
  deliveryToOfficeId: (json['deliveryToOfficeId'] as num?)?.toInt(),
  finalDeliveryToOfficeId: (json['finalDeliveryToOfficeId'] as num?)?.toInt(),
  workOrderId: (json['workOrderId'] as num?)?.toInt(),
);

Map<String, dynamic> _$LogisticsCandidateToJson(_LogisticsCandidate instance) => <String, dynamic>{
  'voucherDetailId': instance.voucherDetailId,
  'voucherId': instance.voucherId,
  'transactionId': instance.transactionId,
  'voucherNumber': instance.voucherNumber,
  'voucherType': instance.voucherType,
  'itemVariantId': instance.itemVariantId,
  'itemCode': instance.itemCode,
  'origin': instance.origin,
  'specification': instance.specification,
  'packageQuantity': instance.packageQuantity,
  'looseQuantity': instance.looseQuantity,
  'unitsPerPackage': instance.unitsPerPackage,
  'quantity': instance.quantity,
  'logisticsStockTypeCode': _$LogisticsCandidateLogisticsStockTypeCodeEnumMap[instance.logisticsStockTypeCode]!,
  'deliveryFromOfficeId': instance.deliveryFromOfficeId,
  'deliveryToOfficeId': instance.deliveryToOfficeId,
  'finalDeliveryToOfficeId': instance.finalDeliveryToOfficeId,
  'workOrderId': instance.workOrderId,
};

const _$LogisticsCandidateLogisticsStockTypeCodeEnumMap = {
  LogisticsCandidateLogisticsStockTypeCode.tc1: 'TC1',
  LogisticsCandidateLogisticsStockTypeCode.tc2: 'TC2',
  LogisticsCandidateLogisticsStockTypeCode.dc: 'DC',
  LogisticsCandidateLogisticsStockTypeCode.$unknown: r'$unknown',
};
