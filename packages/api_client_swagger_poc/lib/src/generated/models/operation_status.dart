// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'action_execution_result.dart';
import 'error_response.dart';
import 'operation_status_state.dart';

part 'operation_status.freezed.dart';
part 'operation_status.g.dart';

@Freezed()
abstract class OperationStatus with _$OperationStatus {
  const factory OperationStatus({
    required String operationId,
    required String clientOperationId,
    required OperationStatusState state,
    required DateTime updatedAt,
    ActionExecutionResult? result,
    ErrorResponse? error,
  }) = _OperationStatus;

  factory OperationStatus.fromJson(Map<String, Object?> json) =>
      _$OperationStatusFromJson(json);
}
