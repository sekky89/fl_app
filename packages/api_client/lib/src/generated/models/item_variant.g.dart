// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_variant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemVariant _$ItemVariantFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'itemPackageId', 'origin', 'specification'],
    requiredKeys: const ['id', 'itemPackageId', 'origin', 'specification'],
    disallowNullValues: const ['id', 'itemPackageId'],
  );
  return ItemVariant(
    id: ItemVariant._read_id(json['id']),
    itemPackageId: ItemVariant._read_itemPackageId(json['itemPackageId']),
    origin: json['origin'] as String?,
    specification: json['specification'] as String?,
  );
}

Map<String, dynamic> _$ItemVariantToJson(ItemVariant instance) => <String, dynamic>{
  'id': ?ItemVariant._write_id(instance.id),
  'itemPackageId': ?ItemVariant._write_itemPackageId(instance.itemPackageId),
  'origin': instance.origin,
  'specification': instance.specification,
};
