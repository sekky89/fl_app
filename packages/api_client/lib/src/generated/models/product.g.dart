// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  productId: json['productId'] as String,
  productFamilyId: json['productFamilyId'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  packageKind: json['packageKind'] as String,
  unitLabel: json['unitLabel'] as String,
  quantityScale: (json['quantityScale'] as num).toInt(),
  active: json['active'] as bool,
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'productId': instance.productId,
  'productFamilyId': instance.productFamilyId,
  'code': instance.code,
  'name': instance.name,
  'packageKind': instance.packageKind,
  'unitLabel': instance.unitLabel,
  'quantityScale': instance.quantityScale,
  'active': instance.active,
};
