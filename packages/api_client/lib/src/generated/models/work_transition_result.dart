// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'work_transition_result_status.dart';

part 'work_transition_result.freezed.dart';
part 'work_transition_result.g.dart';

@Freezed()
abstract class WorkTransitionResult with _$WorkTransitionResult {
  const factory WorkTransitionResult({
    required String workId,
    required WorkTransitionResultStatus status,
  }) = _WorkTransitionResult;
  
  factory WorkTransitionResult.fromJson(Map<String, Object?> json) => _$WorkTransitionResultFromJson(json);
}
