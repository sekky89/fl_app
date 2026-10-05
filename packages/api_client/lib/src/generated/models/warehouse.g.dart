// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Warehouse _$WarehouseFromJson(Map<String, dynamic> json) => _Warehouse(
  warehouseId: json['warehouseId'] as String,
  operatorSiteId: json['operatorSiteId'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  active: json['active'] as bool,
);

Map<String, dynamic> _$WarehouseToJson(_Warehouse instance) =>
    <String, dynamic>{
      'warehouseId': instance.warehouseId,
      'operatorSiteId': instance.operatorSiteId,
      'code': instance.code,
      'name': instance.name,
      'active': instance.active,
    };
