// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'logistics_work_step_work_kind.dart';

part 'logistics_work_step.freezed.dart';
part 'logistics_work_step.g.dart';

@Freezed()
abstract class LogisticsWorkStep with _$LogisticsWorkStep {
  const factory LogisticsWorkStep({
    required LogisticsWorkStepWorkKind workKind,
    required int sequence,
    required int completedQuantity,
  }) = _LogisticsWorkStep;

  factory LogisticsWorkStep.fromJson(Map<String, Object?> json) => _$LogisticsWorkStepFromJson(json);
}
