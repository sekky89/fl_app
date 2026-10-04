// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_site_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateSiteRequest _$UpdateSiteRequestFromJson(Map<String, dynamic> json) =>
    _UpdateSiteRequest(
      partyId: json['partyId'] as String?,
      code: json['code'] as String?,
      name: json['name'] as String?,
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$UpdateSiteRequestToJson(_UpdateSiteRequest instance) =>
    <String, dynamic>{
      'partyId': instance.partyId,
      'code': instance.code,
      'name': instance.name,
      'active': instance.active,
    };
