import 'dart:async';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/stock/stock_repository.dart';
import 'package:fl_app/ui/stock/flow/stock_count_store.dart';
import 'package:fl_app/ui/stock/flow/stock_flow_data.dart';
import 'package:fl_app/ui/stock/flow/stock_flow_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('owner replacement rejects an old stock response', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(stockFlowStoreProvider, (_, _) {});
    final flow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    final pending = flow.refreshStock();
    flow.setOwner(2);
    repository.response.complete([_stock]);
    await pending;
    expect(container.read(stockFlowStoreProvider).ownerOrgId, 2);
    expect(container.read(stockFlowStoreProvider).stocks, isEmpty);
    expect(repository.cancellation?.isCancelled, isTrue);
  });
  test('record failure retries identity and approve ends count on the same flow', () async {
    final repository = _Repository()..response.complete([_stock]);
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        stockRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    container.listen(stockFlowStoreProvider, (_, _) {});
    final flow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    await flow.refreshStock();
    flow.selectCount(_count);
    await flow.recordCount(2);
    await flow.refreshStock();
    await flow.recordCount(2);
    expect(repository.recordKeys[0], repository.recordKeys[1]);
    expect(container.read(stockFlowDataProvider).selectedCount?.countedQuantity, 2);
    final observer = container.listen(stockCountStoreProvider, (_, _) {});
    addTearDown(observer.close);
    await flow.approveCount(2);
    expect(container.read(stockFlowDataProvider).selectedCount?.id, 1);
    expect(repository.countCancellation?.isCancelled, isFalse);
    await flow.approveCount(2);
    expect(repository.approveKeys[0], repository.approveKeys[1]);
    expect(container.read(stockCountStoreProvider).count, isNull);
    expect(container.read(stockCountStoreProvider).busy, isFalse);
    expect(container.read(stockFlowDataProvider).selectedCount, isNull);
    expect(repository.countCancellation?.isCancelled, isTrue);
    expect(container.read(stockFlowStoreProvider).ownerOrgId, 1);
  });
  test('owner change cancels starting count and ignores its late completion', () async {
    final repository = _Repository()
      ..response.complete([_stock])
      ..startResponse = Completer<LogisticsCount>();
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(stockFlowStoreProvider, (_, _) {});
    final flow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    await flow.refreshStock();
    flow.selectStock(_stock);
    final pending = flow.startCount();
    final child = container.listen(stockCountStoreProvider, (_, _) {});
    addTearDown(child.close);
    flow.setOwner(2);
    expect(repository.countCancellation?.isCancelled, isTrue);
    flow.selectCount(_count.copyWith(id: 2, stockBalanceId: 2));
    repository.startResponse!.complete(_count);
    expect(await pending, isFalse);
    expect(container.read(stockFlowDataProvider).selectedCount?.id, 2);
    expect(container.read(stockCountStoreProvider).count?.id, 2);
    expect(container.read(stockFlowStoreProvider).busy, isFalse);
  });

  test('stock replacement clears pending busy state and rejects the old start', () async {
    final nextStock = _stock.copyWith(id: 2);
    final repository = _Repository()
      ..response.complete([_stock, nextStock])
      ..startResponse = Completer<LogisticsCount>();
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(stockFlowStoreProvider, (_, _) {});
    final flow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    await flow.refreshStock();
    flow.selectStock(_stock);
    final oldStart = flow.startCount();
    flow.selectStock(nextStock);
    expect(container.read(stockFlowStoreProvider).busy, isFalse);
    expect(await flow.startCount(), isTrue);
    repository.startResponse!.complete(_count);
    expect(await oldStart, isFalse);
    expect(container.read(stockFlowDataProvider).selectedCount?.id, 2);
  });

  test('successive starts hand off the previous count and cancel its lifetime', () async {
    final repository = _Repository()
      ..response.complete([_stock])
      ..countRows = [];
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(stockFlowStoreProvider, (_, _) {});
    final flow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    await flow.refreshStock();
    flow.selectStock(_stock);
    expect(await flow.startCount(), isTrue);
    final firstCancellation = repository.countCancellation;
    expect(await flow.startCount(), isTrue);
    expect(container.read(stockFlowDataProvider).selectedCount?.id, 2);
    expect(container.read(stockFlowDataProvider).counts.map((row) => row.id), containsAll([1, 2]));
    expect(firstCancellation?.isCancelled, isTrue);
  });

  test('retrying a failed initial start keeps the same operation identity', () async {
    final repository = _Repository()
      ..response.complete([_stock])
      ..failStart = true;
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(stockFlowStoreProvider, (_, _) {});
    final flow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    await flow.refreshStock();
    flow.selectStock(_stock);
    expect(await flow.startCount(), isFalse);
    final firstCancellation = repository.countCancellation;
    repository.failStart = false;
    expect(await flow.startCount(), isTrue);
    expect(repository.startKeys[0], repository.startKeys[1]);
    expect(repository.countCancellation, same(firstCancellation));
    expect(firstCancellation?.isCancelled, isFalse);
  });

  test('refresh reconciles count versions and ends a removed count', () async {
    final repository = _Repository()..response.complete([_stock]);
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(stockFlowStoreProvider, (_, _) {});
    final flow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    await flow.refreshStock();
    flow.selectCount(_count);
    repository.countRows = [_count.copyWith(version: 3, countedQuantity: 8)];
    await flow.refreshStock();
    expect(container.read(stockFlowDataProvider).selectedCount?.version, 3);
    expect(container.read(stockFlowDataProvider).selectedCount?.countedQuantity, 8);
    repository.countRows = [];
    await flow.refreshStock();
    expect(container.read(stockFlowDataProvider).selectedCount, isNull);
    expect(container.read(stockFlowStoreProvider).countActive, isFalse);
  });

  test('ending A hands its saved snapshot back before selecting A again', () async {
    final repository = _Repository()..response.complete([_stock]);
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(stockFlowStoreProvider, (_, _) {});
    final flow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    await flow.refreshStock();
    flow.selectCount(_count);
    await flow.recordCount(2);
    await flow.recordCount(2);
    flow.selectCount(_count.copyWith(id: 2));
    final saved = container.read(stockFlowDataProvider).counts.singleWhere((row) => row.id == 1);
    expect(saved.countedQuantity, 2);
    expect(saved.version, 2);
    flow.selectCount(saved);
    expect(container.read(stockFlowDataProvider).selectedCount?.version, 2);
  });

  test('reentry resets a diagnostic-held child before starting new work', () async {
    final repository = _Repository()
      ..response.complete([_stock])
      ..startResponse = Completer<LogisticsCount>();
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final parent = container.listen(stockFlowStoreProvider, (_, _) {});
    final flow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    await flow.refreshStock();
    flow.selectStock(_stock);
    final oldStart = flow.startCount();
    final diagnostic = container.listen(stockCountStoreProvider, (_, _) {});
    addTearDown(diagnostic.close);
    parent.close();
    await container.pump();
    expect(repository.countCancellation?.isCancelled, isTrue);
    container.listen(stockFlowStoreProvider, (_, _) {});
    expect(container.read(stockFlowDataProvider).selectedCount, isNull);
    final nextFlow = container.read(stockFlowStoreProvider.notifier)..setOwner(1);
    await nextFlow.refreshStock();
    nextFlow.selectStock(_stock);
    expect(await nextFlow.startCount(), isTrue);
    expect(container.read(stockFlowDataProvider).selectedCount?.id, 2);
    repository.startResponse!.complete(_count);
    expect(await oldStart, isFalse);
    expect(container.read(stockFlowDataProvider).selectedCount?.id, 2);
  });
}

