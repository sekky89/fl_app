// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'csv_type_mapping.dart';

part 'csv_import_setting.freezed.dart';
part 'csv_import_setting.g.dart';

@Freezed()
abstract class CsvImportSetting with _$CsvImportSetting {
  const factory CsvImportSetting({
    required int settingId,
    required int orgId,
    required int? orgOfficeId,
    required int version,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String code,
    required String name,
    required int skipRecords,
    required List<CsvTypeMapping> mappings,
  }) = _CsvImportSetting;

  factory CsvImportSetting.fromJson(Map<String, Object?> json) => _$CsvImportSettingFromJson(json);
}
