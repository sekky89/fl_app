// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'org_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrgSetting _$OrgSettingFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'orgId', 'code', 'value'],
    requiredKeys: const ['id', 'orgId', 'code', 'value'],
    disallowNullValues: const ['id', 'orgId', 'code', 'value'],
  );
  return OrgSetting(
    id: OrgSetting._read_id(json['id']),
    orgId: OrgSetting._read_orgId(json['orgId']),
    code: json['code'] as String,
    value: json['value'] as String,
  );
}

Map<String, dynamic> _$OrgSettingToJson(OrgSetting instance) => <String, dynamic>{
  'id': ?OrgSetting._write_id(instance.id),
  'orgId': ?OrgSetting._write_orgId(instance.orgId),
  'code': instance.code,
  'value': instance.value,
};
