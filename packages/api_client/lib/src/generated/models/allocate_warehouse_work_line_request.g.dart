// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocate_warehouse_work_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllocateWarehouseWorkLineRequest _$AllocateWarehouseWorkLineRequestFromJson(
  Map<String, dynamic> json,
) => _AllocateWarehouseWorkLineRequest(
  clientOperationId: json['clientOperationId'] as String,
  documentLineId: json['documentLineId'] as String,
  allocatedQuantity: json['allocatedQuantity'] as String,
);

Map<String, dynamic> _$AllocateWarehouseWorkLineRequestToJson(
  _AllocateWarehouseWorkLineRequest instance,
) => <String, dynamic>{
  'clientOperationId': instance.clientOperationId,
  'documentLineId': instance.documentLineId,
  'allocatedQuantity': instance.allocatedQuantity,
};
