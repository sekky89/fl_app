// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_site_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateSiteRequest _$CreateSiteRequestFromJson(Map<String, dynamic> json) =>
    _CreateSiteRequest(
      partyId: json['partyId'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      active: json['active'] as bool,
    );

Map<String, dynamic> _$CreateSiteRequestToJson(_CreateSiteRequest instance) =>
    <String, dynamic>{
      'partyId': instance.partyId,
      'code': instance.code,
      'name': instance.name,
      'active': instance.active,
    };
