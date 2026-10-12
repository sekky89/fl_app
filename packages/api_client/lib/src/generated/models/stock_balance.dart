// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_balance.freezed.dart';
part 'stock_balance.g.dart';

@Freezed()
abstract class StockBalance with _$StockBalance {
  const factory StockBalance({
    required int stockBalanceId,
    required int ownerOrgId,
    required int itemVariantId,
    required int locationId,
    required int lotId,
    required int stockStatusId,
    required int quantity,
    required int reservedQuantity,
    required int availableQuantity,
  }) = _StockBalance;

  factory StockBalance.fromJson(Map<String, Object?> json) => _$StockBalanceFromJson(json);
}
