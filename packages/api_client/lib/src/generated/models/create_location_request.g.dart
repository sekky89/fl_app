// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_location_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateLocationRequest _$CreateLocationRequestFromJson(
  Map<String, dynamic> json,
) => _CreateLocationRequest(
  warehouseId: json['warehouseId'] as String,
  parentLocationId: json['parentLocationId'] as String?,
  code: json['code'] as String,
  name: json['name'] as String,
  kind: CreateLocationRequestKind.fromJson(json['kind'] as String),
  active: json['active'] as bool,
);

Map<String, dynamic> _$CreateLocationRequestToJson(
  _CreateLocationRequest instance,
) => <String, dynamic>{
  'warehouseId': instance.warehouseId,
  'parentLocationId': instance.parentLocationId,
  'code': instance.code,
  'name': instance.name,
  'kind': _$CreateLocationRequestKindEnumMap[instance.kind]!,
  'active': instance.active,
};

const _$CreateLocationRequestKindEnumMap = {
  CreateLocationRequestKind.group: 'group',
  CreateLocationRequestKind.stock: 'stock',
  CreateLocationRequestKind.$unknown: r'$unknown',
};
