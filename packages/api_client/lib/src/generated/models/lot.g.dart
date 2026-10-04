// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Lot _$LotFromJson(Map<String, dynamic> json) => _Lot(
  lotId: json['lotId'] as String,
  productFamilyId: json['productFamilyId'] as String,
  code: json['code'] as String,
  expiresOn: json['expiresOn'] == null
      ? null
      : DateTime.parse(json['expiresOn'] as String),
  active: json['active'] as bool,
);

Map<String, dynamic> _$LotToJson(_Lot instance) => <String, dynamic>{
  'lotId': instance.lotId,
  'productFamilyId': instance.productFamilyId,
  'code': instance.code,
  'expiresOn': instance.expiresOn?.toIso8601String(),
  'active': instance.active,
};
