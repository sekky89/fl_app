import 'dart:async';

import 'package:fl_app/app/providers/inventory_repository_providers.dart';
import 'package:fl_app/app/providers/inventory_recognition_providers.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_recognition.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_recognition_controller.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_recognition/image_recognition.dart';

void main() {
  test('adapts each recognition event and applies it to its flow ViewModel once', () async {
    final session = FixtureImageRecognitionSession();
    final container = _container(session);
    addTearDown(container.dispose);
    const flowId = FlowInstanceId('flow-1');
    await _prepareCounting(container, flowId);
    final provider = inventoryRecognitionControllerProvider(flowId);
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final controller = container.read(provider.notifier);

    await controller.start();
    final token = session.activeRunToken!;
    final result = RecognitionResult(
      id: 'recognition-1',
      capturedAt: DateTime.utc(2026, 7, 20),
      values: const [RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: '490000000001')],
    );

    expect(session.emitResult(result, runToken: token), isTrue);
    expect(container.read(provider), isA<InventoryRecognitionAcceptedState>());
    expect(container.read(inventoryViewModelProvider(flowId)).lines.first.countedQuantity, 1);

    expect(session.emitResult(result, runToken: token), isTrue);
    final rejected = container.read(provider) as InventoryRecognitionRejectedState;
    expect(rejected.adapterReason, InventoryRecognitionRejection.duplicateEventId);
    expect(container.read(inventoryViewModelProvider(flowId)).lines.first.countedQuantity, 1);
  });

  test('reports inventory and recognition failures as finite states', () async {
    final session = FixtureImageRecognitionSession();
    final container = _container(session);
    addTearDown(container.dispose);
    const flowId = FlowInstanceId('flow-2');
    await _prepareCounting(container, flowId);
    final provider = inventoryRecognitionControllerProvider(flowId);
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final controller = container.read(provider.notifier);
    await controller.start();
    final token = session.activeRunToken!;

    session.emitResult(
      RecognitionResult(
        id: 'unknown-product',
        capturedAt: DateTime.utc(2026, 7, 20),
        values: const [RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: 'not-on-shelf')],
      ),
      runToken: token,
    );
    final rejected = container.read(provider) as InventoryRecognitionRejectedState;
    expect(rejected.inventoryResult, InventoryActionResult.unknownProduct);

    const failure = RecognitionFailure(
      kind: RecognitionFailureKind.interrupted,
      message: 'camera interrupted',
      isRetryable: true,
    );
    session.emitFailure(failure, runToken: token);
    expect((container.read(provider) as InventoryRecognitionFailureState).failure, failure);
  });

  test('preserves a typed permission failure from the recognition adapter', () async {
    final session = FixtureImageRecognitionSession(
      initialPermissionState: RecognitionPermissionState.permanentlyDenied,
    );
    final container = _container(session);
    addTearDown(container.dispose);
    final provider = inventoryRecognitionControllerProvider(const FlowInstanceId('flow-permission'));
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);

    await container.read(provider.notifier).start();

    final failure = (container.read(provider) as InventoryRecognitionFailureState).failure;
    expect(failure.kind, RecognitionFailureKind.permissionDenied);
  });

  test('stops, disposes, and ignores callbacks from a superseded run', () async {
    final session = _TrackingSession();
    final container = _container(session);
    const flowId = FlowInstanceId('flow-3');
    await _prepareCounting(container, flowId);
    final provider = inventoryRecognitionControllerProvider(flowId);
    final subscription = container.listen(provider, (_, _) {});
    final controller = container.read(provider.notifier);

    await controller.start();
    final staleToken = session.delegate.activeRunToken!;
    await controller.stop();
    await controller.start();
    expect(
      session.delegate.emitResult(
        RecognitionResult(
          id: 'stale',
          capturedAt: DateTime.utc(2026, 7, 20),
          values: const [RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: '490000000001')],
        ),
        runToken: staleToken,
      ),
      isFalse,
    );
    expect(container.read(inventoryViewModelProvider(flowId)).lines.first.countedQuantity, isNull);

    subscription.close();
    container.dispose();
    await session.disposed;
    expect(session.stopCalls, 2);
    expect(session.disposeCalls, 1);
  });
}

ProviderContainer _container(ImageRecognitionSession session) => ProviderContainer(
  overrides: [
    inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
    inventoryRecognitionSessionProvider.overrideWith((ref, flowInstanceId) => session),
  ],
);

Future<void> _prepareCounting(ProviderContainer container, FlowInstanceId flowId) async {
  final provider = inventoryViewModelProvider(flowId);
  final subscription = container.listen(provider, (_, _) {});
  addTearDown(subscription.close);
  final viewModel = container.read(provider.notifier);
  await viewModel.loadShelves();
  await viewModel.selectShelf('shelf-a-01');
}

final class _TrackingSession implements ImageRecognitionSession {
  final delegate = FixtureImageRecognitionSession();
  final _disposed = Completer<void>();
  int stopCalls = 0;
  int disposeCalls = 0;

  Future<void> get disposed => _disposed.future;

  @override
  Stream<RecognitionFailure> get failures => delegate.failures;

  @override
  Stream<RecognitionResult> get results => delegate.results;

  @override
  RecognitionPermissionState get permissionState => delegate.permissionState;

  @override
  Stream<RecognitionPermissionState> get permissionStates => delegate.permissionStates;

  @override
  RecognitionSessionState get state => delegate.state;

  @override
  Stream<RecognitionSessionState> get states => delegate.states;

  @override
  Future<void> start() => delegate.start();

  @override
  Future<RecognitionPermissionState> requestPermission() => delegate.requestPermission();

  @override
  Future<void> pause() => delegate.pause();

  @override
  Future<void> resume() => delegate.resume();

  @override
  Future<void> stop() async {
    stopCalls++;
    await delegate.stop();
  }

  @override
  Future<void> dispose() async {
    disposeCalls++;
    await delegate.dispose();
    _disposed.complete();
  }
}
