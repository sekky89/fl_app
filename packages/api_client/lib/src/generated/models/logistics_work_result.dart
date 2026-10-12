// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'logistics_work_result_work_kind.dart';

part 'logistics_work_result.freezed.dart';
part 'logistics_work_result.g.dart';

@Freezed()
abstract class LogisticsWorkResult with _$LogisticsWorkResult {
  const factory LogisticsWorkResult({
    required int workResultId,
    required int workOrderId,
    required LogisticsWorkResultWorkKind workKind,
    required int quantity,
  }) = _LogisticsWorkResult;

  factory LogisticsWorkResult.fromJson(Map<String, Object?> json) => _$LogisticsWorkResultFromJson(json);
}
