// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'route_definition_presentation.dart';
import 'route_definition_scope.dart';
import 'technical_id.dart';

part 'route_definition.freezed.dart';
part 'route_definition.g.dart';

@Freezed()
abstract class RouteDefinition with _$RouteDefinition {
  const factory RouteDefinition({
    required TechnicalId routeId,
    required TechnicalId screenId,
    required String path,
    required RouteDefinitionPresentation presentation,
    required RouteDefinitionScope scope,
    TechnicalId? parentRouteId,
  }) = _RouteDefinition;

  factory RouteDefinition.fromJson(Map<String, Object?> json) =>
      _$RouteDefinitionFromJson(json);
}
