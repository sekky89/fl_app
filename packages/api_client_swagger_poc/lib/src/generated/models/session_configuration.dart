// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'current_user.dart';
import 'route_definition.dart';
import 'workflow_definition.dart';

part 'session_configuration.freezed.dart';
part 'session_configuration.g.dart';

@Freezed()
abstract class SessionConfiguration with _$SessionConfiguration {
  const factory SessionConfiguration({
    required int schemaVersion,
    required String configurationVersion,
    required DateTime generatedAt,
    required CurrentUser currentUser,
    required List<WorkflowDefinition> workflows,
    required List<RouteDefinition> routes,
  }) = _SessionConfiguration;

  factory SessionConfiguration.fromJson(Map<String, Object?> json) =>
      _$SessionConfigurationFromJson(json);
}
