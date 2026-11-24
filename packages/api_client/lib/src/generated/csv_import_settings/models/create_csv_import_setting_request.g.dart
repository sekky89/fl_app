// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_csv_import_setting_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCsvImportSettingRequest _$CreateCsvImportSettingRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['orgId', 'orgOfficeId', 'code', 'name', 'skipRecords', 'mappings'],
    requiredKeys: const ['orgId', 'code', 'name', 'skipRecords', 'mappings'],
    disallowNullValues: const ['orgId', 'code', 'name', 'skipRecords', 'mappings'],
  );
  return CreateCsvImportSettingRequest(
    orgId: CreateCsvImportSettingRequest._read_orgId(json['orgId']),
    orgOfficeId: CreateCsvImportSettingRequest._read_orgOfficeId(json['orgOfficeId']),
    code: json['code'] as String,
    name: json['name'] as String,
    skipRecords: CreateCsvImportSettingRequest._read_skipRecords(json['skipRecords']),
    mappings: (json['mappings'] as List<dynamic>)
        .map((e) => CsvTypeMapping.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$CreateCsvImportSettingRequestToJson(CreateCsvImportSettingRequest instance) => <String, dynamic>{
  'orgId': ?CreateCsvImportSettingRequest._write_orgId(instance.orgId),
  'orgOfficeId': ?CreateCsvImportSettingRequest._write_orgOfficeId(instance.orgOfficeId),
  'code': instance.code,
  'name': instance.name,
  'skipRecords': ?CreateCsvImportSettingRequest._write_skipRecords(instance.skipRecords),
  'mappings': instance.mappings.map((e) => e.toJson()).toList(),
};
