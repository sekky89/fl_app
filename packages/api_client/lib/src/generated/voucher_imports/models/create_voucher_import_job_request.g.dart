// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_voucher_import_job_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateVoucherImportJobRequest _$CreateVoucherImportJobRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['csvSettingId', 'fileName', 'sourceFormat'],
    requiredKeys: const ['csvSettingId', 'fileName'],
    disallowNullValues: const ['csvSettingId', 'fileName'],
  );
  return CreateVoucherImportJobRequest(
    csvSettingId: CreateVoucherImportJobRequest._read_csvSettingId(json['csvSettingId']),
    fileName: json['fileName'] as String,
    sourceFormat: json['sourceFormat'] as String?,
  );
}

Map<String, dynamic> _$CreateVoucherImportJobRequestToJson(CreateVoucherImportJobRequest instance) => <String, dynamic>{
  'csvSettingId': ?CreateVoucherImportJobRequest._write_csvSettingId(instance.csvSettingId),
  'fileName': instance.fileName,
  'sourceFormat': ?instance.sourceFormat,
};
