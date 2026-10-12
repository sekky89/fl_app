// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'csv_type_mapping.dart';

part 'create_csv_import_setting_request.freezed.dart';
part 'create_csv_import_setting_request.g.dart';

@Freezed()
abstract class CreateCsvImportSettingRequest with _$CreateCsvImportSettingRequest {
  const factory CreateCsvImportSettingRequest({
    required int orgId,
    required String code,
    required String name,
    required int skipRecords,
    required List<CsvTypeMapping> mappings,
    int? orgOfficeId,
  }) = _CreateCsvImportSettingRequest;

  factory CreateCsvImportSettingRequest.fromJson(Map<String, Object?> json) =>
      _$CreateCsvImportSettingRequestFromJson(json);
}
