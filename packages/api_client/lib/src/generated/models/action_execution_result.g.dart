// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_execution_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActionExecutionResult _$ActionExecutionResultFromJson(
  Map<String, dynamic> json,
) => _ActionExecutionResult(
  operationId: json['operationId'] as String,
  clientOperationId: json['clientOperationId'] as String,
  state: ActionExecutionResultState.fromJson(json['state'] as String),
  completedAt: DateTime.parse(json['completedAt'] as String),
  itemResults: (json['itemResults'] as List<dynamic>)
      .map((e) => ActionItemResult.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ActionExecutionResultToJson(
  _ActionExecutionResult instance,
) => <String, dynamic>{
  'operationId': instance.operationId,
  'clientOperationId': instance.clientOperationId,
  'state': _$ActionExecutionResultStateEnumMap[instance.state]!,
  'completedAt': instance.completedAt.toIso8601String(),
  'itemResults': instance.itemResults,
};

const _$ActionExecutionResultStateEnumMap = {
  ActionExecutionResultState.completed: 'completed',
  ActionExecutionResultState.failed: 'failed',
  ActionExecutionResultState.$unknown: r'$unknown',
};
