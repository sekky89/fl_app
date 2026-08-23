// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operation_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OperationStatus _$OperationStatusFromJson(Map<String, dynamic> json) =>
    _OperationStatus(
      operationId: json['operationId'] as String,
      clientOperationId: json['clientOperationId'] as String,
      state: OperationStatusState.fromJson(json['state'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      result: json['result'] == null
          ? null
          : ActionExecutionResult.fromJson(
              json['result'] as Map<String, dynamic>,
            ),
      error: json['error'] == null
          ? null
          : ErrorResponse.fromJson(json['error'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OperationStatusToJson(_OperationStatus instance) =>
    <String, dynamic>{
      'operationId': instance.operationId,
      'clientOperationId': instance.clientOperationId,
      'state': _$OperationStatusStateEnumMap[instance.state]!,
      'updatedAt': instance.updatedAt.toIso8601String(),
      'result': instance.result,
      'error': instance.error,
    };

const _$OperationStatusStateEnumMap = {
  OperationStatusState.accepted: 'accepted',
  OperationStatusState.processing: 'processing',
  OperationStatusState.completed: 'completed',
  OperationStatusState.failed: 'failed',
  OperationStatusState.$unknown: r'$unknown',
};
