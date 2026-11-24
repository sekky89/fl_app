// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Voucher _$VoucherFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'id',
      'transactionId',
      'voucherType',
      'plannedShipmentDate',
      'plannedReceiptDate',
      'plannedWorkDate',
      'deliveryFromOfficeId',
      'deliveryToOfficeId',
      'finalDeliveryToOfficeId',
      'remarks',
    ],
    requiredKeys: const [
      'id',
      'transactionId',
      'voucherType',
      'plannedShipmentDate',
      'plannedReceiptDate',
      'plannedWorkDate',
      'deliveryFromOfficeId',
      'deliveryToOfficeId',
      'finalDeliveryToOfficeId',
      'remarks',
    ],
    disallowNullValues: const ['id', 'transactionId', 'voucherType'],
  );
  return Voucher(
    id: Voucher._read_id(json['id']),
    transactionId: Voucher._read_transactionId(json['transactionId']),
    voucherType: json['voucherType'] as String,
    plannedShipmentDate: json['plannedShipmentDate'] as String?,
    plannedReceiptDate: json['plannedReceiptDate'] as String?,
    plannedWorkDate: json['plannedWorkDate'] as String?,
    deliveryFromOfficeId: Voucher._read_deliveryFromOfficeId(json['deliveryFromOfficeId']),
    deliveryToOfficeId: Voucher._read_deliveryToOfficeId(json['deliveryToOfficeId']),
    finalDeliveryToOfficeId: Voucher._read_finalDeliveryToOfficeId(json['finalDeliveryToOfficeId']),
    remarks: json['remarks'] as String?,
  );
}

Map<String, dynamic> _$VoucherToJson(Voucher instance) => <String, dynamic>{
  'id': ?Voucher._write_id(instance.id),
  'transactionId': ?Voucher._write_transactionId(instance.transactionId),
  'voucherType': instance.voucherType,
  'plannedShipmentDate': instance.plannedShipmentDate,
  'plannedReceiptDate': instance.plannedReceiptDate,
  'plannedWorkDate': instance.plannedWorkDate,
  'deliveryFromOfficeId': Voucher._write_deliveryFromOfficeId(instance.deliveryFromOfficeId),
  'deliveryToOfficeId': Voucher._write_deliveryToOfficeId(instance.deliveryToOfficeId),
  'finalDeliveryToOfficeId': Voucher._write_finalDeliveryToOfficeId(instance.finalDeliveryToOfficeId),
  'remarks': instance.remarks,
};
