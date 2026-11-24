// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'route_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RouteDefinition _$RouteDefinitionFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['routeId', 'screenId', 'path', 'parentRouteId', 'presentation', 'scope'],
    requiredKeys: const ['routeId', 'screenId', 'path', 'presentation', 'scope'],
    disallowNullValues: const ['path', 'presentation', 'scope'],
  );
  return RouteDefinition(
    routeId: RouteDefinition._read_routeId(json['routeId']),
    screenId: RouteDefinition._read_screenId(json['screenId']),
    path: json['path'] as String,
    parentRouteId: !json.containsKey('parentRouteId')
        ? null
        : RouteDefinition._read_parentRouteId(json['parentRouteId']),
    presentation: RouteDefinition._read_presentation(json['presentation']),
    scope: RouteDefinition._read_scope(json['scope']),
  );
}

Map<String, dynamic> _$RouteDefinitionToJson(RouteDefinition instance) => <String, dynamic>{
  'routeId': RouteDefinition._write_routeId(instance.routeId),
  'screenId': RouteDefinition._write_screenId(instance.screenId),
  'path': instance.path,
  if (instance.parentRouteId case final $value?) 'parentRouteId': RouteDefinition._write_parentRouteId($value),
  'presentation': ?RouteDefinition._write_presentation(instance.presentation),
  'scope': ?RouteDefinition._write_scope(instance.scope),
};
