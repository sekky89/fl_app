// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'create_stock_posting_request_posting_type.dart';
import 'stock_posting_line.dart';

part 'create_stock_posting_request.freezed.dart';
part 'create_stock_posting_request.g.dart';

@Freezed()
abstract class CreateStockPostingRequest with _$CreateStockPostingRequest {
  const factory CreateStockPostingRequest({
    required String clientOperationId,
    required CreateStockPostingRequestPostingType postingType,
    required List<StockPostingLine> lines,
    String? reversesPostingId,
  }) = _CreateStockPostingRequest;
  
  factory CreateStockPostingRequest.fromJson(Map<String, Object?> json) => _$CreateStockPostingRequestFromJson(json);
}
