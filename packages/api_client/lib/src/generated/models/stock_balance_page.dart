// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'stock_balance.dart';

part 'stock_balance_page.freezed.dart';
part 'stock_balance_page.g.dart';

@Freezed()
abstract class StockBalancePage with _$StockBalancePage {
  const factory StockBalancePage({
    required List<StockBalance> items,
    required bool hasMore,
    String? nextCursor,
  }) = _StockBalancePage;
  
  factory StockBalancePage.fromJson(Map<String, Object?> json) => _$StockBalancePageFromJson(json);
}
