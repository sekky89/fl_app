import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/outbox/pages/status/outbox_status_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../support/fake_outbox_repository_handle.dart';
import '../../../../support/fake_outbox_status_repository.dart';

void main() {
  testWidgets('opens from the debug menu for the authenticated user', (tester) async {
    final repository = FakeOutboxStatusRepository();
    addTearDown(repository.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
          outboxStatusRepositoryProvider.overrideWithValue(repository),
        ],
        child: const App(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(LoginSemanticIds.submit.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.outboxLab.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.outboxLab.value), findsOneWidget);
    expect(repository.watchedUsers, ['fixture-user']);
    expect(find.bySemanticsIdentifier(OutboxLabSemanticIds.pendingCount.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(OutboxLabSemanticIds.failedItem.value), findsOneWidget);
  });

  testWidgets('shows localized observable state and retries a retryable operation', (tester) async {
    final repository = FakeOutboxStatusRepository();
    addTearDown(repository.dispose);
    await _pumpScreen(tester, repository, locale: const Locale('ja'));

    expect(find.text('送信待ち: 2件'), findsOneWidget);
    expect(find.text('失敗: 1件'), findsOneWidget);
    expect(find.text('失敗コード: network.timeout'), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(OutboxLabSemanticIds.retry.value));
    await tester.pumpAndSettle();

    expect(repository.retried, [('user-a', 'failed-1')]);
    expect(find.text('失敗した更新はありません。'), findsOneWidget);
    final status = tester.getSemantics(find.bySemanticsIdentifier(OutboxLabSemanticIds.status.value));
    expect(status.value, contains('送信待ち: 3件'));
    expect(status.value, contains('失敗: 0件'));
  });

  testWidgets('requires confirmation before discarding a failed operation', (tester) async {
    final repository = FakeOutboxStatusRepository();
    addTearDown(repository.dispose);
    await _pumpScreen(tester, repository);

    await tester.tap(find.bySemanticsIdentifier(OutboxLabSemanticIds.discard.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.dialog.value), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.dialogCancel.value));
    await tester.pumpAndSettle();
    expect(repository.discarded, isEmpty);

    await tester.tap(find.bySemanticsIdentifier(OutboxLabSemanticIds.discard.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.dialogConfirm.value));
    await tester.pumpAndSettle();

    expect(repository.discarded, [('user-a', 'failed-1')]);
    expect(find.bySemanticsIdentifier(OutboxLabSemanticIds.failedItem.value), findsNothing);
  });
}

Future<void> _pumpScreen(
  WidgetTester tester,
  FakeOutboxStatusRepository repository, {
  Locale locale = const Locale('en'),
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [outboxStatusRepositoryProvider.overrideWithValue(repository)],
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const OutboxStatusPage(userId: 'user-a'),
      ),
    ),
  );
  await tester.pumpAndSettle();
}
