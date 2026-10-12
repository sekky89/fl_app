// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_stock_reservation_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateStockReservationRequest _$CreateStockReservationRequestFromJson(Map<String, dynamic> json) =>
    _CreateStockReservationRequest(
      voucherDetailId: (json['voucherDetailId'] as num).toInt(),
      stockBalanceId: (json['stockBalanceId'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$CreateStockReservationRequestToJson(_CreateStockReservationRequest instance) =>
    <String, dynamic>{
      'voucherDetailId': instance.voucherDetailId,
      'stockBalanceId': instance.stockBalanceId,
      'quantity': instance.quantity,
    };
