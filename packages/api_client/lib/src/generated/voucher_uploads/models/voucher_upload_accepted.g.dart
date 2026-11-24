// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_upload_accepted.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoucherUploadAccepted _$VoucherUploadAcceptedFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['jobId', 'state'],
    requiredKeys: const ['jobId', 'state'],
    disallowNullValues: const ['jobId', 'state'],
  );
  return VoucherUploadAccepted(
    jobId: VoucherUploadAccepted._read_jobId(json['jobId']),
    state: VoucherUploadAccepted._read_state(json['state']),
  );
}

Map<String, dynamic> _$VoucherUploadAcceptedToJson(VoucherUploadAccepted instance) => <String, dynamic>{
  'jobId': ?VoucherUploadAccepted._write_jobId(instance.jobId),
  'state': ?VoucherUploadAccepted._write_state(instance.state),
};
