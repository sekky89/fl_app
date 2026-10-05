// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

@JsonEnum()
enum UpdatePartyRequestRoles {
  @JsonValue('own_organization')
  ownOrganization('own_organization'),
  @JsonValue('stock_owner')
  stockOwner('stock_owner'),
  @JsonValue('supplier')
  supplier('supplier'),
  @JsonValue('customer')
  customer('customer'),
  /// Default value for all unparsed values, allows backward compatibility when adding new values on the backend.
  $unknown(null);

  const UpdatePartyRequestRoles(this.json);

  factory UpdatePartyRequestRoles.fromJson(String json) => values.firstWhere(
        (e) => e.json == json,
        orElse: () => $unknown,
      );

  final String? json;

  @override
  String toString() => json?.toString() ?? super.toString();
  /// Returns all defined enum values excluding the $unknown value.
  static List<UpdatePartyRequestRoles> get $valuesDefined => values.where((value) => value != $unknown).toList();
}
