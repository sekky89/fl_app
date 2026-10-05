// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_lot_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateLotRequest _$CreateLotRequestFromJson(Map<String, dynamic> json) =>
    _CreateLotRequest(
      productFamilyId: json['productFamilyId'] as String,
      code: json['code'] as String,
      expiresOn: json['expiresOn'] == null
          ? null
          : DateTime.parse(json['expiresOn'] as String),
      active: json['active'] as bool,
    );

Map<String, dynamic> _$CreateLotRequestToJson(_CreateLotRequest instance) =>
    <String, dynamic>{
      'productFamilyId': instance.productFamilyId,
      'code': instance.code,
      'expiresOn': instance.expiresOn?.toIso8601String(),
      'active': instance.active,
    };
