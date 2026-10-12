import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_repository.dart';

/// Test-owned session snapshot; production sessions always use the API adapter.
final class FixtureSessionRepository implements SessionRepository {
  /// Uses an immutable test configuration with optional asynchronous latency.
  const FixtureSessionRepository({this.delay = Duration.zero, this.configuration = fixtureSessionConfiguration});

  /// Simulated adapter latency for lifecycle scenarios.
  final Duration delay;

  /// Snapshot supplied to the session loader.
  final SessionConfiguration configuration;
  @override
  Future<SessionConfiguration> loadConfiguration() async {
    await Future<void>.delayed(delay);
    return configuration;
  }
}

/// Minimal current logistics graph for authentication and routing tests.
const fixtureSessionConfiguration = SessionConfiguration(
  schemaVersion: 2,
  configurationVersion: 'fixture-1',
  currentUser: CurrentUser(userId: 'fixture-user', displayName: 'Test User'),
  workflows: [
    WorkflowDefinition(
      workflowId: 'receiving',
      menuOrder: 0,
      menuLabel: LocalizedText(ja: '入荷', en: 'Receiving'),
      iconKey: 'logistics',
      rootRouteId: 'fixture-root',
      steps: [
        WorkflowStepDefinition(
          stepId: 'partner',
          screenId: BusinessScreenIds.receivingPartner,
          routeId: 'fixture-root',
          title: LocalizedText(ja: '商品選択', en: 'Select items'),
        ),
        WorkflowStepDefinition(
          stepId: 'item',
          screenId: BusinessScreenIds.receivingItem,
          routeId: 'fixture-item',
          title: LocalizedText(ja: '商品', en: 'Items'),
        ),
        WorkflowStepDefinition(
          stepId: 'work',
          screenId: BusinessScreenIds.receivingWork,
          routeId: 'fixture-work',
          title: LocalizedText(ja: '実績', en: 'Result'),
        ),
      ],
    ),
  ],
  routes: [
    RouteDefinition(
      routeId: 'fixture-root',
      screenId: BusinessScreenIds.receivingPartner,
      path: '/receiving',
      presentation: RoutePresentation.page,
      scope: RouteScope.businessFlow,
    ),
    RouteDefinition(
      routeId: 'fixture-item',
      screenId: BusinessScreenIds.receivingItem,
      path: '/receiving/items',
      parentRouteId: 'fixture-root',
      presentation: RoutePresentation.page,
      scope: RouteScope.page,
    ),
    RouteDefinition(
      routeId: 'fixture-work',
      screenId: BusinessScreenIds.receivingWork,
      path: '/receiving/items/work',
      parentRouteId: 'fixture-item',
      presentation: RoutePresentation.page,
      scope: RouteScope.page,
    ),
  ],
);
