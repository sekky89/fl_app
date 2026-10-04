// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'positive_decimal.dart';

part 'work_allocation.freezed.dart';
part 'work_allocation.g.dart';

@Freezed()
abstract class WorkAllocation with _$WorkAllocation {
  const factory WorkAllocation({
    required String documentLineId,
    required String workLineId,
    required PositiveDecimal allocatedQuantity,
  }) = _WorkAllocation;
  
  factory WorkAllocation.fromJson(Map<String, Object?> json) => _$WorkAllocationFromJson(json);
}
