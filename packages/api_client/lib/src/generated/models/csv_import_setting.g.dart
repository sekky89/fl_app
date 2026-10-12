// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_import_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CsvImportSetting _$CsvImportSettingFromJson(Map<String, dynamic> json) => _CsvImportSetting(
  settingId: (json['settingId'] as num).toInt(),
  orgId: (json['orgId'] as num).toInt(),
  orgOfficeId: (json['orgOfficeId'] as num?)?.toInt(),
  version: (json['version'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  code: json['code'] as String,
  name: json['name'] as String,
  skipRecords: (json['skipRecords'] as num).toInt(),
  mappings: (json['mappings'] as List<dynamic>).map((e) => CsvTypeMapping.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$CsvImportSettingToJson(_CsvImportSetting instance) => <String, dynamic>{
  'settingId': instance.settingId,
  'orgId': instance.orgId,
  'orgOfficeId': instance.orgOfficeId,
  'version': instance.version,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'code': instance.code,
  'name': instance.name,
  'skipRecords': instance.skipRecords,
  'mappings': instance.mappings,
};
