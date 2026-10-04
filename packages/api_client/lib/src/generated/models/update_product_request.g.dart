// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateProductRequest _$UpdateProductRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateProductRequest(
  productFamilyId: json['productFamilyId'] as String?,
  code: json['code'] as String?,
  name: json['name'] as String?,
  packageKind: json['packageKind'] as String?,
  unitLabel: json['unitLabel'] as String?,
  quantityScale: (json['quantityScale'] as num?)?.toInt(),
  active: json['active'] as bool?,
);

Map<String, dynamic> _$UpdateProductRequestToJson(
  _UpdateProductRequest instance,
) => <String, dynamic>{
  'productFamilyId': instance.productFamilyId,
  'code': instance.code,
  'name': instance.name,
  'packageKind': instance.packageKind,
  'unitLabel': instance.unitLabel,
  'quantityScale': instance.quantityScale,
  'active': instance.active,
};
