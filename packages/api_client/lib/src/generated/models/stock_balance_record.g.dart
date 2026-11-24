// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_balance_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockBalanceRecord _$StockBalanceRecordFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['id', 'ownerOrgId', 'itemVariantId', 'locationId', 'lotId', 'stockStatusId'],
    requiredKeys: const ['id', 'ownerOrgId', 'itemVariantId', 'locationId', 'lotId', 'stockStatusId'],
    disallowNullValues: const ['id', 'ownerOrgId', 'itemVariantId', 'locationId', 'lotId', 'stockStatusId'],
  );
  return StockBalanceRecord(
    id: StockBalanceRecord._read_id(json['id']),
    ownerOrgId: StockBalanceRecord._read_ownerOrgId(json['ownerOrgId']),
    itemVariantId: StockBalanceRecord._read_itemVariantId(json['itemVariantId']),
    locationId: StockBalanceRecord._read_locationId(json['locationId']),
    lotId: StockBalanceRecord._read_lotId(json['lotId']),
    stockStatusId: StockBalanceRecord._read_stockStatusId(json['stockStatusId']),
  );
}

Map<String, dynamic> _$StockBalanceRecordToJson(StockBalanceRecord instance) => <String, dynamic>{
  'id': ?StockBalanceRecord._write_id(instance.id),
  'ownerOrgId': ?StockBalanceRecord._write_ownerOrgId(instance.ownerOrgId),
  'itemVariantId': ?StockBalanceRecord._write_itemVariantId(instance.itemVariantId),
  'locationId': ?StockBalanceRecord._write_locationId(instance.locationId),
  'lotId': ?StockBalanceRecord._write_lotId(instance.lotId),
  'stockStatusId': ?StockBalanceRecord._write_stockStatusId(instance.stockStatusId),
};
