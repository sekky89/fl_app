// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'action_item_result_state.dart';

part 'action_item_result.freezed.dart';
part 'action_item_result.g.dart';

@Freezed()
abstract class ActionItemResult with _$ActionItemResult {
  const factory ActionItemResult({
    required String itemId,
    required ActionItemResultState state,
    String? newVersion,
    String? errorCode,
  }) = _ActionItemResult;

  factory ActionItemResult.fromJson(Map<String, Object?> json) =>
      _$ActionItemResultFromJson(json);
}
