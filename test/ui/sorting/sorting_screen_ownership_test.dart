import 'dart:async';

import 'package:fl_app/app/composition/sorting/sorting_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/sorting/sorting_repository.dart';
import 'package:fl_app/ui/sorting/screens/selection/sorting_selection_view_model.dart';
import 'package:fl_app/ui/sorting/screens/work/sorting_work_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _candidate = LogisticsCandidate(
  id: 10,
  voucherId: 1,
  voucherNumber: 'V-1',
  itemVariantId: 3,
  itemLabel: 'Item',
  quantity: 2,
);
const _input = SortingWorkInput(partnerId: 7, candidateId: 10, destinationOfficeId: 70, containerSorting: false);

void main() {
  test('selection scopes are explicit and search drafts remain independent', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [sortingRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final first = sortingSelectionViewModelProvider(const SortingSelectionInput.item(partnerId: 7));
    final second = sortingSelectionViewModelProvider(const SortingSelectionInput.item(partnerId: 8));
    final leases = [container.listen(first, (_, _) {}), container.listen(second, (_, _) {})];
    addTearDown(() {
      for (final lease in leases) {
        lease.close();
      }
    });
    final loaded = Completer<void>();
    final observation = container.listen(second, (_, state) {
      if (state.candidates.isNotEmpty && !state.busy && !loaded.isCompleted) loaded.complete();
    });
    await loaded.future;
    observation.close();
    container.read(first.notifier).search('only-first');
    expect(container.read(first).search, 'only-first');
    expect(container.read(second).search, isEmpty);
    expect(repository.scopes, [
      [7],
      [8],
    ]);
  });

  test('route input alone loads the work screen without preparing and preserves its draft', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [sortingRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = sortingWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    addTearDown(lease.close);
    await _loaded(container);
    expect(repository.prepareKeys, isEmpty);
    expect(repository.scopes.single, [7]);
    expect(container.read(provider).candidate?.id, 10);
    final model = container.read(provider.notifier)..setQuantity('9');
    repository.rows = [_candidate.copyWith(quantity: 5)];
    await model.reload();
    expect(container.read(provider).candidate?.quantity, 5);
    expect(container.read(provider).quantity, '9');
    expect(repository.prepareKeys, isEmpty);
  });

  test('explicit prepare and failed update retry retain one request identity', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [sortingRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = sortingWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    addTearDown(lease.close);
    await _loaded(container);
    final model = container.read(provider.notifier);
    await model.prepare();
    expect(container.read(provider).order?.id, 20);
    model
      ..setQuantity('2')
      ..setOwnerOrgId(7)
      ..setLotId(3)
      ..setStockStatusId(4)
      ..setSourceLocationId(1)
      ..setDestinationLocationId(2);
    repository.failUpdate = true;
    await model.submit();
    expect(container.read(provider).error, 'unavailable');
    expect(container.read(provider).quantity, '2');
    final originalKey = repository.updateKeys.single;
    repository.failUpdate = false;
    model.setQuantity('4');
    await model.retryPending();
    expect(repository.updateKeys, [originalKey, originalKey]);
    expect(repository.commands.map((command) => command.quantity), [2, 2]);
    expect(container.read(provider).resultSaved, isTrue);
    expect(container.read(provider).busy, isFalse);
  });

  test('unknown response keeps the snapshot and applies retry success once', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [sortingRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = sortingWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    addTearDown(lease.close);
    await _loaded(container);
    final model = container.read(provider.notifier);
    await model.prepare();
    model
      ..setQuantity('2')
      ..setOwnerOrgId(7)
      ..setLotId(3)
      ..setStockStatusId(4)
      ..setSourceLocationId(1)
      ..setDestinationLocationId(2);
    repository.failure = const LogisticsFailure('invalid_response');
    await model.submit();
    final key = repository.updateKeys.single;
    repository.failure = null;
    await model.retryPending();
    expect(repository.updateKeys, [key, key]);
    expect(repository.prepareKeys, hasLength(2));
    expect(container.read(provider).quantity, isEmpty);
    expect(container.read(provider).resultSaved, isTrue);
    await model.submit();
    expect(repository.updateKeys, hasLength(2));
  });

  test('a proven rejection permits a corrected update with a new identity', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [sortingRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = sortingWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    addTearDown(lease.close);
    await _loaded(container);
    final model = container.read(provider.notifier);
    await model.prepare();
    model
      ..setQuantity('2')
      ..setOwnerOrgId(7)
      ..setLotId(3)
      ..setStockStatusId(4)
      ..setSourceLocationId(1)
      ..setDestinationLocationId(2);
    repository.failure = const LogisticsFailure('invalid_input', outcome: LogisticsFailureOutcome.notApplied);
    await model.submit();
    final key = repository.updateKeys.single;
    repository.failure = null;
    model.setQuantity('4');
    await model.submit();
    expect(repository.updateKeys.last, isNot(key));
    expect(repository.commands.map((command) => command.quantity), [2, 4]);
  });

  test('later reload wins when a previous request completes last', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [sortingRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = sortingWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    addTearDown(lease.close);
    await _loaded(container);
    final first = Completer<List<LogisticsCandidate>>();
    final second = Completer<List<LogisticsCandidate>>();
    repository.pending.addAll([first.future, second.future]);
    final model = container.read(provider.notifier);
    repository.requested = Completer<void>();
    final oldRequest = model.reload();
    await repository.requested!.future;
    repository.requested = null;
    final currentRequest = model.reload();
    second.complete([_candidate.copyWith(quantity: 7)]);
    await currentRequest;
    first.complete([_candidate.copyWith(quantity: 99)]);
    await oldRequest;
    expect(container.read(provider).candidate?.quantity, 7);
  });

  test('screen disposal ignores the completion of an outstanding read', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [sortingRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = sortingWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    await _loaded(container);
    final completion = Completer<List<LogisticsCandidate>>();
    repository.pending.add(completion.future);
    final request = container.read(provider.notifier).reload();
    lease.close();
    await container.pump();
    completion.complete([_candidate]);
    await request;
    expect(container.read(provider.exists), isFalse);
  });
}

