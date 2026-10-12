// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_work_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogisticsWorkOrder _$LogisticsWorkOrderFromJson(Map<String, dynamic> json) => _LogisticsWorkOrder(
  upstreamWorkOrderId: (json['upstreamWorkOrderId'] as num?)?.toInt(),
  workOrderId: (json['workOrderId'] as num).toInt(),
  voucherDetailId: (json['voucherDetailId'] as num).toInt(),
  sortingMethod: json['sortingMethod'] == null
      ? null
      : LogisticsWorkOrderSortingMethod.fromJson(json['sortingMethod'] as String?),
  plannedQuantity: (json['plannedQuantity'] as num).toInt(),
  version: (json['version'] as num).toInt(),
  steps: (json['steps'] as List<dynamic>).map((e) => LogisticsWorkStep.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$LogisticsWorkOrderToJson(_LogisticsWorkOrder instance) => <String, dynamic>{
  'upstreamWorkOrderId': instance.upstreamWorkOrderId,
  'workOrderId': instance.workOrderId,
  'voucherDetailId': instance.voucherDetailId,
  'sortingMethod': _$LogisticsWorkOrderSortingMethodEnumMap[instance.sortingMethod],
  'plannedQuantity': instance.plannedQuantity,
  'version': instance.version,
  'steps': instance.steps,
};

const _$LogisticsWorkOrderSortingMethodEnumMap = {
  LogisticsWorkOrderSortingMethod.labelingAndSorting: 'labeling_and_sorting',
  LogisticsWorkOrderSortingMethod.containerSorting: 'container_sorting',
  LogisticsWorkOrderSortingMethod.valueNull: null,
  LogisticsWorkOrderSortingMethod.$unknown: r'$unknown',
};
