// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_import_job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VoucherImportJob _$VoucherImportJobFromJson(Map<String, dynamic> json) => _VoucherImportJob(
  jobId: (json['jobId'] as num).toInt(),
  fileName: json['fileName'] as String,
  sourceFormat: json['sourceFormat'] as String?,
  objectKey: json['objectKey'] as String,
  csvSettingId: (json['csvSettingId'] as num?)?.toInt(),
  voucherType: json['voucherType'] as String?,
  errorCode: json['errorCode'] as String?,
  processedRecordCount: (json['processedRecordCount'] as num).toInt(),
  state: VoucherImportJobState.fromJson(json['state'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$VoucherImportJobToJson(_VoucherImportJob instance) => <String, dynamic>{
  'jobId': instance.jobId,
  'fileName': instance.fileName,
  'sourceFormat': instance.sourceFormat,
  'objectKey': instance.objectKey,
  'csvSettingId': instance.csvSettingId,
  'voucherType': instance.voucherType,
  'errorCode': instance.errorCode,
  'processedRecordCount': instance.processedRecordCount,
  'state': _$VoucherImportJobStateEnumMap[instance.state]!,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

const _$VoucherImportJobStateEnumMap = {
  VoucherImportJobState.pendingUpload: 'pending_upload',
  VoucherImportJobState.queued: 'queued',
  VoucherImportJobState.processing: 'processing',
  VoucherImportJobState.completed: 'completed',
  VoucherImportJobState.failed: 'failed',
  VoucherImportJobState.$unknown: r'$unknown',
};
