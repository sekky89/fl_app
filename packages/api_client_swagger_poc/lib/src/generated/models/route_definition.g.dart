// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'route_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RouteDefinition _$RouteDefinitionFromJson(Map<String, dynamic> json) =>
    _RouteDefinition(
      routeId: json['routeId'] as String,
      screenId: json['screenId'] as String,
      path: json['path'] as String,
      presentation: RouteDefinitionPresentation.fromJson(
        json['presentation'] as String,
      ),
      scope: RouteDefinitionScope.fromJson(json['scope'] as String),
      parentRouteId: json['parentRouteId'] as String?,
    );

Map<String, dynamic> _$RouteDefinitionToJson(
  _RouteDefinition instance,
) => <String, dynamic>{
  'routeId': instance.routeId,
  'screenId': instance.screenId,
  'path': instance.path,
  'presentation': _$RouteDefinitionPresentationEnumMap[instance.presentation]!,
  'scope': _$RouteDefinitionScopeEnumMap[instance.scope]!,
  'parentRouteId': instance.parentRouteId,
};

const _$RouteDefinitionPresentationEnumMap = {
  RouteDefinitionPresentation.page: 'page',
  RouteDefinitionPresentation.fullscreenDialog: 'fullscreen_dialog',
  RouteDefinitionPresentation.$unknown: r'$unknown',
};

const _$RouteDefinitionScopeEnumMap = {
  RouteDefinitionScope.loginSession: 'login_session',
  RouteDefinitionScope.businessFlow: 'business_flow',
  RouteDefinitionScope.page: 'page',
  RouteDefinitionScope.$unknown: r'$unknown',
};
