// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'csv_import_setting_summary.freezed.dart';
part 'csv_import_setting_summary.g.dart';

@Freezed()
abstract class CsvImportSettingSummary with _$CsvImportSettingSummary {
  const factory CsvImportSettingSummary({
    required int settingId,
    required int orgId,
    required int? orgOfficeId,
    required String code,
    required String name,
    required int version,
  }) = _CsvImportSettingSummary;

  factory CsvImportSettingSummary.fromJson(Map<String, Object?> json) => _$CsvImportSettingSummaryFromJson(json);
}
