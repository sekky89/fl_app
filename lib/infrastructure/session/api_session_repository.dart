import 'package:api_client/api_client.dart' as api;
import 'package:fl_app/domain/session/session_configuration.dart' as domain;
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';

/// Reads the login-session snapshot from the generated OpenAPI client.
final class ApiSessionRepository implements SessionRepository {
  /// Creates an API-backed repository for one authenticated session.
  const ApiSessionRepository({required this.clientFactory, required this.baseUrl, required this.acceptLanguage});

  /// Creates clients with the current access token.
  final ApiClientFactory clientFactory;

  /// Base URL of the backend API.
  final String baseUrl;

  /// Language sent with API requests.
  final String Function() acceptLanguage;

  @override
  Future<domain.SessionConfiguration> loadConfiguration() async {
    final connection = clientFactory.create(baseUrl);
    try {
      final response = await connection.session.getSessionConfiguration(
        acceptLanguage: api.AcceptLanguage.fromJson(acceptLanguage()),
      );
      final source = response.data;
      return domain.SessionConfiguration(
        schemaVersion: source.schemaVersion,
        configurationVersion: source.configurationVersion,
        currentUser: domain.CurrentUser(userId: source.currentUser.userId, displayName: source.currentUser.displayName),
        workflows: source.workflows
            .map(
              (workflow) => domain.WorkflowDefinition(
                workflowId: workflow.workflowId.value,
                menuOrder: workflow.menuOrder,
                menuLabel: _localized(workflow.menuLabel),
                iconKey: workflow.iconKey,
                rootRouteId: workflow.rootRouteId.value,
                steps: workflow.steps.map(_step).toList(growable: false),
              ),
            )
            .toList(growable: false),
        routes: source.routes
            .map(
              (route) => domain.RouteDefinition(
                routeId: route.routeId.value,
                screenId: route.screenId.value,
                path: route.path,
                parentRouteId: route.parentRouteId?.value,
                presentation: switch (route.presentation) {
                  api.RouteDefinitionPresentationKnown(value: api.RouteDefinitionPresentationValue.page) =>
                    domain.RoutePresentation.page,
                  api.RouteDefinitionPresentationKnown(value: api.RouteDefinitionPresentationValue.fullscreenDialog) =>
                    domain.RoutePresentation.fullscreenDialog,
                  api.RouteDefinitionPresentationUnknown() => throw const FormatException('Unknown route presentation'),
                },
                scope: switch (route.scope) {
                  api.RouteDefinitionScopeKnown(value: api.RouteDefinitionScopeValue.loginSession) =>
                    domain.RouteScope.loginSession,
                  api.RouteDefinitionScopeKnown(value: api.RouteDefinitionScopeValue.businessFlow) =>
                    domain.RouteScope.businessFlow,
                  api.RouteDefinitionScopeKnown(value: api.RouteDefinitionScopeValue.page) => domain.RouteScope.page,
                  api.RouteDefinitionScopeUnknown() => throw const FormatException('Unknown route scope'),
                },
              ),
            )
            .toList(growable: false),
      );
    } finally {
      connection.close(force: true);
    }
  }
}

domain.LocalizedText _localized(api.LocalizedText source) => domain.LocalizedText(ja: source.ja, en: source.en);

domain.WorkflowStepDefinition _step(api.WorkflowStepDefinition source) => domain.WorkflowStepDefinition(
  stepId: source.stepId.value,
  screenId: source.screenId.value,
  routeId: source.routeId.value,
  title: _localized(source.title),
);
