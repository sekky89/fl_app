// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_warehouse_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateWarehouseRequest _$CreateWarehouseRequestFromJson(
  Map<String, dynamic> json,
) => _CreateWarehouseRequest(
  operatorSiteId: json['operatorSiteId'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  active: json['active'] as bool,
);

Map<String, dynamic> _$CreateWarehouseRequestToJson(
  _CreateWarehouseRequest instance,
) => <String, dynamic>{
  'operatorSiteId': instance.operatorSiteId,
  'code': instance.code,
  'name': instance.name,
  'active': instance.active,
};
