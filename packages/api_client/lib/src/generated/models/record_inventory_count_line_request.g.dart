// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_inventory_count_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecordInventoryCountLineRequest _$RecordInventoryCountLineRequestFromJson(
  Map<String, dynamic> json,
) => _RecordInventoryCountLineRequest(
  clientOperationId: json['clientOperationId'] as String,
  ownerPartyId: json['ownerPartyId'] as String,
  productId: json['productId'] as String,
  lotId: json['lotId'] as String?,
  locationId: json['locationId'] as String,
  countedQuantity: json['countedQuantity'] as String,
);

Map<String, dynamic> _$RecordInventoryCountLineRequestToJson(
  _RecordInventoryCountLineRequest instance,
) => <String, dynamic>{
  'clientOperationId': instance.clientOperationId,
  'ownerPartyId': instance.ownerPartyId,
  'productId': instance.productId,
  'lotId': instance.lotId,
  'locationId': instance.locationId,
  'countedQuantity': instance.countedQuantity,
};
