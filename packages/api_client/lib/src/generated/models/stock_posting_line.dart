// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'signed_decimal.dart';
import 'stock_posting_line_account_kind.dart';

part 'stock_posting_line.freezed.dart';
part 'stock_posting_line.g.dart';

@Freezed()
abstract class StockPostingLine with _$StockPostingLine {
  const factory StockPostingLine({
    required int lineNo,
    required StockPostingLineAccountKind accountKind,
    required String ownerPartyId,
    required String productId,
    required String? lotId,
    required String? locationId,
    required SignedDecimal quantityDelta,
  }) = _StockPostingLine;
  
  factory StockPostingLine.fromJson(Map<String, Object?> json) => _$StockPostingLineFromJson(json);
}
