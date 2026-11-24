// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'approve_inventory_count_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApproveInventoryCountRequest _$ApproveInventoryCountRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['expectedVersion'],
    requiredKeys: const ['expectedVersion'],
    disallowNullValues: const ['expectedVersion'],
  );
  return ApproveInventoryCountRequest(
    expectedVersion: ApproveInventoryCountRequest._read_expectedVersion(json['expectedVersion']),
  );
}

Map<String, dynamic> _$ApproveInventoryCountRequestToJson(ApproveInventoryCountRequest instance) => <String, dynamic>{
  'expectedVersion': ?ApproveInventoryCountRequest._write_expectedVersion(instance.expectedVersion),
};
