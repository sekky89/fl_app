// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_work_step.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LogisticsWorkStep _$LogisticsWorkStepFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['workKind', 'sequence', 'completedQuantity'],
    requiredKeys: const ['workKind', 'sequence', 'completedQuantity'],
    disallowNullValues: const ['workKind', 'sequence', 'completedQuantity'],
  );
  return LogisticsWorkStep(
    workKind: LogisticsWorkStep._read_workKind(json['workKind']),
    sequence: LogisticsWorkStep._read_sequence(json['sequence']),
    completedQuantity: LogisticsWorkStep._read_completedQuantity(json['completedQuantity']),
  );
}

Map<String, dynamic> _$LogisticsWorkStepToJson(LogisticsWorkStep instance) => <String, dynamic>{
  'workKind': ?LogisticsWorkStep._write_workKind(instance.workKind),
  'sequence': ?LogisticsWorkStep._write_sequence(instance.sequence),
  'completedQuantity': ?LogisticsWorkStep._write_completedQuantity(instance.completedQuantity),
};
