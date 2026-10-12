// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryCount _$InventoryCountFromJson(Map<String, dynamic> json) => _InventoryCount(
  inventoryCountId: (json['inventoryCountId'] as num).toInt(),
  stockBalanceId: (json['stockBalanceId'] as num).toInt(),
  baselineQuantity: (json['baselineQuantity'] as num).toInt(),
  countedQuantity: (json['countedQuantity'] as num?)?.toInt(),
  version: (json['version'] as num).toInt(),
  approvedAt: json['approvedAt'] == null ? null : DateTime.parse(json['approvedAt'] as String),
);

Map<String, dynamic> _$InventoryCountToJson(_InventoryCount instance) => <String, dynamic>{
  'inventoryCountId': instance.inventoryCountId,
  'stockBalanceId': instance.stockBalanceId,
  'baselineQuantity': instance.baselineQuantity,
  'countedQuantity': instance.countedQuantity,
  'version': instance.version,
  'approvedAt': instance.approvedAt?.toIso8601String(),
};
