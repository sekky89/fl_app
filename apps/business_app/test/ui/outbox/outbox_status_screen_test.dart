import 'dart:async';

import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/outbox/outbox_status_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_outbox_repository_handle.dart';

void main() {
  testWidgets('opens from the debug menu for the authenticated user', (tester) async {
    final repository = _FakeStatusRepository();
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
    await tester.tap(find.bySemanticsIdentifier(LoginAutomationIds.submit.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(MenuAutomationIds.outboxLab.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.outboxLab.value), findsOneWidget);
    expect(repository.watchedUsers, ['fixture-user']);
    expect(find.bySemanticsIdentifier(OutboxLabAutomationIds.pendingCount.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(OutboxLabAutomationIds.failedItem.value), findsOneWidget);
  });

  testWidgets('shows localized observable state and retries a retryable operation', (tester) async {
    final repository = _FakeStatusRepository();
    await _pumpScreen(tester, repository, locale: const Locale('ja'));

    expect(find.text('送信待ち: 2件'), findsOneWidget);
    expect(find.text('失敗: 1件'), findsOneWidget);
    expect(find.text('失敗コード: network.timeout'), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(OutboxLabAutomationIds.retry.value));
    await tester.pumpAndSettle();

    expect(repository.retried, [('user-a', 'failed-1')]);
    expect(find.text('失敗した更新はありません。'), findsOneWidget);
    final status = tester.getSemantics(find.bySemanticsIdentifier(OutboxLabAutomationIds.status.value));
    expect(status.value, contains('送信待ち: 3件'));
    expect(status.value, contains('失敗: 0件'));
  });

  testWidgets('requires confirmation before discarding a failed operation', (tester) async {
    final repository = _FakeStatusRepository();
    await _pumpScreen(tester, repository);

    await tester.tap(find.bySemanticsIdentifier(OutboxLabAutomationIds.discard.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(FeedbackAutomationIds.dialog.value), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(FeedbackAutomationIds.dialogCancel.value));
    await tester.pumpAndSettle();
    expect(repository.discarded, isEmpty);

    await tester.tap(find.bySemanticsIdentifier(OutboxLabAutomationIds.discard.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(FeedbackAutomationIds.dialogConfirm.value));
    await tester.pumpAndSettle();

    expect(repository.discarded, [('user-a', 'failed-1')]);
    expect(find.bySemanticsIdentifier(OutboxLabAutomationIds.failedItem.value), findsNothing);
  });
}

Future<void> _pumpScreen(
  WidgetTester tester,
  _FakeStatusRepository repository, {
  Locale locale = const Locale('en'),
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [outboxStatusRepositoryProvider.overrideWithValue(repository)],
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const OutboxStatusScreen(userId: 'user-a'),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

final class _FakeStatusRepository implements OutboxStatusRepository {
  final _controller = StreamController<OutboxQueueStatus>.broadcast(sync: true);
  var status = const OutboxQueueStatus(pendingCount: 2, failedCount: 1, isSynchronizing: false);
  var failed = <FailedOutboxOperation>[
    FailedOutboxOperation(
      operationId: 'failed-1',
      type: 'inventory.submit',
      attempts: 5,
      createdAt: DateTime.utc(2026),
      classification: OutboxFailureClassification.retryExhausted,
      failureKind: OutboxFailureKind.transientExhausted,
      canRetry: true,
      failureCode: 'network.timeout',
    ),
  ];
  final watchedUsers = <String>[];
  final retried = <(String, String)>[];
  final discarded = <(String, String)>[];

  void _emit() => _controller.add(status);

  @override
  Stream<OutboxQueueStatus> watchStatus(String userId) async* {
    watchedUsers.add(userId);
    yield status;
    yield* _controller.stream;
  }

  @override
  Future<List<FailedOutboxOperation>> loadFailed({required String userId, int? limit}) async =>
      List.unmodifiable(failed);

  @override
  Future<void> retryFailed({required String userId, required String operationId}) async {
    retried.add((userId, operationId));
    failed = [];
    status = const OutboxQueueStatus(pendingCount: 3, failedCount: 0, isSynchronizing: false);
    _emit();
  }

  @override
  Future<void> discardFailed({required String userId, required String operationId}) async {
    discarded.add((userId, operationId));
    failed = [];
    status = const OutboxQueueStatus(pendingCount: 2, failedCount: 0, isSynchronizing: false);
    _emit();
  }
}
