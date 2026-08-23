import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/domain/outbox/outbox_storage_integrity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'outbox_storage_recovery_controller.freezed.dart';
part 'outbox_storage_recovery_controller.g.dart';

enum OutboxStorageRecoveryPhase { checking, healthy, recoveryRequired, resetting }

enum OutboxStorageRecoveryFailure { corrupt, unavailable, resetFailed }

@freezed
abstract class OutboxStorageRecoveryState with _$OutboxStorageRecoveryState {
  const factory OutboxStorageRecoveryState({
    @Default(OutboxStorageRecoveryPhase.checking) OutboxStorageRecoveryPhase phase,
    OutboxStorageRecoveryFailure? failure,
  }) = _OutboxStorageRecoveryState;
}

/// App-scoped owner for the native outbox storage lifecycle.
///
/// A reset closes and quarantines the current storage, invalidates its handle,
/// and verifies a newly constructed handle before allowing session sync.
@Riverpod(keepAlive: true)
final class OutboxStorageRecoveryController extends _$OutboxStorageRecoveryController {
  Future<bool>? _activeOperation;

  @override
  OutboxStorageRecoveryState build() => const OutboxStorageRecoveryState();

  Future<bool> check() => _runExclusive(_check);

  Future<bool> resetAfterDataLossConfirmation() => _runExclusive(_resetAfterDataLossConfirmation);

  Future<bool> _runExclusive(Future<bool> Function() operation) {
    final active = _activeOperation;
    if (active != null) return active;
    late final Future<bool> started;
    started = operation().whenComplete(() {
      if (identical(_activeOperation, started)) _activeOperation = null;
    });
    _activeOperation = started;
    return started;
  }

  Future<bool> _check() async {
    state = const OutboxStorageRecoveryState();
    try {
      await ref.read(outboxRepositoryHandleProvider).verifyIntegrity();
      state = const OutboxStorageRecoveryState(phase: OutboxStorageRecoveryPhase.healthy);
      return true;
    } on OutboxStorageIntegrityException catch (error) {
      state = OutboxStorageRecoveryState(
        phase: OutboxStorageRecoveryPhase.recoveryRequired,
        failure: switch (error.failure) {
          OutboxStorageIntegrityFailure.corrupt => OutboxStorageRecoveryFailure.corrupt,
          OutboxStorageIntegrityFailure.unavailable => OutboxStorageRecoveryFailure.unavailable,
        },
      );
      return false;
    } on Object {
      state = const OutboxStorageRecoveryState(
        phase: OutboxStorageRecoveryPhase.recoveryRequired,
        failure: OutboxStorageRecoveryFailure.unavailable,
      );
      return false;
    }
  }

  Future<bool> _resetAfterDataLossConfirmation() async {
    final failure = state.failure;
    if (failure != OutboxStorageRecoveryFailure.corrupt && failure != OutboxStorageRecoveryFailure.resetFailed) {
      return false;
    }
    state = const OutboxStorageRecoveryState(
      phase: OutboxStorageRecoveryPhase.resetting,
      failure: OutboxStorageRecoveryFailure.corrupt,
    );

    try {
      await ref.read(outboxRepositoryHandleProvider).resetCorruptStorage(dataLossConfirmed: true);
      ref.invalidate(outboxRepositoryHandleProvider);
      await ref.read(outboxRepositoryHandleProvider).verifyIntegrity();
      state = const OutboxStorageRecoveryState(phase: OutboxStorageRecoveryPhase.healthy);
      return true;
    } on Object {
      // A reset attempt closes the old handle even when quarantine fails. The
      // next retry must resolve a new handle instead of using a closed one.
      ref.invalidate(outboxRepositoryHandleProvider);
      state = const OutboxStorageRecoveryState(
        phase: OutboxStorageRecoveryPhase.recoveryRequired,
        failure: OutboxStorageRecoveryFailure.resetFailed,
      );
      return false;
    }
  }
}
