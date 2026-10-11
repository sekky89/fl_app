// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'voucher_detail.freezed.dart';
part 'voucher_detail.g.dart';

/// Initial design for t_voucher_details; attributes and HTTP operations are deferred.
@Freezed()
abstract class VoucherDetail with _$VoucherDetail {
  const factory VoucherDetail({
    required int id,
    required int voucherId,
    required int itemVariantId,
    required int logisticsStockTypeId,
    required int packageQuantity,
    required int looseQuantity,
    required int unitsPerPackage,
    required int transactionLineNumber,

    /// Planned unit weight; measurement unit and precision are deferred.
    required num? unitWeight,
  }) = _VoucherDetail;

  factory VoucherDetail.fromJson(Map<String, Object?> json) => _$VoucherDetailFromJson(json);
}
