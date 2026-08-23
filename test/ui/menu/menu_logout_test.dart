import 'package:fl_app/application/outbox/outbox_session_sync_service.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/business_app_test_harness.dart';

void main() {
  testWidgets('logout with pending updates requires confirmation and discards only after consent', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en', 'US');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    final service = _PendingOutboxService();
    await pumpBusinessApp(tester, overrides: [outboxSessionSyncServiceProvider.overrideWith((ref, userId) => service)]);
    await loginBusinessApp(tester);

    await tester.tap(find.byTooltip('Sign out'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.dialog.value), findsOneWidget);
    expect(find.text('2 unsent updates remain. Signing out will discard them.'), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.dialogCancel.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
    expect(service.discardCalls, 0);

    await tester.tap(find.byTooltip('Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.dialogConfirm.value));
    await tester.pumpAndSettle();

    expect(service.discardCalls, 1);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.login.value), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('logout remains in the current session when pending updates cannot be discarded', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('en', 'US');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    final service = _PendingOutboxService(discardError: StateError('database unavailable'));
    await pumpBusinessApp(tester, overrides: [outboxSessionSyncServiceProvider.overrideWith((ref, userId) => service)]);
    await loginBusinessApp(tester);

    await tester.tap(find.byTooltip('Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.dialogConfirm.value));
    await tester.pumpAndSettle();

    expect(service.discardCalls, 1);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.login.value), findsNothing);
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
