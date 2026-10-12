// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'voucher_import_job_state.dart';

part 'voucher_import_job.freezed.dart';
part 'voucher_import_job.g.dart';

@Freezed()
abstract class VoucherImportJob with _$VoucherImportJob {
  const factory VoucherImportJob({
    required int jobId,
    required String fileName,
    required String? sourceFormat,
    required String objectKey,
    required int? csvSettingId,
    required String? voucherType,
    required String? errorCode,
    required int processedRecordCount,
    required VoucherImportJobState state,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _VoucherImportJob;

  factory VoucherImportJob.fromJson(Map<String, Object?> json) => _$VoucherImportJobFromJson(json);
}
