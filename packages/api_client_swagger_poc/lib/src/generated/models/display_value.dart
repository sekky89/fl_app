// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'localized_text.dart';
import 'technical_id.dart';

part 'display_value.freezed.dart';
part 'display_value.g.dart';

@Freezed()
abstract class DisplayValue with _$DisplayValue {
  const factory DisplayValue({
    required TechnicalId fieldId,
    required LocalizedText label,
    required String value,
  }) = _DisplayValue;

  factory DisplayValue.fromJson(Map<String, Object?> json) =>
      _$DisplayValueFromJson(json);
}
