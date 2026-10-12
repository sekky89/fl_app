// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'csv_import_setting_summary.dart';

part 'csv_import_setting_page.freezed.dart';
part 'csv_import_setting_page.g.dart';

@Freezed()
abstract class CsvImportSettingPage with _$CsvImportSettingPage {
  const factory CsvImportSettingPage({required List<CsvImportSettingSummary> items, required int? nextAfterId}) =
      _CsvImportSettingPage;

  factory CsvImportSettingPage.fromJson(Map<String, Object?> json) => _$CsvImportSettingPageFromJson(json);
}
