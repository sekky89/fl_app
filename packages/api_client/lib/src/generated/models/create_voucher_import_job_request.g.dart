// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_voucher_import_job_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateVoucherImportJobRequest _$CreateVoucherImportJobRequestFromJson(Map<String, dynamic> json) =>
    _CreateVoucherImportJobRequest(
      csvSettingId: (json['csvSettingId'] as num).toInt(),
      fileName: json['fileName'] as String,
      sourceFormat: json['sourceFormat'] as String?,
    );

Map<String, dynamic> _$CreateVoucherImportJobRequestToJson(_CreateVoucherImportJobRequest instance) =>
    <String, dynamic>{
      'csvSettingId': instance.csvSettingId,
      'fileName': instance.fileName,
      'sourceFormat': instance.sourceFormat,
    };
