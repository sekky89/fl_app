import 'dart:async';

import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/outbox/outbox_storage_recovery_controller.dart';
import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/config/app_config.dart';
import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';
import 'package:fl_app/domain/outbox/outbox_storage_integrity.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('retryable startup failure remains on Splash and retry completes bootstrap', (tester) async {
    var attempts = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          splashDelayProvider.overrideWithValue(Duration.zero),
          startupConfigurationLoaderProvider.overrideWithValue(() async {
            attempts++;
            if (attempts == 1) throw StateError('fixture unavailable');
            return _configuration;
          }),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.splash.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(SplashSemanticIds.error.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(SplashSemanticIds.retry.value), findsOneWidget);
    final status = tester.widget<Semantics>(find.bySemanticsIdentifier(SplashSemanticIds.status.value));
    expect(status.properties.value, 'Service unavailable');

    await tester.tap(find.bySemanticsIdentifier(SplashSemanticIds.retry.value));
    await tester.pumpAndSettle();

    expect(attempts, 2);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.login.value), findsOneWidget);
  });

  testWidgets('invalid configuration is classified as fatal without retry', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          splashDelayProvider.overrideWithValue(Duration.zero),
          startupConfigurationLoaderProvider.overrideWithValue(
            () async => throw const FormatException('invalid fixture configuration'),
          ),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(SplashSemanticIds.error.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(SplashSemanticIds.retry.value), findsNothing);
    final status = tester.widget<Semantics>(find.bySemanticsIdentifier(SplashSemanticIds.status.value));
    expect(status.properties.value, 'Could not start the app');
  });

  testWidgets('startup recovery remains visible while corrupt storage is resetting', (tester) async {
    final resetRelease = Completer<void>();
    var handleCreations = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          splashDelayProvider.overrideWithValue(Duration.zero),
          startupConfigurationLoaderProvider.overrideWithValue(() async => _configuration),
          startupOutboxInitializerProvider.overrideWith(
            (ref) => () async {
              final healthy = await ref.read(outboxStorageRecoveryControllerProvider.notifier).check();
              if (!healthy) {
                throw const OutboxStorageIntegrityException(OutboxStorageIntegrityFailure.corrupt);
              }
            },
          ),
          outboxRepositoryHandleProvider.overrideWith((ref) {
            handleCreations++;
            final storage = InMemoryOutboxStorage();
            final repository = InMemoryOutboxRepository(storage);
            final handle = OutboxRepositoryHandle(
              repository: repository,
              dispose: storage.dispose,
              verifyIntegrity: handleCreations == 1
                  ? () async => throw const OutboxStorageIntegrityException(OutboxStorageIntegrityFailure.corrupt)
                  : () async {},
              resetCorruptStorage: ({required dataLossConfirmed}) async {
                expect(dataLossConfirmed, isTrue);
                await resetRelease.future;
              },
            );
            ref.onDispose(() => unawaited(handle.dispose()));
            return handle;
          }),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.outboxStorageRecovery.value), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(OutboxStorageRecoverySemanticIds.reset.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(OutboxStorageRecoverySemanticIds.resetConfirm.value));
    await tester.pump();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.outboxStorageRecovery.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(OutboxStorageRecoverySemanticIds.loading.value), findsOneWidget);

    resetRelease.complete();
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.login.value), findsOneWidget);
  });
}

final _configuration = AppConfig(
  flavor: AppFlavor.dev,
  apiBaseUrl: Uri.parse('https://example.invalid'),
  auth0Domain: 'example.invalid',
  auth0ClientId: 'client',
);
