// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_count.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryCount _$InventoryCountFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'inventoryCountId',
      'stockBalanceId',
      'baselineQuantity',
      'countedQuantity',
      'version',
      'approvedAt',
    ],
    requiredKeys: const [
      'inventoryCountId',
      'stockBalanceId',
      'baselineQuantity',
      'countedQuantity',
      'version',
      'approvedAt',
    ],
    disallowNullValues: const ['inventoryCountId', 'stockBalanceId', 'baselineQuantity', 'version'],
  );
  return InventoryCount(
    inventoryCountId: InventoryCount._read_inventoryCountId(json['inventoryCountId']),
    stockBalanceId: InventoryCount._read_stockBalanceId(json['stockBalanceId']),
    baselineQuantity: InventoryCount._read_baselineQuantity(json['baselineQuantity']),
    countedQuantity: InventoryCount._read_countedQuantity(json['countedQuantity']),
    version: InventoryCount._read_version(json['version']),
    approvedAt: InventoryCount._read_approvedAt(json['approvedAt']),
  );
}

Map<String, dynamic> _$InventoryCountToJson(InventoryCount instance) => <String, dynamic>{
  'inventoryCountId': ?InventoryCount._write_inventoryCountId(instance.inventoryCountId),
  'stockBalanceId': ?InventoryCount._write_stockBalanceId(instance.stockBalanceId),
  'baselineQuantity': ?InventoryCount._write_baselineQuantity(instance.baselineQuantity),
  'countedQuantity': InventoryCount._write_countedQuantity(instance.countedQuantity),
  'version': ?InventoryCount._write_version(instance.version),
  'approvedAt': InventoryCount._write_approvedAt(instance.approvedAt),
};
