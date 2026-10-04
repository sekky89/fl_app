// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum CreateWarehouseWorkRequestType {
  @JsonValue('receipt')
  receipt('receipt'),
  @JsonValue('shipment')
  shipment('shipment'),
  @JsonValue('transfer')
  transfer('transfer'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const CreateWarehouseWorkRequestType(this.json);

  factory CreateWarehouseWorkRequestType.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<CreateWarehouseWorkRequestType> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
