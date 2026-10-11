// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

/// Fixed-weight or variable-weight item.
@JsonEnum()
enum ItemWeightType {
  @JsonValue('fixed')
  fixed('fixed'),
  @JsonValue('variable')
  variable('variable'),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const ItemWeightType(this.json);

  factory ItemWeightType.fromJson(String json) => values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<ItemWeightType> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
