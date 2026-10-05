import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fl_app/app/composition/core/app_clock_provider.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_submission_providers.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_store.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads fixture shelf and products then applies a scan event only once', () async {
    final repository = FakeInventoryRepository(delay: Duration.zero);
    final container = _container(repository);
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);

    await viewModel.loadShelves();
    expect(container.read(provider).phase, InventoryPhase.choosingShelf);
    expect(container.read(provider).shelves, fixtureInventoryShelves);

    await viewModel.selectShelf('shelf-a-01');
    expect(container.read(provider).phase, InventoryPhase.counting);
    expect(container.read(provider).lines, hasLength(2));

    final scan = fixtureInventoryScans.first;
    expect(viewModel.applyScan(scan), InventoryActionResult.accepted);
    expect(viewModel.applyScan(scan), InventoryActionResult.duplicateScan);
    expect(container.read(provider).lines.first.countedQuantity, 1);
    expect(container.read(provider).appliedScanEventIds, {scan.eventId});
  });

  test('client validation prevents review until every quantity is valid', () async {
    final repository = FakeInventoryRepository(delay: Duration.zero);
    final container = _container(repository);
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');

    expect(viewModel.beginReview(), InventoryActionResult.validationFailed);
    expect(container.read(provider).validationIssues, [InventoryValidationIssue.quantityRequired]);

    expect(viewModel.setCountedQuantity('product-001', -1), InventoryActionResult.accepted);
    expect(container.read(provider).validationIssues, contains(InventoryValidationIssue.quantityNegative));
    expect(viewModel.setCountedQuantity('product-002', 2), InventoryActionResult.accepted);
    expect(viewModel.beginReview(), InventoryActionResult.validationFailed);
    expect(container.read(provider).validationIssues, [InventoryValidationIssue.quantityNegative]);

    viewModel.setCountedQuantity('product-001', 3);
    expect(viewModel.beginReview(), InventoryActionResult.accepted);
    expect(container.read(provider).phase, InventoryPhase.reviewing);
  });

  test('blank or non-numeric input clears a previously valid quantity and cannot be reviewed', () async {
    final container = _container(FakeInventoryRepository(delay: Duration.zero));
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');

    expect(viewModel.setCountedQuantity('product-001', 7), InventoryActionResult.accepted);
    expect(container.read(provider).lines.first.countedQuantity, 7);

    expect(viewModel.setCountedQuantity('product-001', null), InventoryActionResult.accepted);
    expect(container.read(provider).lines.first.countedQuantity, isNull);
    expect(container.read(provider).validationIssues, contains(InventoryValidationIssue.quantityRequired));
    expect(viewModel.beginReview(), InventoryActionResult.validationFailed);
    expect(container.read(provider).phase, InventoryPhase.counting);

    expect(viewModel.setQuantityInput('product-001', 'not-a-number'), InventoryActionResult.accepted);
    final invalidField = container.read(provider).quantityFields.first;
    expect(invalidField.rawValue, 'not-a-number');
    expect(invalidField.value, isNull);
    expect(invalidField.errorCode, InventoryQuantityErrorCode.invalidFormat);
    expect(invalidField.isDirty, isTrue);
    expect(container.read(provider).lines.first.countedQuantity, isNull);
    expect(viewModel.beginReview(), InventoryActionResult.validationFailed);
  });

  test('typed form state compares normalized values with its baseline', () async {
    final container = _container(FakeInventoryRepository(delay: Duration.zero));
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');

    var state = container.read(provider);
    expect(state.isDirty, isFalse);
    expect(state.isValid, isFalse);
    expect(state.quantityFields.first.errorCode, InventoryQuantityErrorCode.required);

    viewModel.setCountedQuantity('product-001', 7);
    state = container.read(provider);
    expect(state.isDirty, isTrue);
    expect(state.quantityFields.first.isDirty, isTrue);
    expect(state.quantityFields.first.errorCode, isNull);

    viewModel.setCountedQuantity('product-001', null);
    state = container.read(provider);
    expect(state.isDirty, isFalse);
    expect(state.quantityFields.first.isDirty, isFalse);

    viewModel.setQuantityInput('product-001', '007');
    state = container.read(provider);
    expect(state.quantityFields.first.rawValue, '007');
    expect(state.quantityFields.first.value, 7);
    expect(state.quantityFields.first.isDirty, isTrue);

    viewModel.setCountedQuantity('product-001', null);
    expect(container.read(provider).quantityFields.first.isDirty, isFalse);
  });

  test('submits the reviewed values and rejects a concurrent second submit', () async {
    final now = DateTime.utc(2026, 7, 20, 9, 30);
    final repository = FakeInventoryRepository(delay: Duration.zero);
    final gateway = _ControlledInventorySubmissionGateway();
    final container = _container(
      repository,
      gateway: gateway,
      operationIdFactory: () => 'operation-submission',
      clock: Clock.fixed(now),
    );
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');
    viewModel
      ..setCountedQuantity('product-001', 7)
      ..setCountedQuantity('product-002', 4);
    expect(viewModel.beginReview(), InventoryActionResult.accepted);

    final firstSubmit = viewModel.submit();
    expect(container.read(provider).phase, InventoryPhase.submitting);
    await viewModel.submit();
    expect(gateway.commands, hasLength(1));

    gateway.submitCompleter.complete(
      const InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'submission-1')),
    );
    await firstSubmit;
    final state = container.read(provider);
    expect(state.phase, InventoryPhase.completed);
    expect(state.receipt?.submissionId, 'submission-1');
    expect(gateway.commands.single.idempotencyKey, 'operation-submission');
    expect(gateway.commands.single.request.operationId, 'operation-submission');
    expect(gateway.commands.single.request.shelfId, 'shelf-a-01');
    expect(gateway.commands.single.createdAt, now);
    expect(gateway.commands.single.request.lines.map((line) => (line.productId, line.expectedVersion, line.quantity)), [
      ('product-001', 'fixture-v1', 7),
      ('product-002', 'fixture-v1', 4),
    ]);
  });

  test('does not update notifier state after the flow is disposed during submission', () async {
    final gateway = _ControlledInventorySubmissionGateway();
    final container = _container(FakeInventoryRepository(delay: Duration.zero), gateway: gateway);
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');
    for (final line in container.read(provider).lines) {
      viewModel.setCountedQuantity(line.product.id, 1);
    }
    viewModel.beginReview();

    final submission = viewModel.submit();
    subscription.close();
    await Future<void>.delayed(Duration.zero);
    gateway.submitCompleter.complete(
      const InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'late-submission')),
    );

    await submission;
  });

  test('normalizes server field validation back into editable state', () async {
    final container = _container(
      FakeInventoryRepository(delay: Duration.zero),
      gateway: const _ServerValidationGateway(),
    );
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');
    for (final line in container.read(provider).lines) {
      viewModel.setCountedQuantity(line.product.id, 1);
    }
    expect(viewModel.beginReview(), InventoryActionResult.accepted);

    await viewModel.submit();

    final state = container.read(provider);
    expect(state.phase, InventoryPhase.counting);
    expect(state.submissionFieldErrors.single.fieldId, 'quantity');
    expect(state.submissionFieldErrors.single.code, 'quantity.out_of_range');
    expect(state.submissionNavigationIntent, isA<BackNavigationIntent>());
    final intentId = state.submissionNavigationIntent!.id;
    viewModel.consumeSubmissionNavigation(intentId);
    expect(container.read(provider).submissionNavigationIntent, isNull);
  });

  for (final failureKind in [InventorySubmissionFailureKind.timeout, InventorySubmissionFailureKind.unknown]) {
    test('reuses the exact submission command after ${failureKind.name}', () async {
      final gateway = _FailOnceInventorySubmissionGateway(failureKind);
      var generatedOperationIds = 0;
      final container = _container(
        FakeInventoryRepository(delay: Duration.zero),
        gateway: gateway,
        operationIdFactory: () => 'operation-${++generatedOperationIds}',
      );
      addTearDown(container.dispose);
      final provider = inventoryFlowStoreProvider;
      final subscription = container.listen(provider, (_, _) {});
      addTearDown(subscription.close);
      final viewModel = container.read(provider.notifier);
      await viewModel.loadShelves();
      await viewModel.selectShelf('shelf-a-01');
      for (final line in container.read(provider).lines) {
        viewModel.setCountedQuantity(line.product.id, 1);
      }
      viewModel.beginReview();

      await viewModel.submit();
      expect(container.read(provider).submissionFailureKind, failureKind);
      await viewModel.submit();
      expect(container.read(provider).submissionFailureKind, isNull);

      expect(generatedOperationIds, 1);
      expect(gateway.commands, hasLength(2));
      expect(gateway.commands[1], same(gateway.commands[0]));
      expect(gateway.commands.map((command) => command.request.operationId), everyElement('operation-1'));
      expect(gateway.commands.map((command) => command.idempotencyKey), everyElement('operation-1'));
    });
  }

  test('generated UUID v7 identifies one update across retry and changes for the next update', () async {
    final gateway = _FailOnceInventorySubmissionGateway(InventorySubmissionFailureKind.timeout);
    final container = _container(FakeInventoryRepository(delay: Duration.zero), gateway: gateway);
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final store = container.read(provider.notifier);

    Future<void> prepareUpdate() async {
      await store.loadShelves();
      await store.selectShelf('shelf-a-01');
      for (final line in container.read(provider).lines) {
        store.setCountedQuantity(line.product.id, 1);
      }
      expect(store.beginReview(), InventoryActionResult.accepted);
    }

    await prepareUpdate();
    await store.submit();
    expect(container.read(provider).phase, InventoryPhase.submitFailure);
    final first = gateway.commands.single;
    final uuidV7 = RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$');
    expect(first.request.operationId, matches(uuidV7));
    expect(first.idempotencyKey, first.request.operationId);

    await store.submit();
    expect(gateway.commands.last, same(first));
    expect(container.read(provider).phase, InventoryPhase.completed);

    await prepareUpdate();
    await store.submit();
    final next = gateway.commands.last;
    expect(next.request.operationId, matches(uuidV7));
    expect(next.request.operationId, isNot(first.request.operationId));
    expect(next.idempotencyKey, next.request.operationId);
  });

  test('creates a new submission command after editing a failed submission', () async {
    final gateway = _FailOnceInventorySubmissionGateway(InventorySubmissionFailureKind.unknown);
    var generatedOperationIds = 0;
    final container = _container(
      FakeInventoryRepository(delay: Duration.zero),
      gateway: gateway,
      operationIdFactory: () => 'operation-${++generatedOperationIds}',
    );
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');
    for (final line in container.read(provider).lines) {
      viewModel.setCountedQuantity(line.product.id, 1);
    }
    viewModel.beginReview();

    await viewModel.submit();
    expect(container.read(provider).phase, InventoryPhase.submitFailure);
    viewModel
      ..returnToCounting()
      ..setCountedQuantity('product-001', 2)
      ..beginReview();
    await viewModel.submit();
    expect(container.read(provider).phase, InventoryPhase.completed);

    expect(generatedOperationIds, 2);
    expect(gateway.commands.map((command) => command.request.operationId), ['operation-1', 'operation-2']);
    expect(gateway.commands.last.request.lines.first.quantity, 2);
  });

  test('creates a new submission command after a definitive server rejection', () async {
    final gateway = _FailOnceInventorySubmissionGateway(InventorySubmissionFailureKind.invalidRequest);
    var generatedOperationIds = 0;
    final container = _container(
      FakeInventoryRepository(delay: Duration.zero),
      gateway: gateway,
      operationIdFactory: () => 'operation-${++generatedOperationIds}',
    );
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');
    for (final line in container.read(provider).lines) {
      viewModel.setCountedQuantity(line.product.id, 1);
    }
    viewModel.beginReview();

    await viewModel.submit();
    expect(container.read(provider).phase, InventoryPhase.submitFailure);
    await viewModel.submit();
    expect(container.read(provider).phase, InventoryPhase.completed);

    expect(gateway.commands.map((command) => command.request.operationId), ['operation-1', 'operation-2']);
  });

  test('expired operation blocks retry and editing until the flow reloads', () async {
    final gateway = _FailOnceInventorySubmissionGateway(InventorySubmissionFailureKind.expiredOperation);
    var generatedOperationIds = 0;
    final container = _container(
      FakeInventoryRepository(delay: Duration.zero),
      gateway: gateway,
      operationIdFactory: () => 'operation-${++generatedOperationIds}',
    );
    addTearDown(container.dispose);
    final provider = inventoryFlowStoreProvider;
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final store = container.read(provider.notifier);
    await store.loadShelves();
    await store.selectShelf('shelf-a-01');
    for (final line in container.read(provider).lines) {
      store.setCountedQuantity(line.product.id, 1);
    }
    expect(store.beginReview(), InventoryActionResult.accepted);

    await store.submit();
    expect(container.read(provider).submissionFailureKind, InventorySubmissionFailureKind.expiredOperation);
    store.returnToCounting();
    expect(container.read(provider).phase, InventoryPhase.submitFailure);
    await store.submit();
    expect(gateway.commands, hasLength(1));
    expect(generatedOperationIds, 1);

    await store.loadShelves();
    expect(container.read(provider).phase, InventoryPhase.choosingShelf);
    expect(container.read(provider).submissionFailureKind, isNull);
  });
}

