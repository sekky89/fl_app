import 'package:fl_app/app/outbox/outbox_storage_recovery_controller.dart';
import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';
import 'package:fl_app/domain/outbox/outbox_storage_integrity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('corrupt storage is reset with a new verified handle', () async {
    var handleCreations = 0;
    var resetCalls = 0;
    final container = ProviderContainer(
      overrides: [
        outboxRepositoryHandleProvider.overrideWith((ref) {
          handleCreations++;
          return _handle(
            verifyIntegrity: handleCreations == 1
                ? () async => throw const OutboxStorageIntegrityException(OutboxStorageIntegrityFailure.corrupt)
                : () async {},
            resetCorruptStorage: ({required dataLossConfirmed}) async {
              expect(dataLossConfirmed, isTrue);
              resetCalls++;
            },
          );
        }),
      ],
    );
    addTearDown(container.dispose);
    final controller = container.read(outboxStorageRecoveryControllerProvider.notifier);

    expect(await controller.check(), isFalse);
    expect(container.read(outboxStorageRecoveryControllerProvider).failure, OutboxStorageRecoveryFailure.corrupt);

    expect(await controller.resetAfterDataLossConfirmation(), isTrue);

    expect(handleCreations, 2);
    expect(resetCalls, 1);
    expect(container.read(outboxStorageRecoveryControllerProvider).phase, OutboxStorageRecoveryPhase.healthy);
  });

  test('retry can recover temporarily unavailable storage without resetting it', () async {
    var checks = 0;
    var resetCalls = 0;
    final container = ProviderContainer(
      overrides: [
        outboxRepositoryHandleProvider.overrideWith(
          (ref) => _handle(
            verifyIntegrity: () async {
              checks++;
              if (checks == 1) {
                throw const OutboxStorageIntegrityException(OutboxStorageIntegrityFailure.unavailable);
              }
            },
            resetCorruptStorage: ({required dataLossConfirmed}) async {
              resetCalls++;
            },
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final controller = container.read(outboxStorageRecoveryControllerProvider.notifier);

    expect(await controller.check(), isFalse);
    expect(container.read(outboxStorageRecoveryControllerProvider).failure, OutboxStorageRecoveryFailure.unavailable);
    expect(await controller.resetAfterDataLossConfirmation(), isFalse);
    expect(resetCalls, 0);

    expect(await controller.check(), isTrue);
    expect(container.read(outboxStorageRecoveryControllerProvider).phase, OutboxStorageRecoveryPhase.healthy);
  });

  test('a failed reset keeps recovery required and replaces the closed handle on retry', () async {
    var handleCreations = 0;
    final container = ProviderContainer(
      overrides: [
        outboxRepositoryHandleProvider.overrideWith((ref) {
          handleCreations++;
          return _handle(
            verifyIntegrity: handleCreations == 1
                ? () async => throw const OutboxStorageIntegrityException(OutboxStorageIntegrityFailure.corrupt)
                : () async {},
            resetCorruptStorage: ({required dataLossConfirmed}) async => throw StateError('quarantine failed'),
          );
        }),
      ],
    );
    addTearDown(container.dispose);
    final controller = container.read(outboxStorageRecoveryControllerProvider.notifier);

    await controller.check();
    expect(await controller.resetAfterDataLossConfirmation(), isFalse);
    expect(container.read(outboxStorageRecoveryControllerProvider).failure, OutboxStorageRecoveryFailure.resetFailed);

    expect(await controller.check(), isTrue);
    expect(handleCreations, 2);
  });
}

OutboxRepositoryHandle _handle({
  required OutboxIntegrityVerifier verifyIntegrity,
  required OutboxCorruptStorageReset resetCorruptStorage,
}) {
  final storage = InMemoryOutboxStorage();
  return OutboxRepositoryHandle(
    repository: InMemoryOutboxRepository(storage),
    dispose: storage.dispose,
    verifyIntegrity: verifyIntegrity,
    resetCorruptStorage: resetCorruptStorage,
  );
}
