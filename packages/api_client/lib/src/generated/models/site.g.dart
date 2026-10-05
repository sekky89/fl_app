// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'site.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Site _$SiteFromJson(Map<String, dynamic> json) => _Site(
  siteId: json['siteId'] as String,
  partyId: json['partyId'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  active: json['active'] as bool,
);

Map<String, dynamic> _$SiteToJson(_Site instance) => <String, dynamic>{
  'siteId': instance.siteId,
  'partyId': instance.partyId,
  'code': instance.code,
  'name': instance.name,
  'active': instance.active,
};
