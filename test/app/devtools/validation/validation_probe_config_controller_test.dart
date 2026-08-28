import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/composition/inventory/inventory_api_providers.dart';
import 'package:fl_app/app/devtools/validation/validation_probe_config_controller.dart';
import 'package:fl_app/data/inventory/api_inventory_repository.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps selected data profile pending until the next session activation', () {
    final container = ProviderContainer.test();

    expect(container.read(validationProbeConfigControllerProvider).activeDataProfile, InventoryDataProfile.small);

    container.read(validationProbeConfigControllerProvider.notifier).selectDataProfile(InventoryDataProfile.large);
    final pending = container.read(validationProbeConfigControllerProvider);
    expect(pending.activeDataProfile, InventoryDataProfile.small);
    expect(pending.pendingDataProfile, InventoryDataProfile.large);
    expect(pending.hasPendingChanges, isTrue);

    container.read(validationProbeConfigControllerProvider.notifier).activatePending();
    final active = container.read(validationProbeConfigControllerProvider);
    expect(active.activeDataProfile, InventoryDataProfile.large);
    expect(active.hasPendingChanges, isFalse);
  });

  test('keeps send behavior pending and activates all fixture choices atomically', () {
    final container = ProviderContainer.test();

    container.read(validationProbeConfigControllerProvider.notifier)
      ..selectDataProfile(InventoryDataProfile.medium)
      ..selectSendOutcome(SendOutcomeFixture.pessimisticLockConflict);

    final pending = container.read(validationProbeConfigControllerProvider);
    expect(pending.activeDataProfile, InventoryDataProfile.small);
    expect(pending.activeSendOutcome, SendOutcomeFixture.onlineSuccess);
    expect(pending.pendingDataProfile, InventoryDataProfile.medium);
    expect(pending.pendingSendOutcome, SendOutcomeFixture.pessimisticLockConflict);
    expect(pending.hasPendingChanges, isTrue);

    container.read(validationProbeConfigControllerProvider.notifier).activatePending();

    final active = container.read(validationProbeConfigControllerProvider);
    expect(active.activeDataProfile, InventoryDataProfile.medium);
    expect(active.activeSendOutcome, SendOutcomeFixture.pessimisticLockConflict);
    expect(active.hasPendingChanges, isFalse);
  });

  test('activates the generated API source and base URL only for the next login session', () async {
    final container = ProviderContainer.test(
      overrides: [sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero))],
    );

    container.read(validationProbeConfigControllerProvider.notifier)
      ..selectDataSource(InventoryDataSource.mockApi)
      ..setApiBaseUrl(' http://192.0.2.10:8080/ ');

    final pending = container.read(validationProbeConfigControllerProvider);
    expect(pending.activeDataSource, InventoryDataSource.fixture);
    expect(pending.pendingDataSource, InventoryDataSource.mockApi);
    expect(pending.pendingApiBaseUrl, 'http://192.0.2.10:8080/');
    expect(pending.hasPendingChanges, isTrue);

    container.read(validationProbeConfigControllerProvider.notifier).activatePending();

    final active = container.read(validationProbeConfigControllerProvider);
    expect(active.activeDataSource, InventoryDataSource.mockApi);
    expect(active.activeApiBaseUrl, 'http://192.0.2.10:8080/');
    expect(active.hasPendingChanges, isFalse);

    // Remote transports are created only inside an authenticated session.
    await container.read(sessionControllerProvider.notifier).login();
    expect(container.read(inventoryRepositoryProvider), isA<ApiInventoryRepository>());
    final client = container.read(inventoryApiClientProvider)!;
    final adapter = _AuthorizationRecordingAdapter();
    client.dio.httpClientAdapter = adapter;

    await client.dio.get<Object>('/authorized');

    expect(adapter.authorization, 'Bearer mock-api-access-token');

    await container.read(sessionControllerProvider.notifier).logout();
    expect(container.read(inventoryApiClientProvider), isNull);
  });

  test('login activates the pending profile for the session repository boundary', () async {
    final container = ProviderContainer.test(
      overrides: [
        sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
        sessionActivationProvider.overrideWith(
          (ref) =>
              () => ref.read(validationProbeConfigControllerProvider.notifier).activatePending(),
        ),
      ],
    );
    container.read(validationProbeConfigControllerProvider.notifier).selectDataProfile(InventoryDataProfile.medium);

    await container.read(sessionControllerProvider.notifier).login();

    expect(container.read(sessionControllerProvider).status, SessionStatus.ready);
    expect(container.read(validationProbeConfigControllerProvider).activeDataProfile, InventoryDataProfile.medium);
    expect(await container.read(inventoryRepositoryProvider).loadShelves(), hasLength(50));
  });

  test('app composition consumes probe config without depending on the Validation Lab ViewModel', () {
    final container = ProviderContainer.test();

    container.read(validationProbeConfigControllerProvider.notifier)
      ..selectDataProfile(InventoryDataProfile.large)
      ..activatePending();

    expect(container.read(inventoryApiReadHeadersProvider)['X-Mock-Count'], '10000');
  });
}

final class _AuthorizationRecordingAdapter implements HttpClientAdapter {
  Object? authorization;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    authorization = options.headers['Authorization'];
    return ResponseBody.fromString(
      '{}',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
