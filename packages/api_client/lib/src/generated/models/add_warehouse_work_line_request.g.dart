// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_warehouse_work_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddWarehouseWorkLineRequest _$AddWarehouseWorkLineRequestFromJson(
  Map<String, dynamic> json,
) => _AddWarehouseWorkLineRequest(
  clientOperationId: json['clientOperationId'] as String,
  lineNo: (json['lineNo'] as num).toInt(),
  ownerPartyId: json['ownerPartyId'] as String,
  productId: json['productId'] as String,
  lotId: json['lotId'] as String?,
  sourceLocationId: json['sourceLocationId'] as String?,
  destinationLocationId: json['destinationLocationId'] as String?,
  plannedQuantity: json['plannedQuantity'] as String,
);

Map<String, dynamic> _$AddWarehouseWorkLineRequestToJson(
  _AddWarehouseWorkLineRequest instance,
) => <String, dynamic>{
  'clientOperationId': instance.clientOperationId,
  'lineNo': instance.lineNo,
  'ownerPartyId': instance.ownerPartyId,
  'productId': instance.productId,
  'lotId': instance.lotId,
  'sourceLocationId': instance.sourceLocationId,
  'destinationLocationId': instance.destinationLocationId,
  'plannedQuantity': instance.plannedQuantity,
};
