import 'package:fl_app/app/composition/picking/picking_providers.dart';
import 'package:fl_app/app/composition/receiving/receiving_providers.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/picking/picking_repository.dart';
import 'package:fl_app/domain/receiving/receiving_repository.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/selection/item_selection_screen.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_screen.dart';
import 'package:fl_app/ui/core/ui/selection/partner_selection_view_model.dart';
import 'package:fl_app/ui/picking/flow/picking_flow_store.dart';
import 'package:fl_app/ui/picking/screens/item/picking_item_screen.dart';
import 'package:fl_app/ui/picking/screens/office/picking_office_view_model.dart';
import 'package:fl_app/ui/picking/screens/partner/picking_partner_screen.dart';
import 'package:fl_app/ui/receiving/flow/receiving_flow_store.dart';
import 'package:fl_app/ui/receiving/screens/item/receiving_item_screen.dart';
import 'package:fl_app/ui/receiving/screens/partner/receiving_partner_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fixture_session_repository.dart';

const _masters = LogisticsMasters(
  organizations: [
    LogisticsMaster(id: 7, label: 'Alpha'),
    LogisticsMaster(id: 8, label: 'Beta'),
  ],
  offices: [
    LogisticsMaster(id: 70, label: 'Alpha office', orgId: 7),
    LogisticsMaster(id: 80, label: 'Beta office', orgId: 8),
  ],
);
const _candidate = LogisticsCandidate(
  id: 10,
  voucherId: 1,
  voucherNumber: 'R-1',
  itemVariantId: 3,
  itemLabel: 'Goods',
  quantity: 2,
);

