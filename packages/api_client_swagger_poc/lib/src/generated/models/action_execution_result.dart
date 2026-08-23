// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'action_execution_result_state.dart';
import 'action_item_result.dart';

part 'action_execution_result.freezed.dart';
part 'action_execution_result.g.dart';

@Freezed()
abstract class ActionExecutionResult with _$ActionExecutionResult {
  const factory ActionExecutionResult({
    required String operationId,
    required String clientOperationId,
    required ActionExecutionResultState state,
    required DateTime completedAt,
    required List<ActionItemResult> itemResults,
  }) = _ActionExecutionResult;

  factory ActionExecutionResult.fromJson(Map<String, Object?> json) =>
      _$ActionExecutionResultFromJson(json);
}
