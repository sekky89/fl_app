// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Location _$LocationFromJson(Map<String, dynamic> json) => _Location(
  locationId: json['locationId'] as String,
  warehouseId: json['warehouseId'] as String,
  parentLocationId: json['parentLocationId'] as String?,
  code: json['code'] as String,
  name: json['name'] as String,
  kind: LocationKind.fromJson(json['kind'] as String),
  active: json['active'] as bool,
);

Map<String, dynamic> _$LocationToJson(_Location instance) => <String, dynamic>{
  'locationId': instance.locationId,
  'warehouseId': instance.warehouseId,
  'parentLocationId': instance.parentLocationId,
  'code': instance.code,
  'name': instance.name,
  'kind': _$LocationKindEnumMap[instance.kind]!,
  'active': instance.active,
};

const _$LocationKindEnumMap = {
  LocationKind.group: 'group',
  LocationKind.stock: 'stock',
  LocationKind.$unknown: r'$unknown',
};
