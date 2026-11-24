// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_work_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsWorkResult _$LogisticsWorkResultFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['workResultId', 'workOrderId', 'workKind', 'quantity'],
    requiredKeys: const ['workResultId', 'workOrderId', 'workKind', 'quantity'],
    disallowNullValues: const ['workResultId', 'workOrderId', 'workKind', 'quantity'],
  );
  return LogisticsWorkResult(
    workResultId: LogisticsWorkResult._read_workResultId(json['workResultId']),
    workOrderId: LogisticsWorkResult._read_workOrderId(json['workOrderId']),
    workKind: LogisticsWorkResult._read_workKind(json['workKind']),
    quantity: LogisticsWorkResult._read_quantity(json['quantity']),
  );
}

Map<String, dynamic> _$LogisticsWorkResultToJson(LogisticsWorkResult instance) => <String, dynamic>{
  'workResultId': ?LogisticsWorkResult._write_workResultId(instance.workResultId),
  'workOrderId': ?LogisticsWorkResult._write_workOrderId(instance.workOrderId),
  'workKind': ?LogisticsWorkResult._write_workKind(instance.workKind),
  'quantity': ?LogisticsWorkResult._write_quantity(instance.quantity),
};
