import 'dart:async';

import 'package:fl_app/app/providers/inventory_recognition_providers.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_recognition.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_recognition/image_recognition.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_recognition_controller.freezed.dart';
part 'inventory_recognition_controller.g.dart';

sealed class InventoryRecognitionState {
  const InventoryRecognitionState();
}

@freezed
abstract class InventoryRecognitionRunning extends InventoryRecognitionState with _$InventoryRecognitionRunning {
  const InventoryRecognitionRunning._() : super();

  const factory InventoryRecognitionRunning() = _InventoryRecognitionRunning;
}

@freezed
abstract class InventoryRecognitionAcceptedState extends InventoryRecognitionState
    with _$InventoryRecognitionAcceptedState {
  const InventoryRecognitionAcceptedState._() : super();

  const factory InventoryRecognitionAcceptedState(InventoryScanResult scanResult) = _InventoryRecognitionAcceptedState;
}

@freezed
abstract class InventoryRecognitionRejectedState extends InventoryRecognitionState
    with _$InventoryRecognitionRejectedState {
  const InventoryRecognitionRejectedState._() : super();

  @Assert('(adapterReason == null) != (inventoryResult == null)', 'Exactly one rejection source must be provided.')
  const factory InventoryRecognitionRejectedState({
    InventoryRecognitionRejection? adapterReason,
    InventoryActionResult? inventoryResult,
  }) = _InventoryRecognitionRejectedState;
}

@freezed
abstract class InventoryRecognitionFailureState extends InventoryRecognitionState
    with _$InventoryRecognitionFailureState {
  const InventoryRecognitionFailureState._() : super();

  const factory InventoryRecognitionFailureState(RecognitionFailure failure) = _InventoryRecognitionFailureState;
}

/// Owns recognition resources for one inventory business-flow instance.
@riverpod
final class InventoryRecognitionController extends _$InventoryRecognitionController {
  late ImageRecognitionSession _session;
  late InventoryRecognitionAdapter _adapter;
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
  InventoryRecognitionState build(FlowInstanceId flowInstanceId) {
    _session = ref.watch(inventoryRecognitionSessionProvider(flowInstanceId));
    _adapter = ref.watch(inventoryRecognitionAdapterProvider(flowInstanceId));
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
    _started = false;
    ++_runGeneration;
    // Request native shutdown immediately. Waiting for an earlier lifecycle
    // future before issuing stop can leave a dismissed camera surface running
    // when that future is waiting on a platform callback.
    final stopFuture = _session.stop();
    return _disposeFuture = Future<void>(() async {
      await _cancelSubscriptions();
      try {
        await stopFuture;
      } finally {
        await _session.dispose();
      }
    });
  }
}
