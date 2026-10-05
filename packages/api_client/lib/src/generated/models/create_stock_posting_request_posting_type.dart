// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum CreateStockPostingRequestPostingType {
  @JsonValue('opening')
  opening('opening'),
  @JsonValue('receipt')
  receipt('receipt'),
  @JsonValue('shipment')
  shipment('shipment'),
  @JsonValue('transfer')
  transfer('transfer'),
  @JsonValue('package_conversion')
  packageConversion('package_conversion'),
  @JsonValue('ownership_transfer')
  ownershipTransfer('ownership_transfer'),
  @JsonValue('adjustment')
  adjustment('adjustment'),
  @JsonValue('reversal')
  reversal('reversal'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const CreateStockPostingRequestPostingType(this.json);

  factory CreateStockPostingRequestPostingType.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<CreateStockPostingRequestPostingType> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
