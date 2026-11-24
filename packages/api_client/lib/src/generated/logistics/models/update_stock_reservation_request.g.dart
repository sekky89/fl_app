// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_stock_reservation_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateStockReservationRequest _$UpdateStockReservationRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['expectedVersion', 'quantity'],
    requiredKeys: const ['expectedVersion', 'quantity'],
    disallowNullValues: const ['expectedVersion', 'quantity'],
  );
  return UpdateStockReservationRequest(
    expectedVersion: UpdateStockReservationRequest._read_expectedVersion(json['expectedVersion']),
    quantity: UpdateStockReservationRequest._read_quantity(json['quantity']),
  );
}

Map<String, dynamic> _$UpdateStockReservationRequestToJson(UpdateStockReservationRequest instance) => <String, dynamic>{
  'expectedVersion': ?UpdateStockReservationRequest._write_expectedVersion(instance.expectedVersion),
  'quantity': ?UpdateStockReservationRequest._write_quantity(instance.quantity),
};
