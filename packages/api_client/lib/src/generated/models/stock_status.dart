// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_status.freezed.dart';
part 'stock_status.g.dart';

/// Initial design for m_stock_statuses; attributes and HTTP operations are deferred.
@Freezed()
abstract class StockStatus with _$StockStatus {
  const factory StockStatus({required int id}) = _StockStatus;

  factory StockStatus.fromJson(Map<String, Object?> json) => _$StockStatusFromJson(json);
}
