// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'logistics_item_variant.dart';
import 'logistics_named_reference.dart';
import 'logistics_office.dart';
import 'logistics_organization.dart';
import 'logistics_stock_status.dart';

part 'logistics_masters.freezed.dart';
part 'logistics_masters.g.dart';

@Freezed()
abstract class LogisticsMasters with _$LogisticsMasters {
  const factory LogisticsMasters({
    required List<LogisticsOrganization> organizations,
    required List<LogisticsOffice> offices,
    required List<LogisticsItemVariant> itemVariants,
    required List<LogisticsNamedReference> locations,
    required List<LogisticsNamedReference> lots,
    required List<LogisticsStockStatus> stockStatuses,
  }) = _LogisticsMasters;

  factory LogisticsMasters.fromJson(Map<String, Object?> json) => _$LogisticsMastersFromJson(json);
}