Future<void> _loaded(ProviderContainer container) async {
  final provider = sortingWorkViewModelProvider(_input);
  final completed = Completer<void>();
  final listener = container.listen(provider, (_, state) {
    if (state.candidate != null && !state.busy && !completed.isCompleted) completed.complete();
  }, fireImmediately: true);
  try {
    await completed.future;
  } finally {
    listener.close();
  }
}

final class _Repository implements SortingRepository {
  List<LogisticsCandidate> rows = [_candidate];
  final List<Future<List<LogisticsCandidate>>> pending = [];
  final List<List<int>> scopes = [];
  Completer<void>? requested;
  final List<String> prepareKeys = [];
  final List<String> updateKeys = [];
  final List<LogisticsWorkCommand> commands = [];
  bool failUpdate = false;
  LogisticsFailure? failure;
  @override
  Future<LogisticsMasters> masters() async => const LogisticsMasters(
    locations: [
      LogisticsMaster(id: 1, label: 'Source'),
      LogisticsMaster(id: 2, label: 'Destination'),
    ],
  );
  @override
  Future<List<LogisticsCandidate>> sortingTargets(int partnerId) async {
    scopes.add([partnerId]);
    requested?.complete();
    return pending.isEmpty ? rows : await pending.removeAt(0);
  }

  @override
  Future<LogisticsWorkOrder> prepare(
    LogisticsCandidate candidate,
    String operationKey, {
    bool containerSorting = false,
  }) async {
    prepareKeys.add(operationKey);
    return const LogisticsWorkOrder(
      id: 20,
      quantity: 2,
      version: 1,
      steps: [LogisticsWorkStep(kind: 'sorting', completedQuantity: 0)],
    );
  }

  @override
  Future<LogisticsMaster> createUnnamedLot(String operationKey) async => const LogisticsMaster(id: 3, label: 'Lot');
  @override
  Future<void> sort(LogisticsWorkCommand command, String operationKey) async {
    updateKeys.add(operationKey);
    commands.add(command);
    final rejected = failure;
    if (rejected != null) throw rejected;
    if (failUpdate) throw const LogisticsFailure('unavailable');
  }
}
