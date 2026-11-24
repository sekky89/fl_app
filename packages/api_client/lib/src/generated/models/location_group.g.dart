// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_group.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationGroup _$LocationGroupFromJson(Map<String, dynamic> json) {
  $checkKeys(json, allowedKeys: const ['id'], requiredKeys: const ['id'], disallowNullValues: const ['id']);
  return LocationGroup(id: LocationGroup._read_id(json['id']));
}

Map<String, dynamic> _$LocationGroupToJson(LocationGroup instance) => <String, dynamic>{
  'id': ?LocationGroup._write_id(instance.id),
};
