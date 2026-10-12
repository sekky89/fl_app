// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum CsvColumnMappingTargetField {
  /// Incorrect name has been replaced. Original name: `transaction.voucherNumber`.
  @JsonValue('transaction.voucherNumber')
  undefined0('transaction.voucherNumber'),

  /// Incorrect name has been replaced. Original name: `voucher.plannedShipmentDate`.
  @JsonValue('voucher.plannedShipmentDate')
  undefined1('voucher.plannedShipmentDate'),

  /// Incorrect name has been replaced. Original name: `voucher.plannedReceiptDate`.
  @JsonValue('voucher.plannedReceiptDate')
  undefined2('voucher.plannedReceiptDate'),

  /// Incorrect name has been replaced. Original name: `voucher.plannedWorkDate`.
  @JsonValue('voucher.plannedWorkDate')
  undefined3('voucher.plannedWorkDate'),

  /// Incorrect name has been replaced. Original name: `voucher.deliveryFromOfficeId`.
  @JsonValue('voucher.deliveryFromOfficeId')
  undefined4('voucher.deliveryFromOfficeId'),

  /// Incorrect name has been replaced. Original name: `voucher.deliveryToOfficeId`.
  @JsonValue('voucher.deliveryToOfficeId')
  undefined5('voucher.deliveryToOfficeId'),

  /// Incorrect name has been replaced. Original name: `voucher.finalDeliveryToOfficeId`.
  @JsonValue('voucher.finalDeliveryToOfficeId')
  undefined6('voucher.finalDeliveryToOfficeId'),

  /// Incorrect name has been replaced. Original name: `voucher.remarks`.
  @JsonValue('voucher.remarks')
  undefined7('voucher.remarks'),

  /// Incorrect name has been replaced. Original name: `detail.itemVariantId`.
  @JsonValue('detail.itemVariantId')
  undefined8('detail.itemVariantId'),

  /// Incorrect name has been replaced. Original name: `detail.packageQuantity`.
  @JsonValue('detail.packageQuantity')
  undefined9('detail.packageQuantity'),

  /// Incorrect name has been replaced. Original name: `detail.looseQuantity`.
  @JsonValue('detail.looseQuantity')
  undefined10('detail.looseQuantity'),

  /// Incorrect name has been replaced. Original name: `detail.unitsPerPackage`.
  @JsonValue('detail.unitsPerPackage')
  undefined11('detail.unitsPerPackage'),

  /// Incorrect name has been replaced. Original name: `detail.unitWeight`.
  @JsonValue('detail.unitWeight')
  undefined12('detail.unitWeight'),

  /// Incorrect name has been replaced. Original name: `detail.transactionLineNumber`.
  @JsonValue('detail.transactionLineNumber')
  undefined13('detail.transactionLineNumber'),

  /// Incorrect name has been replaced. Original name: `detail.logisticsStockTypeCode`.
  @JsonValue('detail.logisticsStockTypeCode')
  undefined14('detail.logisticsStockTypeCode'),

  /// Incorrect name has been replaced. Original name: `transaction.importKey`.
  @JsonValue('transaction.importKey')
  undefined15('transaction.importKey'),

  /// Incorrect name has been replaced. Original name: `voucher.importKey`.
  @JsonValue('voucher.importKey')
  undefined16('voucher.importKey'),

  /// Incorrect name has been replaced. Original name: `detail.importKey`.
  @JsonValue('detail.importKey')
  undefined17('detail.importKey'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const CsvColumnMappingTargetField(this.json);

  factory CsvColumnMappingTargetField.fromJson(String json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<CsvColumnMappingTargetField> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
