// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'display_value.dart';
import 'technical_id.dart';

part 'step2_item.freezed.dart';
part 'step2_item.g.dart';

@Freezed()
abstract class Step2Item with _$Step2Item {
  const factory Step2Item({
    required String itemId,
    required String version,
    required String title,
    required TechnicalId status,
    required List<DisplayValue> displayValues,
    required List<TechnicalId> availableActionIds,
    String? subtitle,
  }) = _Step2Item;

  factory Step2Item.fromJson(Map<String, Object?> json) =>
      _$Step2ItemFromJson(json);
}
