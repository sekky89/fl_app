import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_outbox_repository_handle.dart';

void main() {
  testWidgets('logout with pending updates requires confirmation and discards only after consent', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en', 'US');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    final service = _PendingOutboxService();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
          outboxSessionSyncServiceProvider.overrideWith((ref, userId) => service),
        ],
        child: const App(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(LoginAutomationIds.submit.value));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Sign out'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(FeedbackAutomationIds.dialog.value), findsOneWidget);
    expect(find.text('2 unsent updates remain. Signing out will discard them.'), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(FeedbackAutomationIds.dialogCancel.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);
    expect(service.discardCalls, 0);

    await tester.tap(find.byTooltip('Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(FeedbackAutomationIds.dialogConfirm.value));
    await tester.pumpAndSettle();

    expect(service.discardCalls, 1);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.login.value), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('logout remains in the current session when pending updates cannot be discarded', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en', 'US');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    final service = _PendingOutboxService(discardError: StateError('database unavailable'));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
          outboxSessionSyncServiceProvider.overrideWith((ref, userId) => service),
        ],
        child: const App(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(LoginAutomationIds.submit.value));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(FeedbackAutomationIds.dialogConfirm.value));
    await tester.pumpAndSettle();

    expect(service.discardCalls, 1);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.login.value), findsNothing);
    expect(find.text('The unsent updates could not be checked or discarded.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

final class _PendingOutboxService implements OutboxSessionSyncService {
  _PendingOutboxService({this.discardError});

  final Object? discardError;
  int discardCalls = 0;

  @override
  Future<OutboxSessionSyncSummary> start() async => const OutboxSessionSyncSummary();

  @override
  Future<OutboxSessionSyncSummary> processDue() async => const OutboxSessionSyncSummary();

  @override
  Future<int> pendingCount() async => 2;

  @override
  Future<int> discardPending() async {
    discardCalls++;
    if (discardError case final error?) throw error;
    return 2;
  }

  @override
  Future<void> dispose() async {}
}
