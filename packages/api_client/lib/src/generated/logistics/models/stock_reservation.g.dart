// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_reservation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockReservation _$StockReservationFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'allocations',
      'reservationId',
      'voucherDetailId',
      'stockBalanceId',
      'quantity',
      'consumedQuantity',
      'released',
      'version',
    ],
    requiredKeys: const [
      'allocations',
      'reservationId',
      'voucherDetailId',
      'stockBalanceId',
      'quantity',
      'consumedQuantity',
      'released',
      'version',
    ],
    disallowNullValues: const [
      'allocations',
      'reservationId',
      'voucherDetailId',
      'stockBalanceId',
      'quantity',
      'consumedQuantity',
      'released',
      'version',
    ],
  );
  return StockReservation(
    allocations: (json['allocations'] as List<dynamic>)
        .map((e) => StockReservationAllocation.fromJson(e as Map<String, dynamic>))
        .toList(),
    reservationId: StockReservation._read_reservationId(json['reservationId']),
    voucherDetailId: StockReservation._read_voucherDetailId(json['voucherDetailId']),
    stockBalanceId: StockReservation._read_stockBalanceId(json['stockBalanceId']),
    quantity: StockReservation._read_quantity(json['quantity']),
    consumedQuantity: StockReservation._read_consumedQuantity(json['consumedQuantity']),
    released: json['released'] as bool,
    version: StockReservation._read_version(json['version']),
  );
}

Map<String, dynamic> _$StockReservationToJson(StockReservation instance) => <String, dynamic>{
  'allocations': instance.allocations.map((e) => e.toJson()).toList(),
  'reservationId': ?StockReservation._write_reservationId(instance.reservationId),
  'voucherDetailId': ?StockReservation._write_voucherDetailId(instance.voucherDetailId),
  'stockBalanceId': ?StockReservation._write_stockBalanceId(instance.stockBalanceId),
  'quantity': ?StockReservation._write_quantity(instance.quantity),
  'consumedQuantity': ?StockReservation._write_consumedQuantity(instance.consumedQuantity),
  'released': instance.released,
  'version': ?StockReservation._write_version(instance.version),
};
