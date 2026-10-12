// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_reservation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockReservation _$StockReservationFromJson(Map<String, dynamic> json) => _StockReservation(
  allocations: (json['allocations'] as List<dynamic>)
      .map((e) => StockReservationAllocation.fromJson(e as Map<String, dynamic>))
      .toList(),
  reservationId: (json['reservationId'] as num).toInt(),
  voucherDetailId: (json['voucherDetailId'] as num).toInt(),
  stockBalanceId: (json['stockBalanceId'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
  consumedQuantity: (json['consumedQuantity'] as num).toInt(),
  released: json['released'] as bool,
  version: (json['version'] as num).toInt(),
);

Map<String, dynamic> _$StockReservationToJson(_StockReservation instance) => <String, dynamic>{
  'allocations': instance.allocations,
  'reservationId': instance.reservationId,
  'voucherDetailId': instance.voucherDetailId,
  'stockBalanceId': instance.stockBalanceId,
  'quantity': instance.quantity,
  'consumedQuantity': instance.consumedQuantity,
  'released': instance.released,
  'version': instance.version,
};
