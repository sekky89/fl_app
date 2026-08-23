// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_configuration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionConfiguration _$SessionConfigurationFromJson(
  Map<String, dynamic> json,
) => _SessionConfiguration(
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  configurationVersion: json['configurationVersion'] as String,
  generatedAt: DateTime.parse(json['generatedAt'] as String),
  currentUser: CurrentUser.fromJson(
    json['currentUser'] as Map<String, dynamic>,
  ),
  workflows: (json['workflows'] as List<dynamic>)
      .map((e) => WorkflowDefinition.fromJson(e as Map<String, dynamic>))
      .toList(),
  routes: (json['routes'] as List<dynamic>)
      .map((e) => RouteDefinition.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SessionConfigurationToJson(
  _SessionConfiguration instance,
) => <String, dynamic>{
  'schemaVersion': instance.schemaVersion,
  'configurationVersion': instance.configurationVersion,
  'generatedAt': instance.generatedAt.toIso8601String(),
  'currentUser': instance.currentUser,
  'workflows': instance.workflows,
  'routes': instance.routes,
};
