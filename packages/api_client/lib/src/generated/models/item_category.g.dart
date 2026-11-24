// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemCategory _$ItemCategoryFromJson(Map<String, dynamic> json) {
  $checkKeys(json, allowedKeys: const ['id'], requiredKeys: const ['id'], disallowNullValues: const ['id']);
  return ItemCategory(id: ItemCategory._read_id(json['id']));
}

Map<String, dynamic> _$ItemCategoryToJson(ItemCategory instance) => <String, dynamic>{
  'id': ?ItemCategory._write_id(instance.id),
};
