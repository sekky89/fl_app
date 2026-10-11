// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'org_office.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrgOffice _$OrgOfficeFromJson(Map<String, dynamic> json) => _OrgOffice(
  id: (json['id'] as num).toInt(),
  orgId: (json['orgId'] as num).toInt(),
  code: json['code'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$OrgOfficeToJson(_OrgOffice instance) => <String, dynamic>{
  'id': instance.id,
  'orgId': instance.orgId,
  'code': instance.code,
  'name': instance.name,
};
