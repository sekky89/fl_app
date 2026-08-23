// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum ActionDefinitionTarget {
  @JsonValue('single_item')
  singleItem('single_item'),
  @JsonValue('selected_items')
  selectedItems('selected_items'),
  @JsonValue('entire_step')
  entireStep('entire_step'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const ActionDefinitionTarget(this.json);

  factory ActionDefinitionTarget.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<ActionDefinitionTarget> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
