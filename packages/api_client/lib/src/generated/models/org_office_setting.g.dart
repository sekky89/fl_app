// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'org_office_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrgOfficeSetting _$OrgOfficeSettingFromJson(Map<String, dynamic> json) => _OrgOfficeSetting(
  id: (json['id'] as num).toInt(),
  orgOfficeId: (json['orgOfficeId'] as num).toInt(),
  code: json['code'] as String,
  value: json['value'] as String,
);

Map<String, dynamic> _$OrgOfficeSettingToJson(_OrgOfficeSetting instance) => <String, dynamic>{
  'id': instance.id,
  'orgOfficeId': instance.orgOfficeId,
  'code': instance.code,
  'value': instance.value,
};
