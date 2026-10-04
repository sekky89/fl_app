// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'decimal.dart';

part 'stock_balance.freezed.dart';
part 'stock_balance.g.dart';

@Freezed()
abstract class StockBalance with _$StockBalance {
  const factory StockBalance({
    required String ownerPartyId,
    required String productId,
    required String? lotId,
    required String locationId,
    required Decimal quantity,
    required int asOfPostingSequence,
  }) = _StockBalance;
  
  factory StockBalance.fromJson(Map<String, Object?> json) => _$StockBalanceFromJson(json);
}
