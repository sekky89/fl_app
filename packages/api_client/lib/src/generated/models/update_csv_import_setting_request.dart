// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'csv_type_mapping.dart';

part 'update_csv_import_setting_request.freezed.dart';
part 'update_csv_import_setting_request.g.dart';

@Freezed()
abstract class UpdateCsvImportSettingRequest with _$UpdateCsvImportSettingRequest {
  const factory UpdateCsvImportSettingRequest({
    required int expectedVersion,
    required String code,
    required String name,
    required int skipRecords,
    required List<CsvTypeMapping> mappings,
  }) = _UpdateCsvImportSettingRequest;

  factory UpdateCsvImportSettingRequest.fromJson(Map<String, Object?> json) =>
      _$UpdateCsvImportSettingRequestFromJson(json);
}
