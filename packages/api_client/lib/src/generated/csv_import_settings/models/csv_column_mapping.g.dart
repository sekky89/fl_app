// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_column_mapping.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CsvColumnMapping _$CsvColumnMappingFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['columnNumber', 'targetField'],
    requiredKeys: const ['columnNumber', 'targetField'],
    disallowNullValues: const ['columnNumber', 'targetField'],
  );
  return CsvColumnMapping(
    columnNumber: CsvColumnMapping._read_columnNumber(json['columnNumber']),
    targetField: CsvColumnMapping._read_targetField(json['targetField']),
  );
}

Map<String, dynamic> _$CsvColumnMappingToJson(CsvColumnMapping instance) => <String, dynamic>{
  'columnNumber': ?CsvColumnMapping._write_columnNumber(instance.columnNumber),
  'targetField': ?CsvColumnMapping._write_targetField(instance.targetField),
};
