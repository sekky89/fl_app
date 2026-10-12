// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_upload_accepted.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VoucherUploadAccepted _$VoucherUploadAcceptedFromJson(Map<String, dynamic> json) => _VoucherUploadAccepted(
  jobId: (json['jobId'] as num).toInt(),
  state: VoucherUploadAcceptedState.fromJson(json['state'] as String),
);

Map<String, dynamic> _$VoucherUploadAcceptedToJson(_VoucherUploadAccepted instance) => <String, dynamic>{
  'jobId': instance.jobId,
  'state': _$VoucherUploadAcceptedStateEnumMap[instance.state]!,
};

const _$VoucherUploadAcceptedStateEnumMap = {
  VoucherUploadAcceptedState.queued: 'queued',
  VoucherUploadAcceptedState.processing: 'processing',
  VoucherUploadAcceptedState.completed: 'completed',
  VoucherUploadAcceptedState.failed: 'failed',
  VoucherUploadAcceptedState.$unknown: r'$unknown',
};
