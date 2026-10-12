// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'inventory_count.dart';

part 'inventory_count_page.freezed.dart';
part 'inventory_count_page.g.dart';

@Freezed()
abstract class InventoryCountPage with _$InventoryCountPage {
  const factory InventoryCountPage({required List<InventoryCount> items, required int? nextAfterId}) =
      _InventoryCountPage;

  factory InventoryCountPage.fromJson(Map<String, Object?> json) => _$InventoryCountPageFromJson(json);
}
