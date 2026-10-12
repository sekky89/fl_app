// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_work_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogisticsWorkResult _$LogisticsWorkResultFromJson(Map<String, dynamic> json) => _LogisticsWorkResult(
  workResultId: (json['workResultId'] as num).toInt(),
  workOrderId: (json['workOrderId'] as num).toInt(),
  workKind: LogisticsWorkResultWorkKind.fromJson(json['workKind'] as String),
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$LogisticsWorkResultToJson(_LogisticsWorkResult instance) => <String, dynamic>{
  'workResultId': instance.workResultId,
  'workOrderId': instance.workOrderId,
  'workKind': _$LogisticsWorkResultWorkKindEnumMap[instance.workKind]!,
  'quantity': instance.quantity,
};

const _$LogisticsWorkResultWorkKindEnumMap = {
  LogisticsWorkResultWorkKind.receiving: 'receiving',
  LogisticsWorkResultWorkKind.putaway: 'putaway',
  LogisticsWorkResultWorkKind.picking: 'picking',
  LogisticsWorkResultWorkKind.labeling: 'labeling',
  LogisticsWorkResultWorkKind.sorting: 'sorting',
  LogisticsWorkResultWorkKind.containerSorting: 'container_sorting',
  LogisticsWorkResultWorkKind.shipping: 'shipping',
  LogisticsWorkResultWorkKind.$unknown: r'$unknown',
};
