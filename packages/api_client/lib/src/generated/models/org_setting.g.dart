// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'org_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrgSetting _$OrgSettingFromJson(Map<String, dynamic> json) => _OrgSetting(
  id: (json['id'] as num).toInt(),
  orgId: (json['orgId'] as num).toInt(),
  code: json['code'] as String,
  value: json['value'] as String,
);

Map<String, dynamic> _$OrgSettingToJson(_OrgSetting instance) => <String, dynamic>{
  'id': instance.id,
  'orgId': instance.orgId,
  'code': instance.code,
  'value': instance.value,
};
