// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_import_setting_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CsvImportSettingSummary _$CsvImportSettingSummaryFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['settingId', 'orgId', 'orgOfficeId', 'code', 'name', 'version'],
    requiredKeys: const ['settingId', 'orgId', 'orgOfficeId', 'code', 'name', 'version'],
    disallowNullValues: const ['settingId', 'orgId', 'code', 'name', 'version'],
  );
  return CsvImportSettingSummary(
    settingId: CsvImportSettingSummary._read_settingId(json['settingId']),
    orgId: CsvImportSettingSummary._read_orgId(json['orgId']),
    orgOfficeId: CsvImportSettingSummary._read_orgOfficeId(json['orgOfficeId']),
    code: json['code'] as String,
    name: json['name'] as String,
    version: CsvImportSettingSummary._read_version(json['version']),
  );
}

Map<String, dynamic> _$CsvImportSettingSummaryToJson(CsvImportSettingSummary instance) => <String, dynamic>{
  'settingId': ?CsvImportSettingSummary._write_settingId(instance.settingId),
  'orgId': ?CsvImportSettingSummary._write_orgId(instance.orgId),
  'orgOfficeId': CsvImportSettingSummary._write_orgOfficeId(instance.orgOfficeId),
  'code': instance.code,
  'name': instance.name,
  'version': ?CsvImportSettingSummary._write_version(instance.version),
};
