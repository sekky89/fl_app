// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum ActionFieldDefinitionValueType {
  @JsonValue('string')
  string('string'),
  @JsonValue('integer')
  integer('integer'),
  @JsonValue('decimal')
  decimal('decimal'),
  @JsonValue('boolean')
  boolean('boolean'),
  @JsonValue('date')
  date('date'),
  @JsonValue('date_time')
  dateTime('date_time'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const ActionFieldDefinitionValueType(this.json);

  factory ActionFieldDefinitionValueType.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<ActionFieldDefinitionValueType> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
