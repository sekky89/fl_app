// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_work_result_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecordWorkResultRequest _$RecordWorkResultRequestFromJson(Map<String, dynamic> json) => _RecordWorkResultRequest(
  workKind: RecordWorkResultRequestWorkKind.fromJson(json['workKind'] as String),
  quantity: (json['quantity'] as num).toInt(),
  ownerOrgId: (json['ownerOrgId'] as num).toInt(),
  lotId: (json['lotId'] as num).toInt(),
  stockStatusId: (json['stockStatusId'] as num).toInt(),
  sourceLocationId: (json['sourceLocationId'] as num?)?.toInt(),
  destinationLocationId: (json['destinationLocationId'] as num?)?.toInt(),
  deliveryToOfficeId: (json['deliveryToOfficeId'] as num?)?.toInt(),
  containerCode: json['containerCode'] as String?,
  reservationId: (json['reservationId'] as num?)?.toInt(),
);

Map<String, dynamic> _$RecordWorkResultRequestToJson(_RecordWorkResultRequest instance) => <String, dynamic>{
  'workKind': _$RecordWorkResultRequestWorkKindEnumMap[instance.workKind]!,
  'quantity': instance.quantity,
  'ownerOrgId': instance.ownerOrgId,
  'lotId': instance.lotId,
  'stockStatusId': instance.stockStatusId,
  'sourceLocationId': instance.sourceLocationId,
  'destinationLocationId': instance.destinationLocationId,
  'deliveryToOfficeId': instance.deliveryToOfficeId,
  'containerCode': instance.containerCode,
  'reservationId': instance.reservationId,
};

const _$RecordWorkResultRequestWorkKindEnumMap = {
  RecordWorkResultRequestWorkKind.receiving: 'receiving',
  RecordWorkResultRequestWorkKind.putaway: 'putaway',
  RecordWorkResultRequestWorkKind.picking: 'picking',
  RecordWorkResultRequestWorkKind.labeling: 'labeling',
  RecordWorkResultRequestWorkKind.sorting: 'sorting',
  RecordWorkResultRequestWorkKind.containerSorting: 'container_sorting',
  RecordWorkResultRequestWorkKind.shipping: 'shipping',
  RecordWorkResultRequestWorkKind.$unknown: r'$unknown',
};
