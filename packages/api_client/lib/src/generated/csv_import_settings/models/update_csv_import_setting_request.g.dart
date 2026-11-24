// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_csv_import_setting_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateCsvImportSettingRequest _$UpdateCsvImportSettingRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['expectedVersion', 'code', 'name', 'skipRecords', 'mappings'],
    requiredKeys: const ['expectedVersion', 'code', 'name', 'skipRecords', 'mappings'],
    disallowNullValues: const ['expectedVersion', 'code', 'name', 'skipRecords', 'mappings'],
  );
  return UpdateCsvImportSettingRequest(
    expectedVersion: UpdateCsvImportSettingRequest._read_expectedVersion(json['expectedVersion']),
    code: json['code'] as String,
    name: json['name'] as String,
    skipRecords: UpdateCsvImportSettingRequest._read_skipRecords(json['skipRecords']),
    mappings: (json['mappings'] as List<dynamic>)
        .map((e) => CsvTypeMapping.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$UpdateCsvImportSettingRequestToJson(UpdateCsvImportSettingRequest instance) => <String, dynamic>{
  'expectedVersion': ?UpdateCsvImportSettingRequest._write_expectedVersion(instance.expectedVersion),
  'code': instance.code,
  'name': instance.name,
  'skipRecords': ?UpdateCsvImportSettingRequest._write_skipRecords(instance.skipRecords),
  'mappings': instance.mappings.map((e) => e.toJson()).toList(),
};
