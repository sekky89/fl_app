// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum BusinessDocumentType {
  @JsonValue('receipt')
  receipt('receipt'),
  @JsonValue('shipment')
  shipment('shipment'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const BusinessDocumentType(this.json);

  factory BusinessDocumentType.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<BusinessDocumentType> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
