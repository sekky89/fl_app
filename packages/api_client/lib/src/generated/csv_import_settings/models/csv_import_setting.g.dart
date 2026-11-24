// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'csv_import_setting.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CsvImportSetting _$CsvImportSettingFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'settingId',
      'orgId',
      'orgOfficeId',
      'version',
      'createdAt',
      'updatedAt',
      'code',
      'name',
      'skipRecords',
      'mappings',
    ],
    requiredKeys: const [
      'settingId',
      'orgId',
      'orgOfficeId',
      'version',
      'createdAt',
      'updatedAt',
      'code',
      'name',
      'skipRecords',
      'mappings',
    ],
    disallowNullValues: const [
      'settingId',
      'orgId',
      'version',
      'createdAt',
      'updatedAt',
      'code',
      'name',
      'skipRecords',
      'mappings',
    ],
  );
  return CsvImportSetting(
    settingId: CsvImportSetting._read_settingId(json['settingId']),
    orgId: CsvImportSetting._read_orgId(json['orgId']),
    orgOfficeId: CsvImportSetting._read_orgOfficeId(json['orgOfficeId']),
    version: CsvImportSetting._read_version(json['version']),
    createdAt: CsvImportSetting._read_createdAt(json['createdAt']),
    updatedAt: CsvImportSetting._read_updatedAt(json['updatedAt']),
    code: json['code'] as String,
    name: json['name'] as String,
    skipRecords: CsvImportSetting._read_skipRecords(json['skipRecords']),
    mappings: (json['mappings'] as List<dynamic>)
        .map((e) => CsvTypeMapping.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$CsvImportSettingToJson(CsvImportSetting instance) => <String, dynamic>{
  'settingId': ?CsvImportSetting._write_settingId(instance.settingId),
  'orgId': ?CsvImportSetting._write_orgId(instance.orgId),
  'orgOfficeId': CsvImportSetting._write_orgOfficeId(instance.orgOfficeId),
  'version': ?CsvImportSetting._write_version(instance.version),
  'createdAt': ?CsvImportSetting._write_createdAt(instance.createdAt),
  'updatedAt': ?CsvImportSetting._write_updatedAt(instance.updatedAt),
  'code': instance.code,
  'name': instance.name,
  'skipRecords': ?CsvImportSetting._write_skipRecords(instance.skipRecords),
  'mappings': instance.mappings.map((e) => e.toJson()).toList(),
};
