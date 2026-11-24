// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_import_job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoucherImportJob _$VoucherImportJobFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const [
      'jobId',
      'fileName',
      'sourceFormat',
      'objectKey',
      'csvSettingId',
      'voucherType',
      'errorCode',
      'processedRecordCount',
      'state',
      'createdAt',
      'updatedAt',
    ],
    requiredKeys: const [
      'jobId',
      'fileName',
      'sourceFormat',
      'objectKey',
      'csvSettingId',
      'voucherType',
      'errorCode',
      'processedRecordCount',
      'state',
      'createdAt',
      'updatedAt',
    ],
    disallowNullValues: const [
      'jobId',
      'fileName',
      'objectKey',
      'processedRecordCount',
      'state',
      'createdAt',
      'updatedAt',
    ],
  );
  return VoucherImportJob(
    jobId: VoucherImportJob._read_jobId(json['jobId']),
    fileName: json['fileName'] as String,
    sourceFormat: json['sourceFormat'] as String?,
    objectKey: json['objectKey'] as String,
    csvSettingId: VoucherImportJob._read_csvSettingId(json['csvSettingId']),
    voucherType: json['voucherType'] as String?,
    errorCode: json['errorCode'] as String?,
    processedRecordCount: VoucherImportJob._read_processedRecordCount(json['processedRecordCount']),
    state: VoucherImportJob._read_state(json['state']),
    createdAt: VoucherImportJob._read_createdAt(json['createdAt']),
    updatedAt: VoucherImportJob._read_updatedAt(json['updatedAt']),
  );
}

Map<String, dynamic> _$VoucherImportJobToJson(VoucherImportJob instance) => <String, dynamic>{
  'jobId': ?VoucherImportJob._write_jobId(instance.jobId),
  'fileName': instance.fileName,
  'sourceFormat': instance.sourceFormat,
  'objectKey': instance.objectKey,
  'csvSettingId': VoucherImportJob._write_csvSettingId(instance.csvSettingId),
  'voucherType': instance.voucherType,
  'errorCode': instance.errorCode,
  'processedRecordCount': ?VoucherImportJob._write_processedRecordCount(instance.processedRecordCount),
  'state': ?VoucherImportJob._write_state(instance.state),
  'createdAt': ?VoucherImportJob._write_createdAt(instance.createdAt),
  'updatedAt': ?VoucherImportJob._write_updatedAt(instance.updatedAt),
};
