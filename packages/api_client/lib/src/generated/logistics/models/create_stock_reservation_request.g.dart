// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_stock_reservation_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateStockReservationRequest _$CreateStockReservationRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['voucherDetailId', 'stockBalanceId', 'quantity'],
    requiredKeys: const ['voucherDetailId', 'stockBalanceId', 'quantity'],
    disallowNullValues: const ['voucherDetailId', 'stockBalanceId', 'quantity'],
  );
  return CreateStockReservationRequest(
    voucherDetailId: CreateStockReservationRequest._read_voucherDetailId(json['voucherDetailId']),
    stockBalanceId: CreateStockReservationRequest._read_stockBalanceId(json['stockBalanceId']),
    quantity: CreateStockReservationRequest._read_quantity(json['quantity']),
  );
}

Map<String, dynamic> _$CreateStockReservationRequestToJson(CreateStockReservationRequest instance) => <String, dynamic>{
  'voucherDetailId': ?CreateStockReservationRequest._write_voucherDetailId(instance.voucherDetailId),
  'stockBalanceId': ?CreateStockReservationRequest._write_stockBalanceId(instance.stockBalanceId),
  'quantity': ?CreateStockReservationRequest._write_quantity(instance.quantity),
};
