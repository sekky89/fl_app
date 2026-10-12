// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_work_step.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogisticsWorkStep _$LogisticsWorkStepFromJson(Map<String, dynamic> json) => _LogisticsWorkStep(
  workKind: LogisticsWorkStepWorkKind.fromJson(json['workKind'] as String),
  sequence: (json['sequence'] as num).toInt(),
  completedQuantity: (json['completedQuantity'] as num).toInt(),
);

Map<String, dynamic> _$LogisticsWorkStepToJson(_LogisticsWorkStep instance) => <String, dynamic>{
  'workKind': _$LogisticsWorkStepWorkKindEnumMap[instance.workKind]!,
  'sequence': instance.sequence,
  'completedQuantity': instance.completedQuantity,
};

const _$LogisticsWorkStepWorkKindEnumMap = {
  LogisticsWorkStepWorkKind.receiving: 'receiving',
  LogisticsWorkStepWorkKind.putaway: 'putaway',
  LogisticsWorkStepWorkKind.picking: 'picking',
  LogisticsWorkStepWorkKind.labeling: 'labeling',
  LogisticsWorkStepWorkKind.sorting: 'sorting',
  LogisticsWorkStepWorkKind.containerSorting: 'container_sorting',
  LogisticsWorkStepWorkKind.shipping: 'shipping',
  LogisticsWorkStepWorkKind.$unknown: r'$unknown',
};
