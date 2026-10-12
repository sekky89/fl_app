// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_column_mapping.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CsvColumnMapping _$CsvColumnMappingFromJson(Map<String, dynamic> json) => _CsvColumnMapping(
  columnNumber: (json['columnNumber'] as num).toInt(),
  targetField: CsvColumnMappingTargetField.fromJson(json['targetField'] as String),
);

Map<String, dynamic> _$CsvColumnMappingToJson(_CsvColumnMapping instance) => <String, dynamic>{
  'columnNumber': instance.columnNumber,
  'targetField': _$CsvColumnMappingTargetFieldEnumMap[instance.targetField]!,
};

const _$CsvColumnMappingTargetFieldEnumMap = {
  CsvColumnMappingTargetField.undefined0: 'transaction.voucherNumber',
  CsvColumnMappingTargetField.undefined1: 'voucher.plannedShipmentDate',
  CsvColumnMappingTargetField.undefined2: 'voucher.plannedReceiptDate',
  CsvColumnMappingTargetField.undefined3: 'voucher.plannedWorkDate',
  CsvColumnMappingTargetField.undefined4: 'voucher.deliveryFromOfficeId',
  CsvColumnMappingTargetField.undefined5: 'voucher.deliveryToOfficeId',
  CsvColumnMappingTargetField.undefined6: 'voucher.finalDeliveryToOfficeId',
  CsvColumnMappingTargetField.undefined7: 'voucher.remarks',
  CsvColumnMappingTargetField.undefined8: 'detail.itemVariantId',
  CsvColumnMappingTargetField.undefined9: 'detail.packageQuantity',
  CsvColumnMappingTargetField.undefined10: 'detail.looseQuantity',
  CsvColumnMappingTargetField.undefined11: 'detail.unitsPerPackage',
  CsvColumnMappingTargetField.undefined12: 'detail.unitWeight',
  CsvColumnMappingTargetField.undefined13: 'detail.transactionLineNumber',
  CsvColumnMappingTargetField.undefined14: 'detail.logisticsStockTypeCode',
  CsvColumnMappingTargetField.undefined15: 'transaction.importKey',
  CsvColumnMappingTargetField.undefined16: 'voucher.importKey',
  CsvColumnMappingTargetField.undefined17: 'detail.importKey',
  CsvColumnMappingTargetField.$unknown: r'$unknown',
};
