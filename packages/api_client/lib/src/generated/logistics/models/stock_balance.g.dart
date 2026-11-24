// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_balance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockBalance _$StockBalanceFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'stockBalanceId',
      'ownerOrgId',
      'itemVariantId',
      'locationId',
      'lotId',
      'stockStatusId',
      'quantity',
      'reservedQuantity',
      'availableQuantity',
    ],
    requiredKeys: const [
      'stockBalanceId',
      'ownerOrgId',
      'itemVariantId',
      'locationId',
      'lotId',
      'stockStatusId',
      'quantity',
      'reservedQuantity',
      'availableQuantity',
    ],
    disallowNullValues: const [
      'stockBalanceId',
      'ownerOrgId',
      'itemVariantId',
      'locationId',
      'lotId',
      'stockStatusId',
      'quantity',
      'reservedQuantity',
      'availableQuantity',
    ],
  );
  return StockBalance(
    stockBalanceId: StockBalance._read_stockBalanceId(json['stockBalanceId']),
    ownerOrgId: StockBalance._read_ownerOrgId(json['ownerOrgId']),
    itemVariantId: StockBalance._read_itemVariantId(json['itemVariantId']),
    locationId: StockBalance._read_locationId(json['locationId']),
    lotId: StockBalance._read_lotId(json['lotId']),
    stockStatusId: StockBalance._read_stockStatusId(json['stockStatusId']),
    quantity: StockBalance._read_quantity(json['quantity']),
    reservedQuantity: StockBalance._read_reservedQuantity(json['reservedQuantity']),
    availableQuantity: StockBalance._read_availableQuantity(json['availableQuantity']),
  );
}

Map<String, dynamic> _$StockBalanceToJson(StockBalance instance) => <String, dynamic>{
  'stockBalanceId': ?StockBalance._write_stockBalanceId(instance.stockBalanceId),
  'ownerOrgId': ?StockBalance._write_ownerOrgId(instance.ownerOrgId),
  'itemVariantId': ?StockBalance._write_itemVariantId(instance.itemVariantId),
  'locationId': ?StockBalance._write_locationId(instance.locationId),
  'lotId': ?StockBalance._write_lotId(instance.lotId),
  'stockStatusId': ?StockBalance._write_stockStatusId(instance.stockStatusId),
  'quantity': ?StockBalance._write_quantity(instance.quantity),
  'reservedQuantity': ?StockBalance._write_reservedQuantity(instance.reservedQuantity),
  'availableQuantity': ?StockBalance._write_availableQuantity(instance.availableQuantity),
};
