import 'dart:async';

import 'package:fl_app/data/inventory/image_recognition_inventory_adapter.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_recognition/image_recognition.dart';

/// Creates one SDK-neutral recognition session for each inventory flow.
///
/// Native adapters and tests replace this provider without leaking their types
/// into the inventory ViewModel.
final inventoryRecognitionSessionProvider = Provider.autoDispose.family<ImageRecognitionSession, String>(
  (ref, flowInstanceId) => FixtureImageRecognitionSession(),
);

sealed class InventoryRecognitionState {
  const InventoryRecognitionState();
}

final class InventoryRecognitionRunning extends InventoryRecognitionState {
  const InventoryRecognitionRunning();
}

final class InventoryRecognitionAcceptedState extends InventoryRecognitionState {
  const InventoryRecognitionAcceptedState(this.scanResult);

  final InventoryScanResult scanResult;
}

final class InventoryRecognitionRejectedState extends InventoryRecognitionState {
  const InventoryRecognitionRejectedState({this.adapterReason, this.inventoryResult})
    : assert((adapterReason == null) != (inventoryResult == null), 'Exactly one rejection source must be provided.');

  final InventoryRecognitionRejection? adapterReason;
  final InventoryActionResult? inventoryResult;
}

final class InventoryRecognitionFailureState extends InventoryRecognitionState {
  const InventoryRecognitionFailureState(this.failure);

  final RecognitionFailure failure;
}

final inventoryRecognitionControllerProvider = NotifierProvider.autoDispose
    .family<InventoryRecognitionController, InventoryRecognitionState, String>(InventoryRecognitionController.new);

/// Owns recognition resources for one inventory business-flow instance.
final class InventoryRecognitionController extends Notifier<InventoryRecognitionState> {
  InventoryRecognitionController(this.flowInstanceId);

  final String flowInstanceId;

  late ImageRecognitionSession _session;
  late ImageRecognitionInventoryAdapter _adapter;
  // These fields are centrally cancelled by _cancelSubscriptions on stop, start failure, and disposal.
  // ignore: cancel_subscriptions
  StreamSubscription<RecognitionResult>? _resultSubscription;
  // These fields are centrally cancelled by _cancelSubscriptions on stop, start failure, and disposal.
  // ignore: cancel_subscriptions
  StreamSubscription<RecognitionFailure>? _failureSubscription;
  int _runGeneration = 0;
  bool _started = false;
  bool _disposed = false;
  Future<void> _lifecycle = Future.value();
  Future<void>? _disposeFuture;

  @override
  InventoryRecognitionState build() {
    _session = ref.watch(inventoryRecognitionSessionProvider(flowInstanceId));
    _adapter = ImageRecognitionInventoryAdapter();
    ref.onDispose(() => unawaited(_disposeResources()));
    return const InventoryRecognitionRunning();
  }

  Future<void> start() {
    if (_disposed) {
      throw StateError('Cannot start a disposed inventory recognition controller.');
    }
    return _lifecycle = _lifecycle.then((_) => _start());
  }

  Future<void> _start() async {
    if (_disposed || _started) return;

    final generation = ++_runGeneration;
    _started = true;
    state = const InventoryRecognitionRunning();
    _resultSubscription = _session.results.listen(
      (result) => _handleResult(result, generation),
      onError: (Object error, StackTrace stackTrace) => _handleStreamError(error, generation),
    );
    _failureSubscription = _session.failures.listen((failure) => _handleFailure(failure, generation));

    try {
      await _session.start();
    } on RecognitionFailure catch (failure) {
      if (_acceptsCallback(generation)) {
        state = InventoryRecognitionFailureState(failure);
      }
      await _cancelSubscriptions();
      _started = false;
    } on Object catch (error) {
      if (_acceptsCallback(generation)) {
        state = InventoryRecognitionFailureState(
          RecognitionFailure(kind: RecognitionFailureKind.unknown, message: error.toString()),
        );
      }
      await _cancelSubscriptions();
      _started = false;
    }
  }

  Future<void> stop() {
    if (_disposed) return _disposeFuture ?? Future.value();
    return _lifecycle = _lifecycle.then((_) => _stop());
  }

  Future<void> _stop() async {
    if (!_started) return;
    _started = false;
    ++_runGeneration;
    await _cancelSubscriptions();
    await _session.stop();
  }

  Future<void> dispose() => _disposeResources();

  void _handleResult(RecognitionResult result, int generation) {
    if (!_acceptsCallback(generation)) return;

    final adapted = _adapter.adapt(result);
    switch (adapted) {
      case InventoryRecognitionAccepted(:final scanResult):
        final action = ref.read(inventoryViewModelProvider(flowInstanceId).notifier).applyScan(scanResult);
        state = action == InventoryActionResult.accepted
            ? InventoryRecognitionAcceptedState(scanResult)
            : InventoryRecognitionRejectedState(inventoryResult: action);
      case InventoryRecognitionRejected(:final reason):
        state = InventoryRecognitionRejectedState(adapterReason: reason);
    }
  }

  void _handleFailure(RecognitionFailure failure, int generation) {
    if (_acceptsCallback(generation)) state = InventoryRecognitionFailureState(failure);
  }

  void _handleStreamError(Object error, int generation) {
    if (!_acceptsCallback(generation)) return;
    state = InventoryRecognitionFailureState(
      RecognitionFailure(kind: RecognitionFailureKind.unknown, message: error.toString()),
    );
  }

  bool _acceptsCallback(int generation) => !_disposed && _started && generation == _runGeneration;

  Future<void> _cancelSubscriptions() async {
    final resultSubscription = _resultSubscription;
    final failureSubscription = _failureSubscription;
    _resultSubscription = null;
    _failureSubscription = null;
    await Future.wait([
      if (resultSubscription != null) resultSubscription.cancel(),
      if (failureSubscription != null) failureSubscription.cancel(),
    ]);
  }

  Future<void> _disposeResources() {
    if (_disposeFuture case final future?) return future;
    _disposed = true;
    return _disposeFuture = _lifecycle.then((_) async {
      _started = false;
      ++_runGeneration;
      await _cancelSubscriptions();
      try {
        await _session.stop();
      } finally {
        await _session.dispose();
      }
    });
  }
}
