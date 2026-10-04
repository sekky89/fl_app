// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package_conversion_snapshot.dart';
import 'stock_posting_line.dart';
import 'stock_posting_posting_type.dart';

part 'stock_posting.freezed.dart';
part 'stock_posting.g.dart';

@Freezed()
abstract class StockPosting with _$StockPosting {
  const factory StockPosting({
    required String postingId,
    required int postingSequence,
    required String clientOperationId,
    required StockPostingPostingType postingType,
    required DateTime postedAt,
    required PackageConversionSnapshot? packageConversion,
    required List<StockPostingLine> lines,
    String? sourceWorkResultId,
    String? sourceCountId,
    String? reversesPostingId,
  }) = _StockPosting;
  
  factory StockPosting.fromJson(Map<String, Object?> json) => _$StockPostingFromJson(json);
}
