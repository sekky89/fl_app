// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_csv_import_setting_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateCsvImportSettingRequest _$UpdateCsvImportSettingRequestFromJson(Map<String, dynamic> json) =>
    _UpdateCsvImportSettingRequest(
      expectedVersion: (json['expectedVersion'] as num).toInt(),
      code: json['code'] as String,
      name: json['name'] as String,
      skipRecords: (json['skipRecords'] as num).toInt(),
      mappings: (json['mappings'] as List<dynamic>)
          .map((e) => CsvTypeMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UpdateCsvImportSettingRequestToJson(_UpdateCsvImportSettingRequest instance) =>
    <String, dynamic>{
      'expectedVersion': instance.expectedVersion,
      'code': instance.code,
      'name': instance.name,
      'skipRecords': instance.skipRecords,
      'mappings': instance.mappings,
    };
