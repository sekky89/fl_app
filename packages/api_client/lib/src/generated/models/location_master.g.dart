// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_master.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationMaster _$LocationMasterFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['name', 'id', 'parentLocationId'],
    requiredKeys: const ['name', 'id', 'parentLocationId'],
    disallowNullValues: const ['id'],
  );
  return LocationMaster(
    name: json['name'] as String?,
    id: LocationMaster._read_id(json['id']),
    parentLocationId: LocationMaster._read_parentLocationId(json['parentLocationId']),
  );
}

Map<String, dynamic> _$LocationMasterToJson(LocationMaster instance) => <String, dynamic>{
  'name': instance.name,
  'id': ?LocationMaster._write_id(instance.id),
  'parentLocationId': LocationMaster._write_parentLocationId(instance.parentLocationId),
};
