// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'step1_item.dart';

part 'step1_item_page.freezed.dart';
part 'step1_item_page.g.dart';

@Freezed()
abstract class Step1ItemPage with _$Step1ItemPage {
  const factory Step1ItemPage({
    required List<Step1Item> items,
    required bool hasMore,
    String? nextCursor,
  }) = _Step1ItemPage;

  factory Step1ItemPage.fromJson(Map<String, Object?> json) =>
      _$Step1ItemPageFromJson(json);
}
