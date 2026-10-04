import 'package:api_client/api_client.dart' as api;
import 'package:fl_app/domain/session/session_configuration.dart' as domain;
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';

/// Reads the login-session snapshot from the generated OpenAPI client.
final class ApiSessionRepository implements SessionRepository {
  /// Creates an API-backed repository for one authenticated session.
  const ApiSessionRepository({
    required this.clientFactory,
    required this.baseUrl,
    required this.acceptLanguage,
  });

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
        currentUser: domain.CurrentUser(
          userId: source.currentUser.userId,
          displayName: source.currentUser.displayName,
        ),
        workflows: source.workflows.map((workflow) => domain.WorkflowDefinition(
          workflowId: workflow.workflowId,
          menuOrder: workflow.menuOrder,
          menuLabel: _localized(workflow.menuLabel),
          iconKey: workflow.iconKey,
          rootRouteId: workflow.rootRouteId,
          step1: _step(workflow.step1),
          step2: _step(workflow.step2),
          actions: workflow.actions.map((action) => domain.WorkflowActionDefinition(
            actionId: action.actionId,
            label: _localized(action.label),
            target: switch (action.target) {
              api.ActionDefinitionTarget.singleItem => domain.ActionTarget.singleItem,
              api.ActionDefinitionTarget.selectedItems => domain.ActionTarget.selectedItems,
              api.ActionDefinitionTarget.entireStep => domain.ActionTarget.entireStep,
              api.ActionDefinitionTarget.$unknown => throw const FormatException('Unknown action target'),
            },
          )).toList(growable: false),
        )).toList(growable: false),
        routes: source.routes.map((route) => domain.RouteDefinition(
          routeId: route.routeId,
          screenId: route.screenId,
          path: route.path,
          parentRouteId: route.parentRouteId,
          presentation: switch (route.presentation) {
            api.RouteDefinitionPresentation.page => domain.RoutePresentation.page,
            api.RouteDefinitionPresentation.fullscreenDialog => domain.RoutePresentation.fullscreenDialog,
            api.RouteDefinitionPresentation.$unknown => throw const FormatException('Unknown route presentation'),
          },
          scope: switch (route.scope) {
            api.RouteDefinitionScope.loginSession => domain.RouteScope.loginSession,
            api.RouteDefinitionScope.businessFlow => domain.RouteScope.businessFlow,
            api.RouteDefinitionScope.page => domain.RouteScope.page,
            api.RouteDefinitionScope.$unknown => throw const FormatException('Unknown route scope'),
          },
        )).toList(growable: false),
      );
    } finally {
      connection.close(force: true);
    }
  }

  @override
  Future<List<domain.Step1Item>> loadStep1Items(String workflowId) async {
    final connection = clientFactory.create(baseUrl);
    try {
      final response = await connection.workflows.listStep1Items(
        workflowId: workflowId,
        acceptLanguage: api.AcceptLanguage.fromJson(acceptLanguage()),
      );
      return response.data.items.map((item) => domain.Step1Item(
        itemId: item.itemId,
        title: item.title,
        subtitle: item.subtitle ?? '',
        status: item.status,
      )).toList(growable: false);
    } finally {
      connection.close(force: true);
    }
  }

  @override
  Future<List<domain.Step2Item>> loadStep2Items(String workflowId, String step1ItemId) async {
    final connection = clientFactory.create(baseUrl);
    try {
      final response = await connection.workflows.listStep2Items(
        workflowId: workflowId,
        step1ItemId: step1ItemId,
        acceptLanguage: api.AcceptLanguage.fromJson(acceptLanguage()),
      );
      return response.data.items.map((item) => domain.Step2Item(
        itemId: item.itemId,
        title: item.title,
        subtitle: item.subtitle ?? '',
        status: item.status,
        quantity: num.tryParse(_displayValue(item.displayValues, 'expected_quantity') ?? '') ?? 0,
        unit: _displayValue(item.displayValues, 'unit') ?? '',
      )).toList(growable: false);
    } finally {
      connection.close(force: true);
    }
  }
}

domain.LocalizedText _localized(api.LocalizedText source) => domain.LocalizedText(ja: source.ja, en: source.en);

domain.ListStepDefinition _step(api.ListStepDefinition source) => domain.ListStepDefinition(
  stepId: source.stepId.json ?? '',
  screenId: source.screenId,
  routeId: source.routeId,
  title: _localized(source.title),
);

String? _displayValue(List<api.DisplayValue> values, String fieldId) {
  for (final value in values) {
    if (value.fieldId == fieldId) return value.value;
  }
  return null;
}
