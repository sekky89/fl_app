import 'dart:async';

import 'package:fl_app/app/composition/shipping/shipping_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/shipping/shipping_repository.dart';
import 'package:fl_app/ui/shipping/screens/inspection/shipping_inspection_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _input = ShippingInspectionInput(partnerId: 7, destinationOfficeId: 70);
const _dc = LogisticsCandidate(
  id: 10,
  voucherId: 1,
  voucherNumber: 'V-1',
  itemVariantId: 3,
  itemLabel: 'Item',
  quantity: 2,
  stockType: 'DC',
  deliveryToOfficeId: 70,
);
const _tc2 = LogisticsCandidate(
  id: 11,
  voucherId: 2,
  voucherNumber: 'V-2',
  itemVariantId: 4,
  itemLabel: 'Other',
  quantity: 3,
  stockType: 'TC2',
  deliveryToOfficeId: 70,
);
const _anotherDc = LogisticsCandidate(
  id: 12,
  voucherId: 3,
  voucherNumber: 'V-3',
  itemVariantId: 5,
  itemLabel: 'Third',
  quantity: 4,
  stockType: 'DC',
  deliveryToOfficeId: 70,
);
const _stock = LogisticsStock(
  id: 1,
  ownerOrgId: 7,
  itemVariantId: 3,
  locationId: 1,
  lotId: 2,
  stockStatusId: 3,
  quantity: 10,
  reservedQuantity: 0,
  availableQuantity: 10,
);

void main() {
  test('route scope loads candidates without preparing a plan', () async {
    final harness = await _harness();
    addTearDown(harness.dispose);
    expect(harness.repository.scopes, [(7, 70)]);
    expect(harness.repository.prepared, isEmpty);
    expect(harness.state.candidates.map((row) => row.id), [10, 11, 12]);
    expect(harness.state.candidate, isNull);
    expect(harness.state.order, isNull);
    await harness.model.choose(_dc);
    expect(harness.repository.prepared.single.$1.id, 10);
    expect(harness.state.order?.id, 110);
  });

  test('TC2 selection requires an upstream order before creating a plan', () async {
    final harness = await _harness();
    addTearDown(harness.dispose);
    await harness.model.choose(_tc2);
    expect(harness.repository.receiptCandidates, [11]);
    expect(harness.repository.prepared, isEmpty);
    await harness.model.prepare();
    expect(harness.state.error, 'invalid_input');
    expect(harness.repository.prepared, isEmpty);
    harness.model.setUpstreamOrderId(30);
    await harness.model.prepare();
    expect(harness.repository.prepared.single.$3, 30);
    expect(harness.state.order?.id, 111);
  });

  test('an existing TC2 plan can be fetched without a new upstream selection', () async {
    final existing = _tc2.copyWith(workOrderId: 88);
    final repository = _Repository()..rows = [existing];
    final harness = await _harness(repository);
    addTearDown(harness.dispose);
    await harness.model.choose(existing);
    expect(repository.receiptCandidates, isEmpty);
    expect(repository.prepared.single.$1.workOrderId, 88);
    expect(harness.state.order?.id, 88);
  });

  test('shipping requires explicit inspection confirmation and edits revoke it', () async {
    final harness = await _harness();
    addTearDown(harness.dispose);
    await harness.model.choose(_dc);
    _fill(harness.model);
    await harness.model.submit();
    expect(harness.state.confirmationRequired, isTrue);
    expect(harness.repository.commands, isEmpty);
    harness.model.confirmShipment(value: true);
    harness.model.setQuantity('2');
    await harness.model.submit();
    expect(harness.repository.commands, isEmpty);
    harness.model.confirmShipment(value: true);
    await harness.model.submit();
    expect(harness.repository.commands.single.quantity, 2);
    expect(harness.state.shipmentConfirmed, isFalse);
    expect(harness.state.quantity, isEmpty);
  });

  test('result-unknown retry uses the confirmed immutable input and same ID', () async {
    final harness = await _harness();
    addTearDown(harness.dispose);
    await harness.model.choose(_dc);
    _fill(harness.model);
    harness.model.confirmShipment(value: true);
    harness.repository.shipError = const LogisticsFailure('unavailable');
    await harness.model.submit();
    expect(harness.state.busy, isFalse);
    expect(harness.state.error, 'unavailable');
    final key = harness.repository.shipKeys.single;
    harness.model.setQuantity('9');
    harness.repository.shipError = null;
    await harness.model.retryPending();
    expect(harness.repository.shipKeys, [key, key]);
    expect(harness.repository.commands.map((command) => command.quantity), [2, 2]);
    expect(harness.state.resultSaved, isTrue);
    expect(harness.state.quantity, '9');
    expect(harness.state.shipmentConfirmed, isFalse);
  });

  test('unexpected update errors release busy and preserve the original request', () async {
    final harness = await _harness();
    addTearDown(harness.dispose);
    await harness.model.choose(_dc);
    _fill(harness.model);
    harness.model.confirmShipment(value: true);
    harness.repository.shipError = StateError('Unexpected failure');
    await harness.model.submit();
    expect(harness.state.busy, isFalse);
    expect(harness.state.error, 'unexpected_failure');
    final key = harness.repository.shipKeys.single;
    harness.repository.shipError = null;
    await harness.model.retryPending();
    expect(harness.repository.shipKeys, [key, key]);
    expect(harness.state.shipmentConfirmed, isFalse);
    expect(harness.state.quantity, isEmpty);
    await harness.model.submit();
    expect(harness.repository.shipKeys, [key, key]);
  });

  test('changing allocation owner rejects the old asynchronous result', () async {
    final harness = await _harness();
    addTearDown(harness.dispose);
    await harness.model.choose(_dc);
    harness.model.setOwnerOrgId(7);
    final completion = Completer<LogisticsAllocations>();
    harness.repository.pendingAllocations = completion.future;
    final request = harness.model.loadAllocations();
    harness.model.setOwnerOrgId(8);
    completion.complete(const LogisticsAllocations(stocks: [_stock], reservations: <LogisticsReservation>[]));
    await request;
    expect(harness.state.ownerOrgId, 8);
    expect(harness.state.stocks, isEmpty);
    expect(harness.state.allocationBusy, isFalse);
  });

  test('candidate change clears dependent inputs and invalidates old allocations', () async {
    final harness = await _harness();
    addTearDown(harness.dispose);
    await harness.model.choose(_tc2);
    _fill(harness.model);
    harness.model.setUpstreamOrderId(30);
    harness.model.confirmShipment(value: true);
    final completion = Completer<LogisticsAllocations>();
    harness.repository.pendingAllocations = completion.future;
    final request = harness.model.loadAllocations();
    await harness.model.choose(_anotherDc);
    completion.complete(const LogisticsAllocations(stocks: [_stock], reservations: <LogisticsReservation>[]));
    await request;
    expect(harness.state.candidate?.id, 12);
    expect(harness.state.upstreamOrderId, isNull);
    expect(harness.state.ownerOrgId, isNull);
    expect(harness.state.lotId, isNull);
    expect(harness.state.stockStatusId, isNull);
    expect(harness.state.sourceLocationId, isNull);
    expect(harness.state.stocks, isEmpty);
    expect(harness.state.reservations, isEmpty);
    expect(harness.state.allocationBusy, isFalse);
    expect(harness.state.shipmentConfirmed, isFalse);
  });
}

