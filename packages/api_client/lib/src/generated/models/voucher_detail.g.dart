// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoucherDetail _$VoucherDetailFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'id',
      'voucherId',
      'itemVariantId',
      'logisticsStockTypeId',
      'packageQuantity',
      'looseQuantity',
      'unitsPerPackage',
      'transactionLineNumber',
      'unitWeight',
    ],
    requiredKeys: const [
      'id',
      'voucherId',
      'itemVariantId',
      'logisticsStockTypeId',
      'packageQuantity',
      'looseQuantity',
      'unitsPerPackage',
      'transactionLineNumber',
      'unitWeight',
    ],
    disallowNullValues: const [
      'id',
      'voucherId',
      'itemVariantId',
      'logisticsStockTypeId',
      'packageQuantity',
      'looseQuantity',
      'unitsPerPackage',
      'transactionLineNumber',
    ],
  );
  return VoucherDetail(
    id: VoucherDetail._read_id(json['id']),
    voucherId: VoucherDetail._read_voucherId(json['voucherId']),
    itemVariantId: VoucherDetail._read_itemVariantId(json['itemVariantId']),
    logisticsStockTypeId: VoucherDetail._read_logisticsStockTypeId(json['logisticsStockTypeId']),
    packageQuantity: VoucherDetail._read_packageQuantity(json['packageQuantity']),
    looseQuantity: VoucherDetail._read_looseQuantity(json['looseQuantity']),
    unitsPerPackage: VoucherDetail._read_unitsPerPackage(json['unitsPerPackage']),
    transactionLineNumber: VoucherDetail._read_transactionLineNumber(json['transactionLineNumber']),
    unitWeight: json['unitWeight'] as num?,
  );
}

Map<String, dynamic> _$VoucherDetailToJson(VoucherDetail instance) => <String, dynamic>{
  'id': ?VoucherDetail._write_id(instance.id),
  'voucherId': ?VoucherDetail._write_voucherId(instance.voucherId),
  'itemVariantId': ?VoucherDetail._write_itemVariantId(instance.itemVariantId),
  'logisticsStockTypeId': ?VoucherDetail._write_logisticsStockTypeId(instance.logisticsStockTypeId),
  'packageQuantity': ?VoucherDetail._write_packageQuantity(instance.packageQuantity),
  'looseQuantity': ?VoucherDetail._write_looseQuantity(instance.looseQuantity),
  'unitsPerPackage': ?VoucherDetail._write_unitsPerPackage(instance.unitsPerPackage),
  'transactionLineNumber': ?VoucherDetail._write_transactionLineNumber(instance.transactionLineNumber),
  'unitWeight': instance.unitWeight,
};
