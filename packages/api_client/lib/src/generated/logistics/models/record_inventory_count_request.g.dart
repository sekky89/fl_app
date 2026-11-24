// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_inventory_count_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordInventoryCountRequest _$RecordInventoryCountRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['expectedVersion', 'quantity'],
    requiredKeys: const ['expectedVersion', 'quantity'],
    disallowNullValues: const ['expectedVersion', 'quantity'],
  );
  return RecordInventoryCountRequest(
    expectedVersion: RecordInventoryCountRequest._read_expectedVersion(json['expectedVersion']),
    quantity: RecordInventoryCountRequest._read_quantity(json['quantity']),
  );
}

Map<String, dynamic> _$RecordInventoryCountRequestToJson(RecordInventoryCountRequest instance) => <String, dynamic>{
  'expectedVersion': ?RecordInventoryCountRequest._write_expectedVersion(instance.expectedVersion),
  'quantity': ?RecordInventoryCountRequest._write_quantity(instance.quantity),
};
