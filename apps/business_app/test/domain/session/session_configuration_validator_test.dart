import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_configuration_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepts a supported two-step workflow', () {
    expect(SessionConfigurationValidator.validate(_configuration()), isEmpty);
  });

  test('reports unknown screens, missing parents, and duplicate paths', () {
    final base = _configuration();
    final invalid = SessionConfiguration(
      schemaVersion: base.schemaVersion,
      configurationVersion: base.configurationVersion,
      currentUser: base.currentUser,
      workflows: base.workflows,
      routes: [
        base.routes.first,
        RouteDefinition(
          routeId: 'step2',
          screenId: 'server_widget',
          path: base.routes.first.path,
          parentRouteId: 'missing',
          presentation: RoutePresentation.page,
          scope: RouteScope.page,
        ),
      ],
    );
    final codes = SessionConfigurationValidator.validate(invalid).map((issue) => issue.code);
    expect(
      codes,
      containsAll([
        ConfigurationIssueCode.duplicateRoutePath,
        ConfigurationIssueCode.unknownScreen,
        ConfigurationIssueCode.missingParent,
        ConfigurationIssueCode.invalidWorkflowSteps,
      ]),
    );
  });

  test('reports cyclic route parents', () {
    final base = _configuration();
    final invalid = SessionConfiguration(
      schemaVersion: base.schemaVersion,
      configurationVersion: base.configurationVersion,
      currentUser: base.currentUser,
      workflows: base.workflows,
      routes: const [
        RouteDefinition(
          routeId: 'step1',
          screenId: 'workflow_step1',
          path: '/step1',
          parentRouteId: 'step2',
          presentation: RoutePresentation.page,
          scope: RouteScope.businessFlow,
        ),
        RouteDefinition(
          routeId: 'step2',
          screenId: 'workflow_step2',
          path: '/step2',
          parentRouteId: 'step1',
          presentation: RoutePresentation.page,
          scope: RouteScope.page,
        ),
      ],
    );
    expect(
      SessionConfigurationValidator.validate(invalid).map((issue) => issue.code),
      contains(ConfigurationIssueCode.cyclicRoute),
    );
  });
}

SessionConfiguration _configuration() => const SessionConfiguration(
  schemaVersion: 1,
  configurationVersion: 'test',
  currentUser: CurrentUser(userId: 'user', displayName: 'Test User'),
  workflows: [
    WorkflowDefinition(
      workflowId: 'inventory',
      menuOrder: 0,
      menuLabel: LocalizedText(ja: '棚卸', en: 'Inventory'),
      iconKey: 'inventory',
      rootRouteId: 'step1',
      step1: ListStepDefinition(
        stepId: 'step1',
        screenId: 'workflow_step1',
        routeId: 'step1',
        title: LocalizedText(ja: 'エリア', en: 'Area'),
      ),
      step2: ListStepDefinition(
        stepId: 'step2',
        screenId: 'workflow_step2',
        routeId: 'step2',
        title: LocalizedText(ja: '商品', en: 'Items'),
      ),
      actions: [],
    ),
  ],
  routes: [
    RouteDefinition(
      routeId: 'step1',
      screenId: 'workflow_step1',
      path: '/workflows/:workflowId/:flowInstanceId/step-1',
      presentation: RoutePresentation.page,
      scope: RouteScope.businessFlow,
    ),
    RouteDefinition(
      routeId: 'step2',
      screenId: 'workflow_step2',
      path: '/workflows/:workflowId/:flowInstanceId/step-2/:step1ItemId',
      parentRouteId: 'step1',
      presentation: RoutePresentation.page,
      scope: RouteScope.page,
    ),
  ],
);
