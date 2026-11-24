// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'org_office.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrgOffice _$OrgOfficeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'orgId', 'code', 'name'],
    requiredKeys: const ['id', 'orgId', 'code', 'name'],
    disallowNullValues: const ['id', 'orgId', 'code', 'name'],
  );
  return OrgOffice(
    id: OrgOffice._read_id(json['id']),
    orgId: OrgOffice._read_orgId(json['orgId']),
    code: json['code'] as String,
    name: json['name'] as String,
  );
}

Map<String, dynamic> _$OrgOfficeToJson(OrgOffice instance) => <String, dynamic>{
  'id': ?OrgOffice._write_id(instance.id),
  'orgId': ?OrgOffice._write_orgId(instance.orgId),
  'code': instance.code,
  'name': instance.name,
};
