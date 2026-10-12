// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_office.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogisticsOffice _$LogisticsOfficeFromJson(Map<String, dynamic> json) => _LogisticsOffice(
  id: (json['id'] as num).toInt(),
  orgId: (json['orgId'] as num).toInt(),
  code: json['code'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$LogisticsOfficeToJson(_LogisticsOffice instance) => <String, dynamic>{
  'id': instance.id,
  'orgId': instance.orgId,
  'code': instance.code,
  'name': instance.name,
};
