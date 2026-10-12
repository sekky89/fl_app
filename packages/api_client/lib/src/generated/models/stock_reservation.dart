// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'stock_reservation_allocation.dart';

part 'stock_reservation.freezed.dart';
part 'stock_reservation.g.dart';

@Freezed()
abstract class StockReservation with _$StockReservation {
  const factory StockReservation({
    required List<StockReservationAllocation> allocations,
    required int reservationId,
    required int voucherDetailId,
    required int stockBalanceId,
    required int quantity,
    required int consumedQuantity,
    required bool released,
    required int version,
  }) = _StockReservation;

  factory StockReservation.fromJson(Map<String, Object?> json) => _$StockReservationFromJson(json);
}
