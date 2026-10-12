// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_stock_reservation_request.freezed.dart';
part 'create_stock_reservation_request.g.dart';

@Freezed()
abstract class CreateStockReservationRequest with _$CreateStockReservationRequest {
  const factory CreateStockReservationRequest({
    required int voucherDetailId,
    required int stockBalanceId,
    required int quantity,
  }) = _CreateStockReservationRequest;

  factory CreateStockReservationRequest.fromJson(Map<String, Object?> json) =>
      _$CreateStockReservationRequestFromJson(json);
}
