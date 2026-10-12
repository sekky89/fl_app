// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_csv_import_setting_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateCsvImportSettingRequest _$CreateCsvImportSettingRequestFromJson(Map<String, dynamic> json) =>
    _CreateCsvImportSettingRequest(
      orgId: (json['orgId'] as num).toInt(),
      code: json['code'] as String,
      name: json['name'] as String,
      skipRecords: (json['skipRecords'] as num).toInt(),
      mappings: (json['mappings'] as List<dynamic>)
          .map((e) => CsvTypeMapping.fromJson(e as Map<String, dynamic>))
          .toList(),
      orgOfficeId: (json['orgOfficeId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CreateCsvImportSettingRequestToJson(_CreateCsvImportSettingRequest instance) =>
    <String, dynamic>{
      'orgId': instance.orgId,
      'code': instance.code,
      'name': instance.name,
      'skipRecords': instance.skipRecords,
      'mappings': instance.mappings,
      'orgOfficeId': instance.orgOfficeId,
    };
