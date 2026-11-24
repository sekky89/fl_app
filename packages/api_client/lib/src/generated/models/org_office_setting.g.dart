// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'org_office_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrgOfficeSetting _$OrgOfficeSettingFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'orgOfficeId', 'code', 'value'],
    requiredKeys: const ['id', 'orgOfficeId', 'code', 'value'],
    disallowNullValues: const ['id', 'orgOfficeId', 'code', 'value'],
  );
  return OrgOfficeSetting(
    id: OrgOfficeSetting._read_id(json['id']),
    orgOfficeId: OrgOfficeSetting._read_orgOfficeId(json['orgOfficeId']),
    code: json['code'] as String,
    value: json['value'] as String,
  );
}

Map<String, dynamic> _$OrgOfficeSettingToJson(OrgOfficeSetting instance) => <String, dynamic>{
  'id': ?OrgOfficeSetting._write_id(instance.id),
  'orgOfficeId': ?OrgOfficeSetting._write_orgOfficeId(instance.orgOfficeId),
  'code': instance.code,
  'value': instance.value,
};
