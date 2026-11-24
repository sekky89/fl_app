// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_work_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsWorkOrder _$LogisticsWorkOrderFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'upstreamWorkOrderId',
      'workOrderId',
      'voucherDetailId',
      'sortingMethod',
      'plannedQuantity',
      'version',
      'steps',
    ],
    requiredKeys: const [
      'upstreamWorkOrderId',
      'workOrderId',
      'voucherDetailId',
      'sortingMethod',
      'plannedQuantity',
      'version',
      'steps',
    ],
    disallowNullValues: const ['workOrderId', 'voucherDetailId', 'plannedQuantity', 'version', 'steps'],
  );
  return LogisticsWorkOrder(
    upstreamWorkOrderId: LogisticsWorkOrder._read_upstreamWorkOrderId(json['upstreamWorkOrderId']),
    workOrderId: LogisticsWorkOrder._read_workOrderId(json['workOrderId']),
    voucherDetailId: LogisticsWorkOrder._read_voucherDetailId(json['voucherDetailId']),
    sortingMethod: LogisticsWorkOrder._read_sortingMethod(json['sortingMethod']),
    plannedQuantity: LogisticsWorkOrder._read_plannedQuantity(json['plannedQuantity']),
    version: LogisticsWorkOrder._read_version(json['version']),
    steps: (json['steps'] as List<dynamic>).map((e) => LogisticsWorkStep.fromJson(e as Map<String, dynamic>)).toList(),
  );
}

Map<String, dynamic> _$LogisticsWorkOrderToJson(LogisticsWorkOrder instance) => <String, dynamic>{
  'upstreamWorkOrderId': LogisticsWorkOrder._write_upstreamWorkOrderId(instance.upstreamWorkOrderId),
  'workOrderId': ?LogisticsWorkOrder._write_workOrderId(instance.workOrderId),
  'voucherDetailId': ?LogisticsWorkOrder._write_voucherDetailId(instance.voucherDetailId),
  'sortingMethod': LogisticsWorkOrder._write_sortingMethod(instance.sortingMethod),
  'plannedQuantity': ?LogisticsWorkOrder._write_plannedQuantity(instance.plannedQuantity),
  'version': ?LogisticsWorkOrder._write_version(instance.version),
  'steps': instance.steps.map((e) => e.toJson()).toList(),
};
