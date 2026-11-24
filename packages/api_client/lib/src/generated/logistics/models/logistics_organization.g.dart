// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_organization.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsOrganization _$LogisticsOrganizationFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'code', 'name'],
    requiredKeys: const ['id', 'code', 'name'],
    disallowNullValues: const ['id', 'code', 'name'],
  );
  return LogisticsOrganization(
    id: LogisticsOrganization._read_id(json['id']),
    code: json['code'] as String,
    name: json['name'] as String,
  );
}

Map<String, dynamic> _$LogisticsOrganizationToJson(LogisticsOrganization instance) => <String, dynamic>{
  'id': ?LogisticsOrganization._write_id(instance.id),
  'code': instance.code,
  'name': instance.name,
};
