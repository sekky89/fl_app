// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_family.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductFamily _$ProductFamilyFromJson(Map<String, dynamic> json) =>
    _ProductFamily(
      productFamilyId: json['productFamilyId'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      active: json['active'] as bool,
    );

Map<String, dynamic> _$ProductFamilyToJson(_ProductFamily instance) =>
    <String, dynamic>{
      'productFamilyId': instance.productFamilyId,
      'code': instance.code,
      'name': instance.name,
      'active': instance.active,
    };
