// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'logistics_work_order.dart';

part 'logistics_work_order_page.freezed.dart';
part 'logistics_work_order_page.g.dart';

@Freezed()
abstract class LogisticsWorkOrderPage with _$LogisticsWorkOrderPage {
  const factory LogisticsWorkOrderPage({required List<LogisticsWorkOrder> items, required int? nextAfterId}) =
      _LogisticsWorkOrderPage;

  factory LogisticsWorkOrderPage.fromJson(Map<String, Object?> json) => _$LogisticsWorkOrderPageFromJson(json);
}
