// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'quantity_unit.freezed.dart';
part 'quantity_unit.g.dart';

@Freezed()
abstract class QuantityUnit with _$QuantityUnit {
  const factory QuantityUnit({required int id, required String code, required String name}) = _QuantityUnit;

  factory QuantityUnit.fromJson(Map<String, Object?> json) => _$QuantityUnitFromJson(json);
}
