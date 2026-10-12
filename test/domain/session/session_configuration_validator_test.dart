import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_configuration_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const supportedScreenIds = {'receiving_partner', 'receiving_item', 'receiving_work', 'sample_review'};

  test('accepts a supported multi-stage workflow', () {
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
        ConfigurationIssueCode.invalidRouteContract,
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
          screenId: 'receiving_partner',
          path: '/step1',
          parentRouteId: 'step2',
          presentation: RoutePresentation.page,
          scope: RouteScope.businessFlow,
        ),
        RouteDefinition(
          routeId: 'step2',
          screenId: 'receiving_item',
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
          screenId: 'sample_review',
          path: '/orphan/:workflowId',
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
          menuLabel: const LocalizedText(ja: '', en: 'Sample'),
          iconKey: workflow.iconKey,
          rootRouteId: workflow.rootRouteId,
          steps: [
            workflow.steps.first,
            const WorkflowStepDefinition(
              stepId: 'item',
              screenId: 'receiving_item',
              routeId: 'step2',
              title: LocalizedText(ja: '商品', en: '   '),
            ),
            ...workflow.steps.skip(2),
          ],
        ),
      ],
      routes: base.routes,
    );

    expect(
      SessionConfigurationValidator.validate(
        invalid,
        supportedScreenIds: supportedScreenIds,
      ).where((issue) => issue.code == ConfigurationIssueCode.missingLocale).map((issue) => issue.subject),
      containsAll(<String>['workflow:receiving:menuLabel:ja', 'workflow:receiving:item:title:en']),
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
  schemaVersion: 2,
  configurationVersion: 'test',
  currentUser: CurrentUser(userId: 'user', displayName: 'Test User'),
  workflows: [
    WorkflowDefinition(
      workflowId: 'receiving',
      menuOrder: 0,
      menuLabel: LocalizedText(ja: '入荷', en: 'Receiving'),
      iconKey: 'sample',
      rootRouteId: 'step1',
      steps: [
        WorkflowStepDefinition(
          stepId: 'partner',
          screenId: 'receiving_partner',
          routeId: 'step1',
          title: LocalizedText(ja: '取引先', en: 'Partner'),
        ),
        WorkflowStepDefinition(
          stepId: 'item',
          screenId: 'receiving_item',
          routeId: 'step2',
          title: LocalizedText(ja: '商品', en: 'Items'),
        ),
        WorkflowStepDefinition(
          stepId: 'work',
          screenId: 'receiving_work',
          routeId: 'step3',
          title: LocalizedText(ja: '実績', en: 'Work'),
        ),
      ],
    ),
  ],
  routes: [
    RouteDefinition(
      routeId: 'step1',
      screenId: 'receiving_partner',
      path: '/receiving',
      presentation: RoutePresentation.page,
      scope: RouteScope.businessFlow,
    ),
    RouteDefinition(
      routeId: 'step2',
      screenId: 'receiving_item',
      path: '/receiving/items',
      parentRouteId: 'step1',
      presentation: RoutePresentation.page,
      scope: RouteScope.page,
    ),
    RouteDefinition(
      routeId: 'step3',
      screenId: 'receiving_work',
      path: '/receiving/items/work',
      parentRouteId: 'step2',
      presentation: RoutePresentation.page,
      scope: RouteScope.page,
    ),
  ],
);
