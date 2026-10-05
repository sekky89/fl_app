// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'party_roles.dart';

part 'party.freezed.dart';
part 'party.g.dart';

@Freezed()
abstract class Party with _$Party {
  const factory Party({
    required String partyId,
    required String code,
    required String name,
    required List<PartyRoles> roles,
    required bool active,
  }) = _Party;
  
  factory Party.fromJson(Map<String, Object?> json) => _$PartyFromJson(json);
}
