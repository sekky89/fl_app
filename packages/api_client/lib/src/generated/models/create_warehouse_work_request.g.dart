// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_warehouse_work_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateWarehouseWorkRequest _$CreateWarehouseWorkRequestFromJson(
  Map<String, dynamic> json,
) => _CreateWarehouseWorkRequest(
  clientOperationId: json['clientOperationId'] as String,
  type: CreateWarehouseWorkRequestType.fromJson(json['type'] as String),
);

Map<String, dynamic> _$CreateWarehouseWorkRequestToJson(
  _CreateWarehouseWorkRequest instance,
) => <String, dynamic>{
  'clientOperationId': instance.clientOperationId,
  'type': _$CreateWarehouseWorkRequestTypeEnumMap[instance.type]!,
};

const _$CreateWarehouseWorkRequestTypeEnumMap = {
  CreateWarehouseWorkRequestType.receipt: 'receipt',
  CreateWarehouseWorkRequestType.shipment: 'shipment',
  CreateWarehouseWorkRequestType.transfer: 'transfer',
  CreateWarehouseWorkRequestType.$unknown: r'$unknown',
};
