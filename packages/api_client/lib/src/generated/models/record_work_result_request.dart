// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'record_work_result_request_work_kind.dart';

part 'record_work_result_request.freezed.dart';
part 'record_work_result_request.g.dart';

@Freezed()
abstract class RecordWorkResultRequest with _$RecordWorkResultRequest {
  const factory RecordWorkResultRequest({
    required RecordWorkResultRequestWorkKind workKind,
    required int quantity,
    required int ownerOrgId,
    required int lotId,
    required int stockStatusId,
    int? sourceLocationId,
    int? destinationLocationId,
    int? deliveryToOfficeId,
    String? containerCode,
    int? reservationId,
  }) = _RecordWorkResultRequest;

  factory RecordWorkResultRequest.fromJson(Map<String, Object?> json) => _$RecordWorkResultRequestFromJson(json);
}
