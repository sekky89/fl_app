// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_count_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryCountPage _$InventoryCountPageFromJson(Map<String, dynamic> json) => _InventoryCountPage(
  items: (json['items'] as List<dynamic>).map((e) => InventoryCount.fromJson(e as Map<String, dynamic>)).toList(),
  nextAfterId: (json['nextAfterId'] as num?)?.toInt(),
);

Map<String, dynamic> _$InventoryCountPageToJson(_InventoryCountPage instance) => <String, dynamic>{
  'items': instance.items,
  'nextAfterId': instance.nextAfterId,
};
