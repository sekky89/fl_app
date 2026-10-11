// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'voucher.freezed.dart';
part 'voucher.g.dart';

/// Initial design for t_vouchers; attributes and HTTP operations are deferred.
@Freezed()
abstract class Voucher with _$Voucher {
  const factory Voucher({
    required int id,
    required int transactionId,
    required String voucherType,

    /// Calendar date in YYYY-MM-DD format without a time or time zone.
    required String? plannedShipmentDate,

    /// Calendar date in YYYY-MM-DD format without a time or time zone.
    required String? plannedReceiptDate,

    /// Calendar date in YYYY-MM-DD format without a time or time zone.
    required String? plannedWorkDate,
    required int? deliveryFromOfficeId,
    required int? deliveryToOfficeId,
    required int? finalDeliveryToOfficeId,
    required String? remarks,
  }) = _Voucher;

  factory Voucher.fromJson(Map<String, Object?> json) => _$VoucherFromJson(json);
}
