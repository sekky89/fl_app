import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_configuration_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const supportedScreenIds = {'workflow_step1', 'workflow_step2', 'inventory_review'};

  test('accepts a supported two-step workflow', () {
    expect(SessionConfigurationValidator.validate(_configuration(), supportedScreenIds: supportedScreenIds), isEmpty);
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
    final codes = SessionConfigurationValidator.validate(
      invalid,
      supportedScreenIds: supportedScreenIds,
    ).map((issue) => issue.code);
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
      SessionConfigurationValidator.validate(
        invalid,
        supportedScreenIds: supportedScreenIds,
      ).map((issue) => issue.code),
      contains(ConfigurationIssueCode.cyclicRoute),
    );
  });

  test('rejects every route that is not connected to a workflow root', () {
    final base = _configuration();
    final invalid = SessionConfiguration(
      schemaVersion: base.schemaVersion,
      configurationVersion: base.configurationVersion,
      currentUser: base.currentUser,
      workflows: base.workflows,
      routes: [
        ...base.routes,
        const RouteDefinition(
          routeId: 'orphan-review',
          screenId: 'inventory_review',
          path: '/orphan/:workflowId/:flowInstanceId',
          presentation: RoutePresentation.page,
          scope: RouteScope.page,
        ),
      ],
    );

    expect(
      SessionConfigurationValidator.validate(invalid, supportedScreenIds: supportedScreenIds),
      contains(
        isA<ConfigurationIssue>()
            .having((issue) => issue.code, 'code', ConfigurationIssueCode.unreachableRoute)
            .having((issue) => issue.subject, 'subject', 'orphan-review'),
      ),
    );
  });

  test('rejects missing Japanese or English workflow labels', () {
    final base = _configuration();
    final workflow = base.workflows.single;
    final invalid = SessionConfiguration(
      schemaVersion: base.schemaVersion,
      configurationVersion: base.configurationVersion,
      currentUser: base.currentUser,
      workflows: [
        WorkflowDefinition(
          workflowId: workflow.workflowId,
          menuOrder: workflow.menuOrder,
          menuLabel: const LocalizedText(ja: '', en: 'Inventory'),
          iconKey: workflow.iconKey,
          rootRouteId: workflow.rootRouteId,
          step1: workflow.step1,
          step2: const ListStepDefinition(
            stepId: 'step2',
            screenId: 'workflow_step2',
            routeId: 'step2',
            title: LocalizedText(ja: '商品', en: '   '),
          ),
          actions: workflow.actions,
        ),
      ],
      routes: base.routes,
    );

    expect(
      SessionConfigurationValidator.validate(
        invalid,
        supportedScreenIds: supportedScreenIds,
      ).where((issue) => issue.code == ConfigurationIssueCode.missingLocale).map((issue) => issue.subject),
      containsAll(<String>['workflow:inventory:menuLabel:ja', 'workflow:inventory:step2:title:en']),
    );
  });

  test('reports duplicate route names independently of duplicate paths', () {
    final base = _configuration();
    final invalid = SessionConfiguration(
      schemaVersion: base.schemaVersion,
      configurationVersion: base.configurationVersion,
      currentUser: base.currentUser,
      workflows: base.workflows,
      routes: [base.routes.first, base.routes.last, base.routes.last],
    );

    expect(
      SessionConfigurationValidator.validate(
        invalid,
        supportedScreenIds: supportedScreenIds,
      ).map((issue) => issue.code),
      contains(ConfigurationIssueCode.duplicateRouteId),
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
