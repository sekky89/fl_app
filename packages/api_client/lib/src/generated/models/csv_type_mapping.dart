// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'csv_column_mapping.dart';

part 'csv_type_mapping.freezed.dart';
part 'csv_type_mapping.g.dart';

@Freezed()
abstract class CsvTypeMapping with _$CsvTypeMapping {
  const factory CsvTypeMapping({required String voucherType, required List<CsvColumnMapping> columns}) =
      _CsvTypeMapping;

  factory CsvTypeMapping.fromJson(Map<String, Object?> json) => _$CsvTypeMappingFromJson(json);
}
