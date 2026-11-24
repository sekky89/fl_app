// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_work_result_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordWorkResultRequest _$RecordWorkResultRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'workKind',
      'quantity',
      'ownerOrgId',
      'lotId',
      'stockStatusId',
      'sourceLocationId',
      'destinationLocationId',
      'deliveryToOfficeId',
      'containerCode',
      'reservationId',
    ],
    requiredKeys: const ['workKind', 'quantity', 'ownerOrgId', 'lotId', 'stockStatusId'],
    disallowNullValues: const ['workKind', 'quantity', 'ownerOrgId', 'lotId', 'stockStatusId'],
  );
  return RecordWorkResultRequest(
    workKind: RecordWorkResultRequest._read_workKind(json['workKind']),
    quantity: RecordWorkResultRequest._read_quantity(json['quantity']),
    ownerOrgId: RecordWorkResultRequest._read_ownerOrgId(json['ownerOrgId']),
    lotId: RecordWorkResultRequest._read_lotId(json['lotId']),
    stockStatusId: RecordWorkResultRequest._read_stockStatusId(json['stockStatusId']),
    sourceLocationId: RecordWorkResultRequest._read_sourceLocationId(json['sourceLocationId']),
    destinationLocationId: RecordWorkResultRequest._read_destinationLocationId(json['destinationLocationId']),
    deliveryToOfficeId: RecordWorkResultRequest._read_deliveryToOfficeId(json['deliveryToOfficeId']),
    containerCode: json['containerCode'] as String?,
    reservationId: RecordWorkResultRequest._read_reservationId(json['reservationId']),
  );
}

Map<String, dynamic> _$RecordWorkResultRequestToJson(RecordWorkResultRequest instance) => <String, dynamic>{
  'workKind': ?RecordWorkResultRequest._write_workKind(instance.workKind),
  'quantity': ?RecordWorkResultRequest._write_quantity(instance.quantity),
  'ownerOrgId': ?RecordWorkResultRequest._write_ownerOrgId(instance.ownerOrgId),
  'lotId': ?RecordWorkResultRequest._write_lotId(instance.lotId),
  'stockStatusId': ?RecordWorkResultRequest._write_stockStatusId(instance.stockStatusId),
  'sourceLocationId': ?RecordWorkResultRequest._write_sourceLocationId(instance.sourceLocationId),
  'destinationLocationId': ?RecordWorkResultRequest._write_destinationLocationId(instance.destinationLocationId),
  'deliveryToOfficeId': ?RecordWorkResultRequest._write_deliveryToOfficeId(instance.deliveryToOfficeId),
  'containerCode': ?instance.containerCode,
  'reservationId': ?RecordWorkResultRequest._write_reservationId(instance.reservationId),
};
