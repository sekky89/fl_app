// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_lot_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateLotRequest _$UpdateLotRequestFromJson(Map<String, dynamic> json) =>
    _UpdateLotRequest(
      productFamilyId: json['productFamilyId'] as String?,
      code: json['code'] as String?,
      expiresOn: json['expiresOn'] == null
          ? null
          : DateTime.parse(json['expiresOn'] as String),
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$UpdateLotRequestToJson(_UpdateLotRequest instance) =>
    <String, dynamic>{
      'productFamilyId': instance.productFamilyId,
      'code': instance.code,
      'expiresOn': instance.expiresOn?.toIso8601String(),
      'active': instance.active,
    };
