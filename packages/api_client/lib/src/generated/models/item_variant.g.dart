// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_variant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemVariant _$ItemVariantFromJson(Map<String, dynamic> json) => _ItemVariant(
  id: (json['id'] as num).toInt(),
  itemPackageId: (json['itemPackageId'] as num).toInt(),
  origin: json['origin'] as String?,
  specification: json['specification'] as String?,
);

Map<String, dynamic> _$ItemVariantToJson(_ItemVariant instance) => <String, dynamic>{
  'id': instance.id,
  'itemPackageId': instance.itemPackageId,
  'origin': instance.origin,
  'specification': instance.specification,
};
