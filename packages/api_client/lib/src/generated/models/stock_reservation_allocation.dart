// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_reservation_allocation.freezed.dart';
part 'stock_reservation_allocation.g.dart';

@Freezed()
abstract class StockReservationAllocation with _$StockReservationAllocation {
  const factory StockReservationAllocation({required int stockBalanceId, required int quantity}) =
      _StockReservationAllocation;

  factory StockReservationAllocation.fromJson(Map<String, Object?> json) => _$StockReservationAllocationFromJson(json);
}
