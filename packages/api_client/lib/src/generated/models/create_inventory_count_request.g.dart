// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_inventory_count_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateInventoryCountRequest _$CreateInventoryCountRequestFromJson(
  Map<String, dynamic> json,
) => _CreateInventoryCountRequest(
  clientOperationId: json['clientOperationId'] as String,
  warehouseId: json['warehouseId'] as String,
  scopeLocationId: json['scopeLocationId'] as String?,
);

Map<String, dynamic> _$CreateInventoryCountRequestToJson(
  _CreateInventoryCountRequest instance,
) => <String, dynamic>{
  'clientOperationId': instance.clientOperationId,
  'warehouseId': instance.warehouseId,
  'scopeLocationId': instance.scopeLocationId,
};
