// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_balance_record.freezed.dart';
part 'stock_balance_record.g.dart';

/// Initial design for t_stock_balances; attributes and HTTP operations are deferred.
@Freezed()
abstract class StockBalanceRecord with _$StockBalanceRecord {
  const factory StockBalanceRecord({
    required int id,
    required int ownerOrgId,
    required int itemVariantId,
    required int locationId,
    required int lotId,
    required int stockStatusId,
  }) = _StockBalanceRecord;

  factory StockBalanceRecord.fromJson(Map<String, Object?> json) => _$StockBalanceRecordFromJson(json);
}
