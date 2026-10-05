// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'lot.dart';

part 'lot_page.freezed.dart';
part 'lot_page.g.dart';

@Freezed()
abstract class LotPage with _$LotPage {
  const factory LotPage({
    required List<Lot> items,
    required bool hasMore,
    String? nextCursor,
  }) = _LotPage;
  
  factory LotPage.fromJson(Map<String, Object?> json) => _$LotPageFromJson(json);
}
