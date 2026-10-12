// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'voucher_upload_accepted_state.dart';

part 'voucher_upload_accepted.freezed.dart';
part 'voucher_upload_accepted.g.dart';

@Freezed()
abstract class VoucherUploadAccepted with _$VoucherUploadAccepted {
  const factory VoucherUploadAccepted({required int jobId, required VoucherUploadAcceptedState state}) =
      _VoucherUploadAccepted;

  factory VoucherUploadAccepted.fromJson(Map<String, Object?> json) => _$VoucherUploadAcceptedFromJson(json);
}
