// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'technical_id.dart';

part 'action_input.freezed.dart';
part 'action_input.g.dart';

@Freezed()
abstract class ActionInput with _$ActionInput {
  const factory ActionInput({
    required TechnicalId fieldId,

    /// Value validated against the ActionFieldDefinition selected during Session loading
    required dynamic value,
  }) = _ActionInput;

  factory ActionInput.fromJson(Map<String, Object?> json) =>
      _$ActionInputFromJson(json);
}
