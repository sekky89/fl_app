// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'logistics_candidate_logistics_stock_type_code.dart';

part 'logistics_candidate.freezed.dart';
part 'logistics_candidate.g.dart';

@Freezed()
abstract class LogisticsCandidate with _$LogisticsCandidate {
  const factory LogisticsCandidate({
    required int voucherDetailId,
    required int voucherId,
    required int transactionId,
    required String voucherNumber,
    required String voucherType,
    required int itemVariantId,
    required String itemCode,
    required String? origin,
    required String? specification,
    required int packageQuantity,
    required int looseQuantity,
    required int unitsPerPackage,
    required int quantity,
    required LogisticsCandidateLogisticsStockTypeCode logisticsStockTypeCode,
    required int? deliveryFromOfficeId,
    required int? deliveryToOfficeId,
    required int? finalDeliveryToOfficeId,
    required int? workOrderId,
  }) = _LogisticsCandidate;

  factory LogisticsCandidate.fromJson(Map<String, Object?> json) => _$LogisticsCandidateFromJson(json);
}
