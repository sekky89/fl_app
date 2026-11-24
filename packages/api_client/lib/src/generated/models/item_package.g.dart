// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_package.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemPackage _$ItemPackageFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'id',
      'itemId',
      'packageUnitId',
      'packageQuantity',
      'contentUnitId',
      'janCode',
      'itfCode',
      'gtin',
    ],
    requiredKeys: const [
      'id',
      'itemId',
      'packageUnitId',
      'packageQuantity',
      'contentUnitId',
      'janCode',
      'itfCode',
      'gtin',
    ],
    disallowNullValues: const ['id', 'itemId', 'packageUnitId', 'packageQuantity', 'contentUnitId'],
  );
  return ItemPackage(
    id: ItemPackage._read_id(json['id']),
    itemId: ItemPackage._read_itemId(json['itemId']),
    packageUnitId: ItemPackage._read_packageUnitId(json['packageUnitId']),
    packageQuantity: ItemPackage._read_packageQuantity(json['packageQuantity']),
    contentUnitId: ItemPackage._read_contentUnitId(json['contentUnitId']),
    janCode: json['janCode'] as String?,
    itfCode: json['itfCode'] as String?,
    gtin: json['gtin'] as String?,
  );
}

Map<String, dynamic> _$ItemPackageToJson(ItemPackage instance) => <String, dynamic>{
  'id': ?ItemPackage._write_id(instance.id),
  'itemId': ?ItemPackage._write_itemId(instance.itemId),
  'packageUnitId': ?ItemPackage._write_packageUnitId(instance.packageUnitId),
  'packageQuantity': ?ItemPackage._write_packageQuantity(instance.packageQuantity),
  'contentUnitId': ?ItemPackage._write_contentUnitId(instance.contentUnitId),
  'janCode': instance.janCode,
  'itfCode': instance.itfCode,
  'gtin': instance.gtin,
};