void main() {
  testWidgets('same partner View and VM bind receiving and picking business decisions', (tester) async {
    final receiving = _ReceivingRepository();
    final picking = _PickingRepository();
    final configuration = fixtureSessionConfiguration.copyWith(
      workflows: [
        ...fixtureSessionConfiguration.workflows,
        const WorkflowDefinition(
          workflowId: 'picking',
          menuOrder: 1,
          menuLabel: LocalizedText(ja: '出庫', en: 'Picking'),
          iconKey: 'logistics',
          rootRouteId: 'pick-partner',
          steps: [
            WorkflowStepDefinition(
              stepId: 'office',
              screenId: 'picking_office',
              routeId: 'pick-office',
              title: LocalizedText(ja: '事業所', en: 'Office'),
            ),
            WorkflowStepDefinition(
              stepId: 'work',
              screenId: 'picking_work',
              routeId: 'pick-work',
              title: LocalizedText(ja: '実績', en: 'Work'),
            ),
          ],
        ),
      ],
    );
    final container = ProviderContainer(
      overrides: [
        receivingRepositoryProvider.overrideWith((ref) => receiving),
        pickingRepositoryProvider.overrideWith((ref) => picking),
        sessionViewProvider.overrideWith(
          (ref) => SessionState.ready(
            appConfig: AppConfig(
              flavor: AppFlavor.dev,
              apiBaseUrl: Uri.parse('https://example.test'),
              auth0Domain: 'example.test',
              auth0ClientId: 'test',
            ),
            configuration: configuration,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final receivingLease = container.listen(receivingFlowStoreProvider, (_, _) {});
    final pickingLease = container.listen(pickingFlowStoreProvider, (_, _) {});
    addTearDown(receivingLease.close);
    addTearDown(pickingLease.close);
    await container.read(receivingFlowStoreProvider.notifier).initialize();
    await container.read(pickingFlowStoreProvider.notifier).initialize();
    Future<void> show(Widget screen) => tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: screen,
        ),
      ),
    );

    await show(const ReceivingPartnerScreen());
    final receivingScreen = tester.widget<PartnerSelectionScreen>(find.byType(PartnerSelectionScreen));
    expect(receivingScreen.kind, PartnerScreenKind.receiving);
    expect(await receivingScreen.actions.choose(7), isTrue);
    expect(receivingScreen.actions.nextRouteId, 'fixture-item');
    expect(container.read(receivingFlowStoreProvider).partnerId, 7);
    expect(container.read(receivingFlowStoreProvider).candidates, [_candidate]);
    expect(receiving.arrivalCalls, 1);
    container.read(partnerSelectionViewModelProvider(PartnerScreenKind.receiving).notifier).search('Alpha');
    receiving.failMasters = true;
    expect(await receivingScreen.actions.reload(), isFalse);
    await tester.pump();
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.errorRetry.value), findsOneWidget);
    receiving.failMasters = false;
    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.errorRetry.value));
    await tester.pumpAndSettle();
    expect(container.read(receivingFlowStoreProvider).error, isNull);
    expect(container.read(partnerSelectionViewModelProvider(PartnerScreenKind.receiving)).search, 'Alpha');

    await show(const PickingPartnerScreen());
    final pickingScreen = tester.widget<PartnerSelectionScreen>(find.byType(PartnerSelectionScreen));
    expect(pickingScreen.kind, PartnerScreenKind.picking);
    expect(await pickingScreen.actions.choose(7), isTrue);
    expect(pickingScreen.actions.nextRouteId, 'pick-office');
    expect(container.read(pickingFlowStoreProvider).partnerId, 7);
    expect(container.read(pickingFlowStoreProvider).officeId, isNull);
    expect(picking.retrievalCalls, 0);
    expect(await container.read(pickingFlowStoreProvider.notifier).chooseOffice(70), isTrue);
    expect(picking.retrievalCalls, 1);
    await show(const ReceivingItemScreen());
    final receivingItems = tester.widget<ItemSelectionScreen>(find.byType(ItemSelectionScreen));
    expect(await receivingItems.actions.choose(_candidate), isTrue);
    expect(receivingItems.actions.nextRouteId, 'fixture-work');
    expect(container.read(receivingFlowStoreProvider).candidate, _candidate);
    await show(const PickingItemScreen());
    final pickingItems = tester.widget<ItemSelectionScreen>(find.byType(ItemSelectionScreen));
    expect(await pickingItems.actions.choose(_candidate), isTrue);
    expect(pickingItems.actions.nextRouteId, 'pick-work');
    expect(container.read(pickingFlowStoreProvider).candidate, _candidate.copyWith(workOrderId: 100));
    expect(picking.prepareCalls, 1);
  });

  test('dedicated office VM derives current flow choices and preserves search on retry', () async {
    final repository = _PickingRepository();
    final container = ProviderContainer(overrides: [pickingRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final flowLease = container.listen(pickingFlowStoreProvider, (_, _) {});
    final screenLease = container.listen(pickingOfficeViewModelProvider, (_, _) {});
    addTearDown(flowLease.close);
    addTearDown(screenLease.close);
    final flow = container.read(pickingFlowStoreProvider.notifier);
    await flow.initialize();
    await flow.choosePartner(7);
    final model = container.read(pickingOfficeViewModelProvider.notifier)..search('alpha');
    expect(model.visibleRows().single.id, 70);
    await model.reload();
    expect(container.read(pickingOfficeViewModelProvider).search, 'alpha');
    await flow.choosePartner(8);
    expect(model.visibleRows(), isEmpty);
    model.search('BETA');
    expect(model.visibleRows().single.id, 80);
  });
}

final class _ReceivingRepository implements ReceivingRepository {
  int arrivalCalls = 0;
  bool failMasters = false;
  @override
  Future<LogisticsMasters> masters() async {
    if (failMasters) throw StateError('Read failed');
    return _masters;
  }

  @override
  Future<List<LogisticsCandidate>> arrivals(int partnerId) async {
    arrivalCalls++;
    return [_candidate];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final class _PickingRepository implements PickingRepository {
  int retrievalCalls = 0;
  int prepareCalls = 0;
  @override
  Future<LogisticsMasters> masters() async => _masters;
  @override
  Future<List<LogisticsCandidate>> retrievals(int partnerId, int officeId) async {
    retrievalCalls++;
    return [_candidate];
  }

  @override
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey) async {
    prepareCalls++;
    return const LogisticsWorkOrder(id: 100, quantity: 2, version: 1);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
