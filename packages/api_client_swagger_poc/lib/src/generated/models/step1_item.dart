// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'display_value.dart';
import 'technical_id.dart';

part 'step1_item.freezed.dart';
part 'step1_item.g.dart';

@Freezed()
abstract class Step1Item with _$Step1Item {
  const factory Step1Item({
    required String itemId,
    required String version,
    required String title,
    required TechnicalId status,
    required List<DisplayValue> displayValues,
    String? subtitle,
  }) = _Step1Item;

  factory Step1Item.fromJson(Map<String, Object?> json) =>
      _$Step1ItemFromJson(json);
}
