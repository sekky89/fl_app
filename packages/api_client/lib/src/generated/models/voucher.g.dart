// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Voucher _$VoucherFromJson(Map<String, dynamic> json) => _Voucher(
  id: (json['id'] as num).toInt(),
  transactionId: (json['transactionId'] as num).toInt(),
  voucherType: json['voucherType'] as String,
  plannedShipmentDate: json['plannedShipmentDate'] as String?,
  plannedReceiptDate: json['plannedReceiptDate'] as String?,
  plannedWorkDate: json['plannedWorkDate'] as String?,
  deliveryFromOfficeId: (json['deliveryFromOfficeId'] as num?)?.toInt(),
  deliveryToOfficeId: (json['deliveryToOfficeId'] as num?)?.toInt(),
  finalDeliveryToOfficeId: (json['finalDeliveryToOfficeId'] as num?)?.toInt(),
  remarks: json['remarks'] as String?,
);

Map<String, dynamic> _$VoucherToJson(_Voucher instance) => <String, dynamic>{
  'id': instance.id,
  'transactionId': instance.transactionId,
  'voucherType': instance.voucherType,
  'plannedShipmentDate': instance.plannedShipmentDate,
  'plannedReceiptDate': instance.plannedReceiptDate,
  'plannedWorkDate': instance.plannedWorkDate,
  'deliveryFromOfficeId': instance.deliveryFromOfficeId,
  'deliveryToOfficeId': instance.deliveryToOfficeId,
  'finalDeliveryToOfficeId': instance.finalDeliveryToOfficeId,
  'remarks': instance.remarks,
};