void _fill(ShippingInspectionViewModel model) {
  model
    ..setQuantity('2')
    ..setOwnerOrgId(7)
    ..setLotId(2)
    ..setStockStatusId(3)
    ..setSourceLocationId(1);
}

Future<_Harness> _harness([_Repository? repository]) async {
  final harness = _Harness(repository ?? _Repository());
  final loaded = Completer<void>();
  final observation = harness.container.listen(harness.provider, (_, state) {
    if (state.candidates.isNotEmpty && !state.busy && !loaded.isCompleted) loaded.complete();
  }, fireImmediately: true);
  try {
    await loaded.future;
  } finally {
    observation.close();
  }
  return harness;
}

final class _Harness {
  _Harness(this.repository)
    : container = ProviderContainer(overrides: [shippingRepositoryProvider.overrideWith((ref) => repository)]) {
    lease = container.listen(provider, (_, _) {});
  }
  final _Repository repository;
  final ProviderContainer container;
  final ShippingInspectionViewModelProvider provider = shippingInspectionViewModelProvider(_input);
  late final ProviderSubscription<ShippingInspectionViewState> lease;
  ShippingInspectionViewModel get model => container.read(provider.notifier);
  ShippingInspectionViewState get state => container.read(provider);
  void dispose() {
    lease.close();
    container.dispose();
  }
}

final class _Repository implements ShippingRepository {
  List<LogisticsCandidate> rows = [_dc, _tc2, _anotherDc];
  final List<(int, int)> scopes = [];
  final List<(LogisticsCandidate, String, int?)> prepared = [];
  final List<int> receiptCandidates = [];
  final List<LogisticsWorkCommand> commands = [];
  final List<String> shipKeys = [];
  Object? shipError;
  Future<LogisticsAllocations>? pendingAllocations;
  @override
  Future<LogisticsMasters> masters() async => const LogisticsMasters();
  @override
  Future<List<LogisticsCandidate>> shipments(int partnerId, int destinationOfficeId) async {
    scopes.add((partnerId, destinationOfficeId));
    return rows;
  }

  @override
  Future<LogisticsWorkOrder> prepare(
    LogisticsCandidate candidate,
    String operationKey, {
    int? upstreamWorkOrderId,
  }) async {
    prepared.add((candidate, operationKey, upstreamWorkOrderId));
    return LogisticsWorkOrder(
      id: candidate.workOrderId ?? candidate.id + 100,
      quantity: candidate.quantity,
      version: 1,
      steps: const [LogisticsWorkStep(kind: 'shipping', completedQuantity: 0)],
    );
  }

  @override
  Future<List<LogisticsWorkOrder>> receiptOrders(LogisticsCandidate candidate) async {
    receiptCandidates.add(candidate.id);
    return const [
      LogisticsWorkOrder(
        id: 30,
        quantity: 3,
        version: 1,
        steps: [LogisticsWorkStep(kind: 'sorting', completedQuantity: 1)],
      ),
    ];
  }

  @override
  Future<void> ship(LogisticsWorkCommand command, String operationKey) async {
    commands.add(command);
    shipKeys.add(operationKey);
    final error = shipError;
    if (error is Exception) throw error;
    if (error is Error) throw error;
  }

  @override
  Future<LogisticsMaster> createUnnamedLot(String operationKey) async => const LogisticsMaster(id: 2, label: 'Lot');
  @override
  Future<LogisticsAllocations> allocations(int ownerOrgId) async =>
      pendingAllocations == null ? const LogisticsAllocations(stocks: [], reservations: []) : await pendingAllocations!;
}
