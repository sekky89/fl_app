// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'item_reference.dart';
import 'step2_item.dart';

part 'step2_item_page.freezed.dart';
part 'step2_item_page.g.dart';

@Freezed()
abstract class Step2ItemPage with _$Step2ItemPage {
  const factory Step2ItemPage({
    required ItemReference step1Item,
    required List<Step2Item> items,
    required bool hasMore,
    String? nextCursor,
  }) = _Step2ItemPage;

  factory Step2ItemPage.fromJson(Map<String, Object?> json) =>
      _$Step2ItemPageFromJson(json);
}
