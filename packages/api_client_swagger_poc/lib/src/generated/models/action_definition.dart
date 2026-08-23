// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'action_definition_target.dart';
import 'action_field_definition.dart';
import 'localized_text.dart';
import 'technical_id.dart';

part 'action_definition.freezed.dart';
part 'action_definition.g.dart';

@Freezed()
abstract class ActionDefinition with _$ActionDefinition {
  const factory ActionDefinition({
    required TechnicalId actionId,
    required LocalizedText label,
    required ActionDefinitionTarget target,
    required List<ActionFieldDefinition> inputFields,
    @Default(false) bool requiresConfirmation,
  }) = _ActionDefinition;

  factory ActionDefinition.fromJson(Map<String, Object?> json) =>
      _$ActionDefinitionFromJson(json);
}
