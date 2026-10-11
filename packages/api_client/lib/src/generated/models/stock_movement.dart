// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_movement.freezed.dart';
part 'stock_movement.g.dart';

/// Initial design for t_stock_movements; attributes and HTTP operations are deferred.
@Freezed()
abstract class StockMovement with _$StockMovement {
  const factory StockMovement({required int id}) = _StockMovement;

  factory StockMovement.fromJson(Map<String, Object?> json) => _$StockMovementFromJson(json);
}
