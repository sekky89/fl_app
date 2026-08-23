// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'action_field_definition_value_type.dart';
import 'localized_text.dart';
import 'technical_id.dart';

part 'action_field_definition.freezed.dart';
part 'action_field_definition.g.dart';

@Freezed()
abstract class ActionFieldDefinition with _$ActionFieldDefinition {
  const factory ActionFieldDefinition({
    required TechnicalId fieldId,
    required LocalizedText label,
    required ActionFieldDefinitionValueType valueType,

    /// The name has been replaced because it contains a keyword. Original name: `required`.
    @JsonKey(name: 'required') required bool requiredValue,
    int? maxLength,
    num? minimum,
    num? maximum,
  }) = _ActionFieldDefinition;

  factory ActionFieldDefinition.fromJson(Map<String, Object?> json) =>
      _$ActionFieldDefinitionFromJson(json);
}
