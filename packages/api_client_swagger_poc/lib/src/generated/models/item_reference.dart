// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_reference.freezed.dart';
part 'item_reference.g.dart';

@Freezed()
abstract class ItemReference with _$ItemReference {
  const factory ItemReference({
    required String itemId,
    required String version,
    required String title,
  }) = _ItemReference;

  factory ItemReference.fromJson(Map<String, Object?> json) =>
      _$ItemReferenceFromJson(json);
}
