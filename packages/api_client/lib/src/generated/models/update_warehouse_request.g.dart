// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_warehouse_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateWarehouseRequest _$UpdateWarehouseRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateWarehouseRequest(
  operatorSiteId: json['operatorSiteId'] as String?,
  code: json['code'] as String?,
  name: json['name'] as String?,
  active: json['active'] as bool?,
);

Map<String, dynamic> _$UpdateWarehouseRequestToJson(
  _UpdateWarehouseRequest instance,
) => <String, dynamic>{
  'operatorSiteId': instance.operatorSiteId,
  'code': instance.code,
  'name': instance.name,
  'active': instance.active,
};
