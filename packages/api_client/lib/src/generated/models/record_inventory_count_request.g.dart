// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_inventory_count_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecordInventoryCountRequest _$RecordInventoryCountRequestFromJson(Map<String, dynamic> json) =>
    _RecordInventoryCountRequest(
      expectedVersion: (json['expectedVersion'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
    );

Map<String, dynamic> _$RecordInventoryCountRequestToJson(_RecordInventoryCountRequest instance) => <String, dynamic>{
  'expectedVersion': instance.expectedVersion,
  'quantity': instance.quantity,
};
