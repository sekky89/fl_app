// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['itemCategoryId', 'code', 'weightType', 'id'],
    requiredKeys: const ['itemCategoryId', 'code', 'weightType', 'id'],
    disallowNullValues: const ['itemCategoryId', 'code', 'weightType', 'id'],
  );
  return Item(
    itemCategoryId: Item._read_itemCategoryId(json['itemCategoryId']),
    code: json['code'] as String,
    weightType: Item._read_weightType(json['weightType']),
    id: Item._read_id(json['id']),
  );
}

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
  'itemCategoryId': ?Item._write_itemCategoryId(instance.itemCategoryId),
  'code': instance.code,
  'weightType': ?Item._write_weightType(instance.weightType),
  'id': ?Item._write_id(instance.id),
};
