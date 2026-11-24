// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_office.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsOffice _$LogisticsOfficeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'orgId', 'code', 'name'],
    requiredKeys: const ['id', 'orgId', 'code', 'name'],
    disallowNullValues: const ['id', 'orgId', 'code', 'name'],
  );
  return LogisticsOffice(
    id: LogisticsOffice._read_id(json['id']),
    orgId: LogisticsOffice._read_orgId(json['orgId']),
    code: json['code'] as String,
    name: json['name'] as String,
  );
}

Map<String, dynamic> _$LogisticsOfficeToJson(LogisticsOffice instance) => <String, dynamic>{
  'id': ?LogisticsOffice._write_id(instance.id),
  'orgId': ?LogisticsOffice._write_orgId(instance.orgId),
  'code': instance.code,
  'name': instance.name,
};
