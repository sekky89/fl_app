// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_stock_reservation_request.freezed.dart';
part 'update_stock_reservation_request.g.dart';

@Freezed()
abstract class UpdateStockReservationRequest with _$UpdateStockReservationRequest {
  const factory UpdateStockReservationRequest({required int expectedVersion, required int quantity}) =
      _UpdateStockReservationRequest;

  factory UpdateStockReservationRequest.fromJson(Map<String, Object?> json) =>
      _$UpdateStockReservationRequestFromJson(json);
}
