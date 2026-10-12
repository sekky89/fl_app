// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'create_work_order_request_sorting_method.dart';

part 'create_work_order_request.freezed.dart';
part 'create_work_order_request.g.dart';

@Freezed()
abstract class CreateWorkOrderRequest with _$CreateWorkOrderRequest {
  const factory CreateWorkOrderRequest({
    required int voucherDetailId,
    int? upstreamWorkOrderId,
    CreateWorkOrderRequestSortingMethod? sortingMethod,
  }) = _CreateWorkOrderRequest;

  factory CreateWorkOrderRequest.fromJson(Map<String, Object?> json) => _$CreateWorkOrderRequestFromJson(json);
}
