// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_reservation_allocation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockReservationAllocation _$StockReservationAllocationFromJson(Map<String, dynamic> json) =>
    _StockReservationAllocation(
      stockBalanceId: (json['stockBalanceId'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$StockReservationAllocationToJson(_StockReservationAllocation instance) => <String, dynamic>{
  'stockBalanceId': instance.stockBalanceId,
  'quantity': instance.quantity,
};
