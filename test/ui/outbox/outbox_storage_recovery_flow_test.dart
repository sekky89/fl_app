import 'dart:async';

import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/domain/outbox/outbox_session_sync_service.dart';
import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/data/outbox/outbox_repository_handle.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/domain/outbox/outbox_storage_integrity.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/app/session/outbox/login_session_outbox_sync_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('confirmed reset rebuilds the handle and starts sync with fresh storage', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en', 'US');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    var handleCreations = 0;
    var resetCalls = 0;
    final sync = _RecordingSyncService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          splashDelayProvider.overrideWithValue(Duration.zero),
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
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
                resetCalls++;
              },
            );
            ref.onDispose(() => unawaited(handle.dispose()));
            return handle;
          }),
          outboxSessionSyncServiceProvider.overrideWith((ref, userId) => sync),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(LoginSemanticIds.submit.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.outboxStorageRecovery.value), findsOneWidget);
    expect(sync.startCalls, 0);

    await tester.tap(find.bySemanticsIdentifier(OutboxStorageRecoverySemanticIds.reset.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(OutboxStorageRecoverySemanticIds.resetConfirm.value));
    await tester.pumpAndSettle();

    expect(resetCalls, 1);
    expect(handleCreations, 2);
    expect(sync.startCalls, 1);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.outboxStorageRecovery.value), findsNothing);
  });
}

final class _RecordingSyncService implements OutboxSessionSyncService {
  int startCalls = 0;

  @override
  Future<OutboxSessionSyncSummary> start() async {
    startCalls++;
    return const OutboxSessionSyncSummary();
  }

  @override
  Future<OutboxSessionSyncSummary> processDue() async => const OutboxSessionSyncSummary();

  @override
  Future<int> pendingCount() async => 0;

  @override
  Future<int> discardPending() async => 0;

  @override
  Future<void> dispose() async {}
}
