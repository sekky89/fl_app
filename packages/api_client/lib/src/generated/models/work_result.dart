// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'positive_decimal.dart';

part 'work_result.freezed.dart';
part 'work_result.g.dart';

@Freezed()
abstract class WorkResult with _$WorkResult {
  const factory WorkResult({
    required String resultId,
    required String workLineId,
    required PositiveDecimal quantity,
    required DateTime performedAt,
    required String postingId,
  }) = _WorkResult;
  
  factory WorkResult.fromJson(Map<String, Object?> json) => _$WorkResultFromJson(json);
}
