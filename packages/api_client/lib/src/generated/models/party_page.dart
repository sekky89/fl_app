// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'party.dart';

part 'party_page.freezed.dart';
part 'party_page.g.dart';

@Freezed()
abstract class PartyPage with _$PartyPage {
  const factory PartyPage({
    required List<Party> items,
    required bool hasMore,
    String? nextCursor,
  }) = _PartyPage;
  
  factory PartyPage.fromJson(Map<String, Object?> json) => _$PartyPageFromJson(json);
}
