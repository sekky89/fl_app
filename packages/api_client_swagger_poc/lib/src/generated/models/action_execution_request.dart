// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'action_target.dart';

part 'action_execution_request.freezed.dart';
part 'action_execution_request.g.dart';

@Freezed()
abstract class ActionExecutionRequest with _$ActionExecutionRequest {
  const factory ActionExecutionRequest({
    required String clientOperationId,
    required String step1ItemId,
    required List<ActionTarget> targets,
  }) = _ActionExecutionRequest;

  factory ActionExecutionRequest.fromJson(Map<String, Object?> json) =>
      _$ActionExecutionRequestFromJson(json);
}
