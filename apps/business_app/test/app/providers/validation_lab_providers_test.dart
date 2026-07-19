import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps selected data profile pending until the next session activation', () {
    final container = ProviderContainer.test();

    expect(container.read(validationLabControllerProvider).activeDataProfile, InventoryDataProfile.small);

    container.read(validationLabControllerProvider.notifier).selectDataProfile(InventoryDataProfile.large);
    final pending = container.read(validationLabControllerProvider);
    expect(pending.activeDataProfile, InventoryDataProfile.small);
    expect(pending.pendingDataProfile, InventoryDataProfile.large);
    expect(pending.hasPendingChanges, isTrue);

    container.read(validationLabControllerProvider.notifier).activatePending();
    final active = container.read(validationLabControllerProvider);
    expect(active.activeDataProfile, InventoryDataProfile.large);
    expect(active.hasPendingChanges, isFalse);
  });

  test('keeps send behavior pending and activates all fixture choices atomically', () {
    final container = ProviderContainer.test();

    container.read(validationLabControllerProvider.notifier)
      ..selectDataProfile(InventoryDataProfile.medium)
      ..selectSendOutcome(SendOutcomeFixture.pessimisticLockConflict);

    final pending = container.read(validationLabControllerProvider);
    expect(pending.activeDataProfile, InventoryDataProfile.small);
    expect(pending.activeSendOutcome, SendOutcomeFixture.onlineSuccess);
    expect(pending.pendingDataProfile, InventoryDataProfile.medium);
    expect(pending.pendingSendOutcome, SendOutcomeFixture.pessimisticLockConflict);
    expect(pending.hasPendingChanges, isTrue);

    container.read(validationLabControllerProvider.notifier).activatePending();

    final active = container.read(validationLabControllerProvider);
    expect(active.activeDataProfile, InventoryDataProfile.medium);
    expect(active.activeSendOutcome, SendOutcomeFixture.pessimisticLockConflict);
    expect(active.hasPendingChanges, isFalse);
  });

  test('login activates the pending profile for the session repository boundary', () async {
    final container = ProviderContainer.test(
      overrides: [sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero))],
    );
    container.read(validationLabControllerProvider.notifier).selectDataProfile(InventoryDataProfile.medium);

    await container.read(sessionControllerProvider.notifier).login();

    expect(container.read(sessionControllerProvider).status, SessionStatus.ready);
    expect(container.read(validationLabControllerProvider).activeDataProfile, InventoryDataProfile.medium);
    expect(await container.read(inventoryRepositoryProvider).loadShelves(), hasLength(50));
  });
}
