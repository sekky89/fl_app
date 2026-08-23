// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'list_step_definition_step_id.dart';
import 'localized_text.dart';
import 'technical_id.dart';

part 'list_step_definition.freezed.dart';
part 'list_step_definition.g.dart';

@Freezed()
abstract class ListStepDefinition with _$ListStepDefinition {
  const factory ListStepDefinition({
    required ListStepDefinitionStepId stepId,
    required TechnicalId screenId,
    required TechnicalId routeId,
    required LocalizedText title,
    List<TechnicalId>? filterIds,
  }) = _ListStepDefinition;

  factory ListStepDefinition.fromJson(Map<String, Object?> json) =>
      _$ListStepDefinitionFromJson(json);
}
