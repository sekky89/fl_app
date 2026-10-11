// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'logistics_stock_type.freezed.dart';
part 'logistics_stock_type.g.dart';

/// Logistics classification such as TC1, TC2 or DC; independent of stock status.
@Freezed()
abstract class LogisticsStockType with _$LogisticsStockType {
  const factory LogisticsStockType({required int id, required String code, required String name}) = _LogisticsStockType;

  factory LogisticsStockType.fromJson(Map<String, Object?> json) => _$LogisticsStockTypeFromJson(json);
}
