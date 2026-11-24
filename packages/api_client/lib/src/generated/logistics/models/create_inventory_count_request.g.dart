// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_inventory_count_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateInventoryCountRequest _$CreateInventoryCountRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['stockBalanceId'],
    requiredKeys: const ['stockBalanceId'],
    disallowNullValues: const ['stockBalanceId'],
  );
  return CreateInventoryCountRequest(
    stockBalanceId: CreateInventoryCountRequest._read_stockBalanceId(json['stockBalanceId']),
  );
}

Map<String, dynamic> _$CreateInventoryCountRequestToJson(CreateInventoryCountRequest instance) => <String, dynamic>{
  'stockBalanceId': ?CreateInventoryCountRequest._write_stockBalanceId(instance.stockBalanceId),
};
