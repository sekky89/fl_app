// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_stock_reservation_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateStockReservationRequest _$UpdateStockReservationRequestFromJson(Map<String, dynamic> json) =>
    _UpdateStockReservationRequest(
      expectedVersion: (json['expectedVersion'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$UpdateStockReservationRequestToJson(_UpdateStockReservationRequest instance) =>
    <String, dynamic>{'expectedVersion': instance.expectedVersion, 'quantity': instance.quantity};
