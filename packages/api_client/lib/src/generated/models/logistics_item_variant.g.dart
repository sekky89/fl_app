// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_item_variant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogisticsItemVariant _$LogisticsItemVariantFromJson(Map<String, dynamic> json) => _LogisticsItemVariant(
  id: (json['id'] as num).toInt(),
  itemCode: json['itemCode'] as String,
  origin: json['origin'] as String?,
  specification: json['specification'] as String?,
  packageQuantity: (json['packageQuantity'] as num).toInt(),
);

Map<String, dynamic> _$LogisticsItemVariantToJson(_LogisticsItemVariant instance) => <String, dynamic>{
  'id': instance.id,
  'itemCode': instance.itemCode,
  'origin': instance.origin,
  'specification': instance.specification,
  'packageQuantity': instance.packageQuantity,
};
