// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'stock_reservation.dart';

part 'stock_reservation_page.freezed.dart';
part 'stock_reservation_page.g.dart';

@Freezed()
abstract class StockReservationPage with _$StockReservationPage {
  const factory StockReservationPage({required List<StockReservation> items, required int? nextAfterId}) =
      _StockReservationPage;

  factory StockReservationPage.fromJson(Map<String, Object?> json) => _$StockReservationPageFromJson(json);
}
