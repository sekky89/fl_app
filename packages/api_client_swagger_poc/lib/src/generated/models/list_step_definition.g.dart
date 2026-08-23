// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_step_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListStepDefinition _$ListStepDefinitionFromJson(Map<String, dynamic> json) =>
    _ListStepDefinition(
      stepId: ListStepDefinitionStepId.fromJson(json['stepId'] as String),
      screenId: json['screenId'] as String,
      routeId: json['routeId'] as String,
      title: LocalizedText.fromJson(json['title'] as Map<String, dynamic>),
      filterIds: (json['filterIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ListStepDefinitionToJson(_ListStepDefinition instance) =>
    <String, dynamic>{
      'stepId': _$ListStepDefinitionStepIdEnumMap[instance.stepId]!,
      'screenId': instance.screenId,
      'routeId': instance.routeId,
      'title': instance.title,
      'filterIds': instance.filterIds,
    };

const _$ListStepDefinitionStepIdEnumMap = {
  ListStepDefinitionStepId.step1: 'step1',
  ListStepDefinitionStepId.step2: 'step2',
  ListStepDefinitionStepId.$unknown: r'$unknown',
};
