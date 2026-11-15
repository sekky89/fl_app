import 'dart:async';

import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/composition/stock/stock_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/stock/stock_repository.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/l10n/app_localizations_delegates.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/stock/screens/counts/stock_counts_view_model.dart';
import 'package:fl_app/ui/stock/screens/edit/stock_edit_screen.dart';
import 'package:fl_app/ui/stock/screens/edit/stock_edit_view_model.dart';
import 'package:fl_app/ui/stock/screens/overview/stock_overview_view_model.dart';
import 'package:fl_app/ui/stock/screens/reservations/stock_reservations_view_model.dart';
import 'package:fl_app/ui/stock/stores/count/stock_count_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('owner replacement ignores an old response without another screen owner', () async {
    final repository = _Repository();
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    container.listen(stockOverviewViewModelProvider, (_, _) {});
    await container.pump();
    final vm = container.read(stockOverviewViewModelProvider.notifier)..setOwner(1);
    await repository.firstRequested.future;
    vm.setOwner(2);
    await container.pump();
    repository.first.complete([_stock]);
    await container.pump();
    expect(container.read(stockOverviewViewModelProvider).ownerOrgId, 2);
    expect(container.read(stockOverviewViewModelProvider).stocks.single.id, 2);
    expect(repository.firstCancellation?.isCancelled, isTrue);
  });

  test('edit loads from route IDs and validates quantities before a request', () async {
    final repository = _Repository()..first.complete([_stock]);
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final provider = stockEditViewModelProvider(1, 1);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier);
    await vm.refreshStock();
    await vm.reservationCandidates();
    vm.selectReservationTarget(_candidate);
    for (final input in ['', '-1', '0', '1.5', 'NaN', '3']) {
      vm.setQuantity(input);
      await vm.reserve();
      expect(repository.reservationsSent, isEmpty, reason: input);
    }
    vm.setQuantity('2');
    await vm.reserve();
    expect(repository.reservationsSent, [(1, 7, 2)]);
  });

  for (final quantity in ['-1', '1.5', 'NaN', '0', '2']) {
    test('count Interface isolates input $quantity from Repository implementation', () async {
      final fake = _CountAccess();
      final repository = _Repository()..first.complete([_stock]);
      final container = ProviderContainer(
        overrides: [
          stockRepositoryProvider.overrideWithValue(repository),
          stockCountAccessProvider(1).overrideWith((ref) => fake),
        ],
      );
      addTearDown(container.dispose);
      final provider = stockCountsViewModelProvider(1);
      container.listen(provider, (_, _) {});
      await container.pump();
      final vm = container.read(provider.notifier)..setQuantity(quantity);
      await vm.recordCount();
      final valid = quantity == '0' || quantity == '2';
      expect(fake.recorded, valid ? [int.parse(quantity)] : <num>[]);
      expect(container.read(provider).error, valid ? isNull : 'invalid_input');
    });
  }

  test('count route rejects a stock outside its declared owner scope', () async {
    final repository = _Repository()..first.complete([_stock]);
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final provider = stockCountsViewModelProvider(1, stockId: 2);
    container.listen(provider, (_, _) {});
    await container.pump();
    await container.read(provider.notifier).refreshStock();
    expect(container.read(provider).error, 'invalid_input');
    expect(repository.startRequested.isCompleted, isFalse);
  });

  test('screen disposal cancels a starting count and rejects its late completion', () async {
    final repository = _Repository()..first.complete([_stock]);
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final provider = stockCountsViewModelProvider(1, stockId: 1);
    final subscription = container.listen(provider, (_, _) {});
    await repository.startRequested.future;
    expect(repository.countCancellation?.isCancelled, isFalse);
    subscription.close();
    await container.pump();
    expect(repository.countCancellation?.isCancelled, isTrue);
    repository.started.complete(_count);
    await container.pump();
    expect(container.read(provider.exists), isFalse);
  });

  test('changing count route target cannot cancel the replacement owner', () async {
    final repository = _Repository()..first.complete([_stock]);
    final container = ProviderContainer(overrides: [stockRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final first = container.listen(stockCountsViewModelProvider(1, stockId: 1), (_, _) {});
    await repository.startRequested.future;
    final replacement = stockCountsViewModelProvider(2, stockId: 2);
    container.listen(replacement, (_, _) {});
    await repository.secondRequested.future;
    first.close();
    await container.pump();
    expect(repository.countCancellations[1]?.isCancelled, isTrue);
    expect(repository.countCancellations[2]?.isCancelled, isFalse);
    repository.secondStarted.complete(_count.copyWith(id: 2, stockBalanceId: 2));
    await container.pump();
    repository.started.complete(_count);
    await container.pump();
    expect(container.read(replacement).selectedCount?.id, 2);
  });

  test('unknown count update blocks changed content and retries the original request', () async {
    final repository = _Repository()..failRecord = true;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        stockRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    container.listen(stockCountAccessProvider(1), (_, _) {});
    final access = container.read(stockCountAccessProvider(1))..resume(_count);
    await expectLater(access.record(2), throwsA(isA<LogisticsFailure>()));
    await expectLater(
      access.record(3),
      throwsA(isA<LogisticsFailure>().having((failure) => failure.code, 'code', 'request.in_progress')),
    );
    expect(repository.recordKeys, ['0']);
    repository.failRecord = false;
    await access.record(2);
    expect(repository.recordKeys, ['0', '0']);
  });

  test('definitely rejected count update permits a new logical request', () async {
    final repository = _Repository()
      ..failRecord = true
      ..recordOutcome = LogisticsFailureOutcome.notApplied;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        stockRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    container.listen(stockCountAccessProvider(1), (_, _) {});
    final access = container.read(stockCountAccessProvider(1))..resume(_count);
    await expectLater(access.record(2), throwsA(isA<LogisticsFailure>()));
    repository.failRecord = false;
    await access.record(3);
    expect(repository.recordKeys, ['0', '1']);
  });

  test('count retry keeps operation identity and logical end rejects late work', () async {
    final repository = _Repository()..first.complete([_stock]);
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        stockRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    container.listen(stockCountAccessProvider(1), (_, _) {});
    final count = container.read(stockCountAccessProvider(1))..resume(_count);
    repository.failRecord = true;
    await expectLater(count.record(2), throwsA(isA<LogisticsFailure>()));
    repository.failRecord = false;
    await count.record(2);
    expect(repository.recordKeys, ['0', '0']);
    count.end();
    expect(container.read(stockCountAccessProvider(1)).snapshot.count, isNull);
  });
  test('edit explicitly retries the original reservation after editing and rereading', () async {
    final repository = _Repository()
      ..first.complete([_stock])
      ..failReserve = true;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        stockRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    final provider = stockEditViewModelProvider(1, 1);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier);
    await vm.refreshStock();
    await vm.reservationCandidates();
    vm
      ..selectReservationTarget(_candidate)
      ..setQuantity('2');
    await vm.reserve();
    vm.setQuantity('9');
    await vm.refreshStock();
    expect(container.read(provider).hasPendingUpdate, isTrue);
    repository.failReserve = false;
    await vm.retryPending();
    expect(repository.reservationsSent, [(1, 7, 2), (1, 7, 2)]);
    expect(repository.reserveKeys, ['0', '0']);
    expect(container.read(provider).quantity, '9');
    expect(container.read(provider).notice, 'saved');
    expect(container.read(provider).hasPendingUpdate, isFalse);
  });

  test('reservation retry keeps original version after authoritative rows change', () async {
    final repository = _Repository()
      ..first.complete([_stock])
      ..failChange = true;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        stockRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    final provider = stockReservationsViewModelProvider(1);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier);
    await vm.refreshStock();
    vm
      ..selectReservation(_reservation)
      ..setQuantity('2');
    await vm.changeReservation();
    repository.reservationRows = [_reservation.copyWith(version: 2, quantity: 2)];
    vm.setQuantity('9');
    await vm.refreshStock();
    repository.failChange = false;
    await vm.retryPending();
    expect(repository.changes, [(1, 2, '0'), (1, 2, '0')]);
    expect(container.read(provider).quantity, '9');
    expect(container.read(provider).hasPendingUpdate, isFalse);
  });

  test('count screen retries captured quantity after editing and rereading', () async {
    final repository = _Repository()
      ..first.complete([_stock])
      ..failRecord = true;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        stockRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    final provider = stockCountsViewModelProvider(1, countId: 1);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier)..setQuantity('2');
    await vm.recordCount();
    vm.setQuantity('9');
    await vm.refreshStock();
    repository.failRecord = false;
    await vm.retryPending();
    expect(repository.recordKeys, ['0', '0']);
    expect(repository.recordedQuantities, [2, 2]);
    expect(container.read(provider).quantity, '9');
    expect(container.read(provider).hasPendingUpdate, isFalse);
  });

  test('count approval retry also ends the original count operation', () async {
    final repository = _Repository()
      ..first.complete([_stock])
      ..failApprove = true;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        stockRepositoryProvider.overrideWithValue(repository),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    final provider = stockCountsViewModelProvider(1);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier)..selectCount(_count.copyWith(countedQuantity: 2));
    await vm.approveCount();
    vm.setQuantity('9');
    repository.failApprove = false;
    await vm.retryPending();
    expect(repository.approveKeys, ['0', '0']);
    expect(container.read(provider).selectedCount, isNull);
    expect(container.read(provider).quantity, '9');
    expect(container.read(provider).hasPendingUpdate, isFalse);
  });
  testWidgets('stock edit exposes the retained retry after a read clears the error', (tester) async {
    final repository = _Repository()
      ..first.complete([_stock])
      ..failReserve = true;
    var key = 0;
    final container = ProviderContainer(
      overrides: [
        stockRepositoryProvider.overrideWithValue(repository),
        sessionViewProvider.overrideWith((ref) => const SessionState.bootstrap()),
        logisticsOperationIdFactoryProvider.overrideWithValue(() => '${key++}'),
      ],
    );
    addTearDown(container.dispose);
    final provider = stockEditViewModelProvider(1, 1);
    container.listen(provider, (_, _) {});
    await container.pump();
    final vm = container.read(provider.notifier);
    await vm.refreshStock();
    await vm.reservationCandidates();
    vm
      ..selectReservationTarget(_candidate)
      ..setQuantity('2');
    await vm.reserve();
    vm.setQuantity('9');
    await vm.refreshStock();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: StockEditScreen(ownerOrgId: 1, stockId: 1),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final retry = find.bySemanticsIdentifier(FeedbackSemanticIds.errorRetry.value);
    expect(retry, findsOneWidget);
    repository.failReserve = false;
    await tester.tap(retry);
    await tester.pumpAndSettle();
    expect(repository.reserveKeys, ['0', '0']);
    expect(container.read(provider).quantity, '9');
    expect(retry, findsNothing);
  });
}

