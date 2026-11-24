// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_item_variant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsItemVariant _$LogisticsItemVariantFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'itemCode', 'origin', 'specification', 'packageQuantity'],
    requiredKeys: const ['id', 'itemCode', 'origin', 'specification', 'packageQuantity'],
    disallowNullValues: const ['id', 'itemCode', 'packageQuantity'],
  );
  return LogisticsItemVariant(
    id: LogisticsItemVariant._read_id(json['id']),
    itemCode: json['itemCode'] as String,
    origin: json['origin'] as String?,
    specification: json['specification'] as String?,
    packageQuantity: LogisticsItemVariant._read_packageQuantity(json['packageQuantity']),
  );
}

Map<String, dynamic> _$LogisticsItemVariantToJson(LogisticsItemVariant instance) => <String, dynamic>{
  'id': ?LogisticsItemVariant._write_id(instance.id),
  'itemCode': instance.itemCode,
  'origin': instance.origin,
  'specification': instance.specification,
  'packageQuantity': ?LogisticsItemVariant._write_packageQuantity(instance.packageQuantity),
};
