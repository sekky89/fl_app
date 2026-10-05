// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_location_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateLocationRequest _$UpdateLocationRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateLocationRequest(
  warehouseId: json['warehouseId'] as String?,
  parentLocationId: json['parentLocationId'] as String?,
  code: json['code'] as String?,
  name: json['name'] as String?,
  kind: json['kind'] == null
      ? null
      : UpdateLocationRequestKind.fromJson(json['kind'] as String),
  active: json['active'] as bool?,
);

Map<String, dynamic> _$UpdateLocationRequestToJson(
  _UpdateLocationRequest instance,
) => <String, dynamic>{
  'warehouseId': instance.warehouseId,
  'parentLocationId': instance.parentLocationId,
  'code': instance.code,
  'name': instance.name,
  'kind': _$UpdateLocationRequestKindEnumMap[instance.kind],
  'active': instance.active,
};

const _$UpdateLocationRequestKindEnumMap = {
  UpdateLocationRequestKind.group: 'group',
  UpdateLocationRequestKind.stock: 'stock',
  UpdateLocationRequestKind.$unknown: r'$unknown',
};
