// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_count_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryCountPage _$InventoryCountPageFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['items', 'nextAfterId'],
    requiredKeys: const ['items', 'nextAfterId'],
    disallowNullValues: const ['items'],
  );
  return InventoryCountPage(
    items: (json['items'] as List<dynamic>).map((e) => InventoryCount.fromJson(e as Map<String, dynamic>)).toList(),
    nextAfterId: InventoryCountPage._read_nextAfterId(json['nextAfterId']),
  );
}

Map<String, dynamic> _$InventoryCountPageToJson(InventoryCountPage instance) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextAfterId': InventoryCountPage._write_nextAfterId(instance.nextAfterId),
};
