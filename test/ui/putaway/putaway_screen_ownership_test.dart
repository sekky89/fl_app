import 'dart:async';
import 'package:fl_app/app/composition/putaway/putaway_providers.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/putaway/putaway_repository.dart';
import 'package:fl_app/ui/putaway/screens/work/putaway_work_view_model.dart';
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
const _input = PutawayWorkInput(candidateId: 10, sourceLocationId: 1, destinationLocationId: 2);

void main() {
  test('disposal during master loading never starts the next repository request', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [putawayRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = putawayWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    await _loaded(container);
    final readCount = repository.listReads;
    final masters = Completer<LogisticsMasters>();
    repository.nextMasters = masters.future;
    final request = container.read(provider.notifier).reload();
    lease.close();
    await container.pump();
    masters.complete(const LogisticsMasters());
    await request;
    expect(repository.listReads, readCount);
    expect(container.read(provider.exists), isFalse);
  });

  test('route input alone loads the work screen without preparing and preserves its draft', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [putawayRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = putawayWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    addTearDown(lease.close);
    await _loaded(container);
    expect(repository.prepareKeys, isEmpty);
    expect(container.read(provider).candidate?.id, 10);
    final model = container.read(provider.notifier)..setQuantity('9');
    repository.rows = [_candidate.copyWith(quantity: 5)];
    await model.reload();
    expect(container.read(provider).candidate?.quantity, 5);
    expect(container.read(provider).quantity, '9');
    expect(repository.prepareKeys, isEmpty);
  });

  test('screen retry resends the captured update after draft changes', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [putawayRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = putawayWorkViewModelProvider(_input);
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
      ..setStockStatusId(4);
    repository.failUpdate = true;
    await model.submit();
    expect(container.read(provider).error, 'unavailable');
    expect(container.read(provider).quantity, '2');
    final originalKey = repository.updateKeys.single;
    repository.failUpdate = false;
    model.setQuantity('4');
    await model.submit();
    expect(container.read(provider).error, 'request.in_progress');
    expect(repository.updateKeys, [originalKey]);
    await model.reload();
    expect(repository.updateKeys, [originalKey, originalKey]);
    expect(repository.commands.last, repository.commands.first);
    expect(container.read(provider).error, isNull);
    expect(repository.commands.map((command) => command.quantity), [2, 2]);
    expect(container.read(provider).resultSaved, isTrue);
    expect(container.read(provider).quantity, '4');
    expect(repository.prepareKeys, hasLength(2));
    expect(container.read(provider).busy, isFalse);
  });

  test('invalid response retains the update identity and successful retry completes its effects', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [putawayRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = putawayWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    addTearDown(lease.close);
    await _loaded(container);
    final model = container.read(provider.notifier);
    await model.prepare();
    model
      ..setQuantity('2')
      ..setOwnerOrgId(7)
      ..setLotId(3)
      ..setStockStatusId(4);
    repository.updateError = const LogisticsFailure('invalid_response');
    await model.submit();
    final key = repository.updateKeys.single;
    repository.updateError = null;
    await model.retryPending();
    expect(repository.updateKeys, [key, key]);
    expect(container.read(provider).quantity, isEmpty);
    expect(container.read(provider).resultSaved, isTrue);
    expect(repository.prepareKeys, hasLength(2));
    await model.submit();
    expect(repository.updateKeys, [key, key]);
  });

  test('later reload wins when a previous request completes last', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [putawayRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = putawayWorkViewModelProvider(_input);
    final lease = container.listen(provider, (_, _) {});
    addTearDown(lease.close);
    await _loaded(container);
    final first = Completer<List<LogisticsCandidate>>();
    final second = Completer<List<LogisticsCandidate>>();
    repository.pending.addAll([first.future, second.future]);
    final model = container.read(provider.notifier);
    repository.listRequested = Completer<void>();
    final oldRequest = model.reload();
    await repository.listRequested!.future;
    final currentRequest = model.reload();
    second.complete([_candidate.copyWith(quantity: 7)]);
    await currentRequest;
    first.complete([_candidate.copyWith(quantity: 99)]);
    await oldRequest;
    expect(container.read(provider).candidate?.quantity, 7);
  });

  test('screen disposal ignores the completion of an outstanding read', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [putawayRepositoryProvider.overrideWith((ref) => repository)]);
    addTearDown(container.dispose);
    final provider = putawayWorkViewModelProvider(_input);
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
  final provider = putawayWorkViewModelProvider(_input);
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

final class _Repository implements PutawayRepository {
  List<LogisticsCandidate> rows = [_candidate];
  final List<Future<List<LogisticsCandidate>>> pending = [];
  final List<String> prepareKeys = [];
  final List<String> updateKeys = [];
  final List<LogisticsWorkCommand> commands = [];
  bool failUpdate = false;
  Object? updateError;
  int listReads = 0;
  Future<LogisticsMasters>? nextMasters;
  Completer<void>? listRequested;
  @override
  Future<LogisticsMasters> masters() async => nextMasters == null
      ? const LogisticsMasters(
          locations: [
            LogisticsMaster(id: 1, label: 'Source'),
            LogisticsMaster(id: 2, label: 'Destination'),
          ],
        )
      : await nextMasters!;
  @override
  Future<List<LogisticsCandidate>> placements() async {
    listReads++;
    if (listRequested != null && !listRequested!.isCompleted) listRequested!.complete();
    return pending.isEmpty ? rows : await pending.removeAt(0);
  }

  @override
  Future<LogisticsWorkOrder> prepare(LogisticsCandidate candidate, String operationKey) async {
    prepareKeys.add(operationKey);
    return const LogisticsWorkOrder(
      id: 20,
      quantity: 2,
      version: 1,
      steps: [LogisticsWorkStep(kind: 'putaway', completedQuantity: 0)],
    );
  }

  @override
  Future<LogisticsMaster> createUnnamedLot(String operationKey) async => const LogisticsMaster(id: 3, label: 'Lot');
  @override
  Future<void> putAway(LogisticsWorkCommand command, String operationKey) async {
    updateKeys.add(operationKey);
    commands.add(command);
    if (failUpdate) throw const LogisticsFailure('unavailable');
    final error = updateError;
    if (error is Exception) throw error;
    if (error is Error) throw error;
  }
}
