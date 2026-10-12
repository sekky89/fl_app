// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'logistics_work_order_sorting_method.dart';
import 'logistics_work_step.dart';

part 'logistics_work_order.freezed.dart';
part 'logistics_work_order.g.dart';

@Freezed()
abstract class LogisticsWorkOrder with _$LogisticsWorkOrder {
  const factory LogisticsWorkOrder({
    required int? upstreamWorkOrderId,
    required int workOrderId,
    required int voucherDetailId,
    required LogisticsWorkOrderSortingMethod? sortingMethod,
    required int plannedQuantity,
    required int version,
    required List<LogisticsWorkStep> steps,
  }) = _LogisticsWorkOrder;

  factory LogisticsWorkOrder.fromJson(Map<String, Object?> json) => _$LogisticsWorkOrderFromJson(json);
}
