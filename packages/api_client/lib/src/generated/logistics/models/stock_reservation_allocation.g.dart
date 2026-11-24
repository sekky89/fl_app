// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_reservation_allocation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockReservationAllocation _$StockReservationAllocationFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['stockBalanceId', 'quantity'],
    requiredKeys: const ['stockBalanceId', 'quantity'],
    disallowNullValues: const ['stockBalanceId', 'quantity'],
  );
  return StockReservationAllocation(
    stockBalanceId: StockReservationAllocation._read_stockBalanceId(json['stockBalanceId']),
    quantity: StockReservationAllocation._read_quantity(json['quantity']),
  );
}

Map<String, dynamic> _$StockReservationAllocationToJson(StockReservationAllocation instance) => <String, dynamic>{
  'stockBalanceId': ?StockReservationAllocation._write_stockBalanceId(instance.stockBalanceId),
  'quantity': ?StockReservationAllocation._write_quantity(instance.quantity),
};
