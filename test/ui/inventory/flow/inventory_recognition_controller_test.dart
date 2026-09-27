import 'dart:async';

import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_recognition_providers.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_recognition.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/inventory/flow/inventory_recognition_controller.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_store.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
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
    expect(container.read(inventoryFlowStoreProvider(flowId)).lines.first.countedQuantity, 1);

    expect(session.emitResult(result, runToken: token), isTrue);
    final rejected = container.read(provider) as InventoryRecognitionRejectedState;
    expect(rejected.adapterReason, InventoryRecognitionRejection.duplicateEventId);
    expect(container.read(inventoryFlowStoreProvider(flowId)).lines.first.countedQuantity, 1);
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

  test('requests permission and exposes a typed settings intent after permanent denial', () async {
    final session = FixtureImageRecognitionSession(
      initialPermissionState: RecognitionPermissionState.permanentlyDenied,
    );
    final container = _container(session);
    addTearDown(container.dispose);
    final provider = inventoryRecognitionControllerProvider(const FlowInstanceId('flow-permission'));
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);

    await container.read(provider.notifier).start();

    final denied = container.read(provider) as InventoryRecognitionPermissionDeniedState;
    expect(denied.permissionState, RecognitionPermissionState.permanentlyDenied);
    expect(denied.settingsIntent, InventoryRecognitionSettingsIntent.openApplicationSettings);
  });

  test('pauses and resumes the active session without accepting background callbacks', () async {
    final session = _TrackingSession();
    final container = _container(session);
    addTearDown(container.dispose);
    const flowId = FlowInstanceId('flow-lifecycle');
    await _prepareCounting(container, flowId);
    final provider = inventoryRecognitionControllerProvider(flowId);
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final controller = container.read(provider.notifier);
    await controller.start();
    final foregroundToken = session.delegate.activeRunToken!;

    await controller.pause();
    expect(session.pauseCalls, 1);
    expect(session.delegate.state, RecognitionSessionState.paused);
    expect(
      session.delegate.emitResult(
        RecognitionResult(
          id: 'background-result',
          capturedAt: DateTime.utc(2026, 7, 20),
          values: const [RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: '490000000001')],
        ),
        runToken: foregroundToken,
      ),
      isFalse,
    );

    await controller.resume();
    expect(session.resumeCalls, 1);
    expect(session.delegate.state, RecognitionSessionState.running);
  });

  test('does not start or publish after disposal wins a pending permission request', () async {
    final session = _DelayedPermissionSession();
    final container = _container(session);
    final provider = inventoryRecognitionControllerProvider(const FlowInstanceId('flow-disposed-permission'));
    final subscription = container.listen(provider, (_, _) {});
    final controller = container.read(provider.notifier);

    final starting = controller.start();
    await Future<void>.delayed(Duration.zero);
    final disposing = controller.dispose();
    session.permission.complete(RecognitionPermissionState.granted);
    await Future.wait([starting, disposing]);

    expect(session.startCalls, 0);
    expect(session.disposeCalls, 1);
    subscription.close();
    container.dispose();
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
    expect(container.read(inventoryFlowStoreProvider(flowId)).lines.first.countedQuantity, isNull);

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
  final provider = inventoryFlowStoreProvider(flowId);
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
  int pauseCalls = 0;
  int resumeCalls = 0;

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
  Future<void> pause() async {
    pauseCalls++;
    await delegate.pause();
  }

  @override
  Future<void> resume() async {
    resumeCalls++;
    await delegate.resume();
  }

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

final class _DelayedPermissionSession implements ImageRecognitionSession {
  final permission = Completer<RecognitionPermissionState>();
  int startCalls = 0;
  int disposeCalls = 0;

  @override
  Stream<RecognitionFailure> get failures => const Stream.empty();
  @override
  RecognitionPermissionState get permissionState => RecognitionPermissionState.notDetermined;
  @override
  Stream<RecognitionPermissionState> get permissionStates => const Stream.empty();
  @override
  Stream<RecognitionResult> get results => const Stream.empty();
  @override
  RecognitionSessionState get state => RecognitionSessionState.idle;
  @override
  Stream<RecognitionSessionState> get states => const Stream.empty();
  @override
  Future<void> start() async {
    startCalls++;
  }

  @override
  Future<RecognitionPermissionState> requestPermission() => permission.future;
  @override
  Future<void> pause() async {}
  @override
  Future<void> resume() async {}
  @override
  Future<void> stop() async {}
  @override
  Future<void> dispose() async {
    disposeCalls++;
  }
}
