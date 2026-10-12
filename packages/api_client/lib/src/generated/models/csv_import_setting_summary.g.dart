// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_import_setting_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CsvImportSettingSummary _$CsvImportSettingSummaryFromJson(Map<String, dynamic> json) => _CsvImportSettingSummary(
  settingId: (json['settingId'] as num).toInt(),
  orgId: (json['orgId'] as num).toInt(),
  orgOfficeId: (json['orgOfficeId'] as num?)?.toInt(),
  code: json['code'] as String,
  name: json['name'] as String,
  version: (json['version'] as num).toInt(),
);

Map<String, dynamic> _$CsvImportSettingSummaryToJson(_CsvImportSettingSummary instance) => <String, dynamic>{
  'settingId': instance.settingId,
  'orgId': instance.orgId,
  'orgOfficeId': instance.orgOfficeId,
  'code': instance.code,
  'name': instance.name,
  'version': instance.version,
};
