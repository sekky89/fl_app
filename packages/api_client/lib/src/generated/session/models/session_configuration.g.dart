// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_configuration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SessionConfiguration _$SessionConfigurationFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['schemaVersion', 'configurationVersion', 'generatedAt', 'currentUser', 'workflows', 'routes'],
    requiredKeys: const ['schemaVersion', 'configurationVersion', 'generatedAt', 'currentUser', 'workflows', 'routes'],
    disallowNullValues: const [
      'schemaVersion',
      'configurationVersion',
      'generatedAt',
      'currentUser',
      'workflows',
      'routes',
    ],
  );
  return SessionConfiguration(
    schemaVersion: SessionConfiguration._read_schemaVersion(json['schemaVersion']),
    configurationVersion: json['configurationVersion'] as String,
    generatedAt: SessionConfiguration._read_generatedAt(json['generatedAt']),
    currentUser: CurrentUser.fromJson(json['currentUser'] as Map<String, dynamic>),
    workflows: (json['workflows'] as List<dynamic>)
        .map((e) => WorkflowDefinition.fromJson(e as Map<String, dynamic>))
        .toList(),
    routes: (json['routes'] as List<dynamic>).map((e) => RouteDefinition.fromJson(e as Map<String, dynamic>)).toList(),
  );
}

Map<String, dynamic> _$SessionConfigurationToJson(SessionConfiguration instance) => <String, dynamic>{
  'schemaVersion': ?SessionConfiguration._write_schemaVersion(instance.schemaVersion),
  'configurationVersion': instance.configurationVersion,
  'generatedAt': ?SessionConfiguration._write_generatedAt(instance.generatedAt),
  'currentUser': instance.currentUser.toJson(),
  'workflows': instance.workflows.map((e) => e.toJson()).toList(),
  'routes': instance.routes.map((e) => e.toJson()).toList(),
};