const _stock = LogisticsStock(
  id: 1,
  ownerOrgId: 1,
  itemVariantId: 1,
  locationId: 1,
  lotId: 1,
  stockStatusId: 1,
  quantity: 2,
  reservedQuantity: 0,
  availableQuantity: 2,
);
const _reservation = LogisticsReservation(
  id: 1,
  stockBalanceId: 1,
  voucherDetailId: 7,
  quantity: 1,
  consumedQuantity: 0,
  released: false,
  version: 1,
  allocations: [LogisticsReservationAllocation(stockBalanceId: 1, quantity: 1)],
);
const _count = LogisticsCount(id: 1, stockBalanceId: 1, baselineQuantity: 2, version: 1);
const _candidate = LogisticsCandidate(
  id: 7,
  voucherId: 1,
  voucherNumber: 'V',
  itemVariantId: 1,
  itemLabel: 'Item',
  quantity: 2,
);

class _Repository implements StockRepository {
  final first = Completer<List<LogisticsStock>>();
  final firstRequested = Completer<void>();
  final startRequested = Completer<void>();
  final started = Completer<LogisticsCount>();
  final secondRequested = Completer<void>();
  final secondStarted = Completer<LogisticsCount>();
  final countCancellations = <int, OperationCancellation?>{};
  OperationCancellation? firstCancellation;
  OperationCancellation? countCancellation;
  final reservationsSent = <(int, int, num)>[];
  final recordKeys = <String>[];
  final recordedQuantities = <num>[];
  final reserveKeys = <String>[];
  final changes = <(int, num, String)>[];
  final approveKeys = <String>[];
  bool failReserve = false;
  bool failChange = false;
  bool failApprove = false;
  List<LogisticsReservation> reservationRows = [_reservation];
  bool failRecord = false;
  LogisticsFailureOutcome recordOutcome = LogisticsFailureOutcome.unknown;
  @override
  Future<LogisticsMasters> masters() async => const LogisticsMasters();
  @override
  Future<List<LogisticsStock>> stocks(int ownerOrgId, {OperationCancellation? cancellation}) async {
    if (ownerOrgId == 1) {
      firstCancellation = cancellation;
      if (!firstRequested.isCompleted) firstRequested.complete();
      return await first.future;
    }
    return [_stock.copyWith(id: 2, ownerOrgId: 2)];
  }

