import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/domain/session/session_repository.dart';

/// Deterministic session configuration and list data with simulated latency.
final class FakeSessionRepository implements SessionRepository {
  /// Uses the supplied session snapshot with simulated read latency.
  const FakeSessionRepository({
    this.delay = const Duration(milliseconds: 350),
    this.configuration = fixtureSessionConfiguration,
  });

  /// Simulated latency before a fixture operation resolves.
  final Duration delay;

  /// Configuration snapshot returned by this session fixture.
  final SessionConfiguration configuration;

  @override
  Future<SessionConfiguration> loadConfiguration() async {
    await Future<void>.delayed(delay);
    return configuration;
  }

  @override
  Future<List<Step1Item>> loadStep1Items(String workflowId) async {
    await Future<void>.delayed(delay);
    return const [
      Step1Item(itemId: 'zone-a', title: 'Aエリア', subtitle: '12棚・48ロケーション', status: '未着手'),
      Step1Item(itemId: 'zone-b', title: 'Bエリア', subtitle: '8棚・32ロケーション', status: '進行中'),
      Step1Item(itemId: 'zone-c', title: 'Cエリア', subtitle: '10棚・40ロケーション', status: '確認待ち'),
    ];
  }

  @override
  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId) async {
    await Future<void>.delayed(delay);
    return const [
      Step2Item(
        itemId: 'item-001',
        title: '商品 001',
        subtitle: 'ロケーション A-01-01',
        quantity: 24,
        unit: '個',
        status: '未確認',
      ),
      Step2Item(
        itemId: 'item-002',
        title: '商品 002',
        subtitle: 'ロケーション A-01-02',
        quantity: 8,
        unit: '個',
        status: '差異あり',
      ),
      Step2Item(
        itemId: 'item-003',
        title: '商品 003',
        subtitle: 'ロケーション A-01-03',
        quantity: 16,
        unit: '個',
        status: '確認済み',
      ),
      Step2Item(itemId: 'item-004', title: '商品 004', subtitle: 'ロケーション A-02-01', quantity: 5, unit: '箱', status: '未確認'),
    ];
  }
}

/// Default two-workflow configuration returned by development sessions.
const fixtureSessionConfiguration = SessionConfiguration(
  schemaVersion: 1,
  configurationVersion: 'fixture-1',
  currentUser: CurrentUser(userId: 'fixture-user', displayName: '山田 太郎'),
  workflows: [
    WorkflowDefinition(
      workflowId: 'inventory',
      menuOrder: 0,
      menuLabel: LocalizedText(ja: '棚卸', en: 'Inventory count'),
      iconKey: 'inventory',
      rootRouteId: 'inventory-step1',
      step1: ListStepDefinition(
        stepId: 'step1',
        screenId: BusinessScreenIds.workflowStep1,
        routeId: 'inventory-step1',
        title: LocalizedText(ja: 'エリアを選択', en: 'Select an area'),
      ),
      step2: ListStepDefinition(
        stepId: 'step2',
        screenId: BusinessScreenIds.workflowStep2,
        routeId: 'inventory-step2',
        title: LocalizedText(ja: '商品を確認', en: 'Review items'),
      ),
      actions: [
        WorkflowActionDefinition(
          actionId: 'review-selected',
          label: LocalizedText(ja: '選択した商品を確認', en: 'Review selected items'),
          target: ActionTarget.selectedItems,
        ),
      ],
    ),
  ],
  routes: [
    RouteDefinition(
      routeId: 'inventory-step1',
      screenId: BusinessScreenIds.workflowStep1,
      path: '/workflows/:workflowId/step-1',
      presentation: RoutePresentation.page,
      scope: RouteScope.businessFlow,
    ),
    RouteDefinition(
      routeId: 'inventory-step2',
      screenId: BusinessScreenIds.workflowStep2,
      path: '/workflows/:workflowId/step-2/:step1ItemId',
      parentRouteId: 'inventory-step1',
      presentation: RoutePresentation.page,
      scope: RouteScope.page,
    ),
    RouteDefinition(
      routeId: 'inventory-review',
      screenId: BusinessScreenIds.inventoryReview,
      path: '/workflows/:workflowId/review',
      parentRouteId: 'inventory-step2',
      presentation: RoutePresentation.page,
      scope: RouteScope.page,
    ),
  ],
);