ProviderContainer _container(
  InventoryRepository repository, {
  InventorySubmissionGateway? gateway,
  InventoryOperationIdFactory? operationIdFactory,
  Clock? clock,
}) => ProviderContainer(
  overrides: [
    inventoryRepositoryProvider.overrideWithValue(repository),
    if (operationIdFactory != null) inventoryOperationIdFactoryProvider.overrideWithValue(operationIdFactory),
    if (clock != null) appClockProvider.overrideWithValue(clock),
    inventorySubmissionContextProvider.overrideWithValue(
      const InventorySubmissionContext(
        userId: 'user-1',
        workflowId: 'inventory',
        actionId: 'review-selected',
        configurationVersion: 'fixture-1',
        actionContractVersion: 'inventory-submission-v2',
      ),
    ),
    if (gateway != null) inventorySubmissionGatewayProvider.overrideWithValue(gateway),
  ],
);

final class _ControlledInventorySubmissionGateway implements InventorySubmissionGateway {
  final submitCompleter = Completer<InventorySubmissionOutcome>();
  final commands = <InventorySubmissionCommand>[];

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand request) {
    commands.add(request);
    return submitCompleter.future;
  }
}

final class _ServerValidationGateway implements InventorySubmissionGateway {
  const _ServerValidationGateway();

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand request) => throw InventorySubmissionException(
    InventorySubmissionFailureKind.invalidRequest,
    code: 'validation.failed',
    fieldErrors: [InventorySubmissionFieldError(fieldId: 'quantity', code: 'quantity.out_of_range')],
  );
}

final class _FailOnceInventorySubmissionGateway implements InventorySubmissionGateway {
  _FailOnceInventorySubmissionGateway(this.failureKind);

  final InventorySubmissionFailureKind failureKind;
  final commands = <InventorySubmissionCommand>[];

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command) async {
    commands.add(command);
    if (commands.length == 1) throw InventorySubmissionException(failureKind);
    return const InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'submission-retry'));
  }
}
