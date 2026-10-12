// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum LogisticsWorkOrderSortingMethod {
  @JsonValue('labeling_and_sorting')
  labelingAndSorting('labeling_and_sorting'),
  @JsonValue('container_sorting')
  containerSorting('container_sorting'),

  /// The name has been replaced because it contains a keyword. Original name: `null`.
  @JsonValue(null)
  valueNull(null),

  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const LogisticsWorkOrderSortingMethod(this.json);

  factory LogisticsWorkOrderSortingMethod.fromJson(String? json) =>
      values.firstWhere((e) => e.json == json, orElse: () => $unknown);

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();

  /// Returns all defined enum values excluding the $unknown value.
  static List<LogisticsWorkOrderSortingMethod> get $valuesDefined =>
      values.where((value) => value != $unknown).toList();
}