  @override
  Future<List<LogisticsCount>> counts({OperationCancellation? cancellation}) async => [_count];
  @override
  Future<List<LogisticsCandidate>> reservationCandidates() async => [_candidate];
  @override
  Future<void> reserve(int stockId, int detailId, num quantity, String operationKey) async {
    reservationsSent.add((stockId, detailId, quantity));
    reserveKeys.add(operationKey);
    if (failReserve) throw const LogisticsFailure('unavailable');
  }

  @override
  Future<List<LogisticsReservation>> reservations({OperationCancellation? cancellation}) async => reservationRows;
  @override
  Future<void> changeReservation(LogisticsReservation row, num quantity, String operationKey) async {
    changes.add((row.version, quantity, operationKey));
    if (failChange) throw const LogisticsFailure('unavailable');
  }

  @override
  Future<void> approveCount(LogisticsCount count, String operationKey, {OperationCancellation? cancellation}) async {
    approveKeys.add(operationKey);
    if (failApprove) throw const LogisticsFailure('unavailable');
  }

  @override
  Future<LogisticsCount> startCount(int stockId, String operationKey, {OperationCancellation? cancellation}) {
    countCancellation = cancellation;
    countCancellations[stockId] = cancellation;
    if (stockId == 2) {
      if (!secondRequested.isCompleted) secondRequested.complete();
      return secondStarted.future;
    }
    if (!startRequested.isCompleted) startRequested.complete();
    return started.future;
  }

  @override
  Future<LogisticsCount> recordCount(
    LogisticsCount count,
    num quantity,
    String operationKey, {
    OperationCancellation? cancellation,
  }) async {
    recordKeys.add(operationKey);
    recordedQuantities.add(quantity);
    if (failRecord) throw LogisticsFailure('request.in_progress', outcome: recordOutcome);
    return count.copyWith(countedQuantity: quantity, version: 2);
  }

  @override
  Never noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Unexpected test dependency call: ${invocation.memberName}');
}

class _CountAccess implements StockCountAccess {
  final recorded = <num>[];
  @override
  StockCountState get snapshot => const StockCountState(count: _count);
  @override
  bool get hasPendingUpdate => false;
  @override
  bool get isApprovalPending => false;
  @override
  Future<LogisticsCount?> retryPending() async => null;
  @override
  void resume(LogisticsCount count) {}
  @override
  void end() {}
  @override
  void close() {}
  @override
  Future<LogisticsCount?> record(num quantity) async {
    recorded.add(quantity);
    return _count.copyWith(countedQuantity: quantity);
  }

  @override
  Future<LogisticsCount?> start(int stockId) async => _count;
  @override
  Future<bool> approve() async => true;
}
