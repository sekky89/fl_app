// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_package.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemPackage _$ItemPackageFromJson(Map<String, dynamic> json) => _ItemPackage(
  id: (json['id'] as num).toInt(),
  itemId: (json['itemId'] as num).toInt(),
  packageUnitId: (json['packageUnitId'] as num).toInt(),
  packageQuantity: (json['packageQuantity'] as num).toInt(),
  contentUnitId: (json['contentUnitId'] as num).toInt(),
  janCode: json['janCode'] as String?,
  itfCode: json['itfCode'] as String?,
  gtin: json['gtin'] as String?,
);

Map<String, dynamic> _$ItemPackageToJson(_ItemPackage instance) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'packageUnitId': instance.packageUnitId,
  'packageQuantity': instance.packageQuantity,
  'contentUnitId': instance.contentUnitId,
  'janCode': instance.janCode,
  'itfCode': instance.itfCode,
  'gtin': instance.gtin,
};
