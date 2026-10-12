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
  schemaVersion: 1,
  configurationVersion: 'fixture-1',
  currentUser: CurrentUser(userId: 'fixture-user', displayName: 'Test User'),
  workflows: [
    WorkflowDefinition(
      workflowId: 'receiving',
      menuOrder: 0,
      menuLabel: LocalizedText(ja: '入荷', en: 'Receiving'),
      iconKey: 'logistics',
      rootRouteId: 'fixture-root',
      step1: ListStepDefinition(
        stepId: 'step1',
        screenId: BusinessScreenIds.logisticsHub,
        routeId: 'fixture-root',
        title: LocalizedText(ja: '商品選択', en: 'Select items'),
      ),
      step2: ListStepDefinition(
        stepId: 'step2',
        screenId: BusinessScreenIds.logisticsWork,
        routeId: 'fixture-work',
        title: LocalizedText(ja: '作業', en: 'Work'),
      ),
    ),
  ],
  routes: [
    RouteDefinition(
      routeId: 'fixture-root',
      screenId: BusinessScreenIds.logisticsHub,
      path: '/workflows/:workflowId/step-1',
      presentation: RoutePresentation.page,
      scope: RouteScope.businessFlow,
    ),
    RouteDefinition(
      routeId: 'fixture-work',
      screenId: BusinessScreenIds.logisticsWork,
      path: '/workflows/:workflowId/step-2/:step1ItemId',
      parentRouteId: 'fixture-root',
      presentation: RoutePresentation.page,
      scope: RouteScope.page,
    ),
  ],
);
