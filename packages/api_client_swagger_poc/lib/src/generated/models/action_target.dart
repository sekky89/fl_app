// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'action_input.dart';

part 'action_target.freezed.dart';
part 'action_target.g.dart';

@Freezed()
abstract class ActionTarget with _$ActionTarget {
  const factory ActionTarget({
    required String itemId,
    required String expectedVersion,
    required List<ActionInput> inputs,
  }) = _ActionTarget;

  factory ActionTarget.fromJson(Map<String, Object?> json) =>
      _$ActionTargetFromJson(json);
}
