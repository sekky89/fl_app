// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Item _$ItemFromJson(Map<String, dynamic> json) => _Item(
  itemCategoryId: (json['itemCategoryId'] as num).toInt(),
  code: json['code'] as String,
  weightType: ItemWeightType.fromJson(json['weightType'] as String),
  id: (json['id'] as num).toInt(),
);

Map<String, dynamic> _$ItemToJson(_Item instance) => <String, dynamic>{
  'itemCategoryId': instance.itemCategoryId,
  'code': instance.code,
  'weightType': _$ItemWeightTypeEnumMap[instance.weightType]!,
  'id': instance.id,
};

const _$ItemWeightTypeEnumMap = {
  ItemWeightType.fixed: 'fixed',
  ItemWeightType.variable: 'variable',
  ItemWeightType.$unknown: r'$unknown',
};
