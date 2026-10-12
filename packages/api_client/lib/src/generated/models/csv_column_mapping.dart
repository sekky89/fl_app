// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'csv_column_mapping_target_field.dart';

part 'csv_column_mapping.freezed.dart';
part 'csv_column_mapping.g.dart';

@Freezed()
abstract class CsvColumnMapping with _$CsvColumnMapping {
  const factory CsvColumnMapping({required int columnNumber, required CsvColumnMappingTargetField targetField}) =
      _CsvColumnMapping;

  factory CsvColumnMapping.fromJson(Map<String, Object?> json) => _$CsvColumnMappingFromJson(json);
}
