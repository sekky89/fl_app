// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum WarehouseWorkStatus {
  @JsonValue('draft')
  draft('draft'),
  @JsonValue('released')
  released('released'),
  @JsonValue('completed')
  completed('completed'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const WarehouseWorkStatus(this.json);

  factory WarehouseWorkStatus.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<WarehouseWorkStatus> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
