import 'dart:async';

import 'package:fl_app/app/composition/picking/picking_providers.dart';
import 'package:fl_app/app/composition/receiving/receiving_providers.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/picking/picking_repository.dart';
import 'package:fl_app/domain/receiving/receiving_repository.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/picking/screens/selection/picking_selection_view_model.dart';
import 'package:fl_app/ui/receiving/screens/selection/receiving_selection_view_model.dart';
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
  test('item entry uses route scope and selection emits scalar identifiers without preparing', () async {
    final repository = _ReceivingRepository();
    final container = ProviderContainer(
      overrides: [
        receivingRepositoryProvider.overrideWith((ref) => repository),
        sessionViewProvider.overrideWith(
          (ref) => SessionState.ready(
            appConfig: AppConfig(
              flavor: AppFlavor.dev,
              apiBaseUrl: Uri.parse('https://example.test'),
              auth0Domain: 'example.test',
              auth0ClientId: 'test',
            ),
            configuration: fixtureSessionConfiguration,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final provider = receivingSelectionViewModelProvider(const ReceivingSelectionInput.item(partnerId: 7));
    final loaded = Completer<void>();
    final lease = container.listen(provider, (_, state) {
      if (state.candidates.isNotEmpty && !loaded.isCompleted) loaded.complete();
    });
    addTearDown(lease.close);
    await loaded.future;
    final model = container.read(provider.notifier)..search('goods');
    expect(model.visibleCandidates(), [_candidate]);
    model.choose(10);
    final intent = container.read(provider).navigationIntent! as OpenRouteNavigationIntent;
    expect(intent.routeId, 'fixture-work');
    expect({for (final p in intent.queryParameters) p.name: p.value}, {'partnerId': '7', 'candidateId': '10'});
    model.consumeNavigation(intent.id);
    expect(container.read(provider).navigationIntent, isNull);
    await model.reload();
    expect(container.read(provider).search, 'goods');
    expect(repository.arrivalCalls, 2);
  });

  test('office entry loads and filters independently of its preceding partner screen', () async {
    final repository = _PickingRepository();
    final container = ProviderContainer(overrides: [pickingRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = pickingSelectionViewModelProvider(const PickingSelectionInput.office(partnerId: 8));
    final loaded = Completer<void>();
    final lease = container.listen(provider, (_, state) {
      if (state.masters != null && !loaded.isCompleted) loaded.complete();
    });
    addTearDown(lease.close);
    await loaded.future;
    final model = container.read(provider.notifier);
    expect(model.visibleMasters().single.id, 80);
    model.search('BETA');
    await model.reload();
    expect(container.read(provider).search, 'BETA');
    expect(model.visibleMasters().single.label, 'Beta office');
    expect(repository.prepareCalls, 0);
    expect(repository.retrievalCalls, 0);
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
  Never noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Unexpected dependency call: ${invocation.memberName}');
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
  Never noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Unexpected dependency call: ${invocation.memberName}');
}
