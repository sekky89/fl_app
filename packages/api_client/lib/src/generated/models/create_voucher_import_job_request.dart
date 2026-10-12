// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_voucher_import_job_request.freezed.dart';
part 'create_voucher_import_job_request.g.dart';

@Freezed()
abstract class CreateVoucherImportJobRequest with _$CreateVoucherImportJobRequest {
  const factory CreateVoucherImportJobRequest({
    required int csvSettingId,
    required String fileName,
    String? sourceFormat,
  }) = _CreateVoucherImportJobRequest;

  factory CreateVoucherImportJobRequest.fromJson(Map<String, Object?> json) =>
      _$CreateVoucherImportJobRequestFromJson(json);
}