const _stock = LogisticsStock(
  id: 1,
  ownerOrgId: 1,
  itemVariantId: 1,
  locationId: 1,
  lotId: 1,
  stockStatusId: 1,
  quantity: 1,
  reservedQuantity: 0,
  availableQuantity: 1,
);
const _count = LogisticsCount(id: 1, stockBalanceId: 1, baselineQuantity: 1, version: 1);

class _Repository implements StockRepository {
  final response = Completer<List<LogisticsStock>>();
  OperationCancellation? cancellation;
  OperationCancellation? countCancellation;
  final recordKeys = <String>[];
  final approveKeys = <String>[];
  List<LogisticsCount> countRows = [_count];
  int starts = 0;
  bool failStart = false;
  final startKeys = <String>[];
  Completer<LogisticsCount>? startResponse;
  @override
  Future<List<LogisticsStock>> stocks(int ownerOrgId, {OperationCancellation? cancellation}) {
    this.cancellation = cancellation;
    return response.future;
  }

  @override
  Future<List<LogisticsReservation>> reservations({OperationCancellation? cancellation}) async => [];
  @override
  Future<List<LogisticsCount>> counts({OperationCancellation? cancellation}) async => countRows;
  @override
  Future<LogisticsCount> recordCount(
    LogisticsCount count,
    num quantity,
    String operationKey, {
    OperationCancellation? cancellation,
  }) async {
    recordKeys.add(operationKey);
    countCancellation = cancellation;
    if (recordKeys.length == 1) throw const LogisticsFailure('network');
    final result = count.copyWith(countedQuantity: quantity, version: 2);
    countRows = [result];
    return result;
  }

  @override
  Future<void> approveCount(LogisticsCount count, String key, {OperationCancellation? cancellation}) async {
    countCancellation = cancellation;
    approveKeys.add(key);
    if (approveKeys.length == 1) throw const LogisticsFailure('network');
  }

  @override
  Future<LogisticsCount> startCount(int stockId, String key, {OperationCancellation? cancellation}) {
    countCancellation = cancellation;
    starts++;
    startKeys.add(key);
    if (failStart) return Future.error(const LogisticsFailure('network'));
    return starts == 1 && startResponse != null ? startResponse!.future : Future.value(_count.copyWith(id: starts));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
