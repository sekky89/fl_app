import 'package:fl_app/app/outbox/outbox_storage_recovery_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/ui/outbox/outbox_storage_recovery_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('corrupt state warns about loss and requires explicit reset confirmation', (tester) async {
    var retryCalls = 0;
    var resetCalls = 0;
    await tester.pumpWidget(
      _app(
        OutboxStorageRecoveryScreen(
          state: const OutboxStorageRecoveryState(
            phase: OutboxStorageRecoveryPhase.recoveryRequired,
            failure: OutboxStorageRecoveryFailure.corrupt,
          ),
          onRetry: () async {
            retryCalls++;
          },
          onResetConfirmed: () async {
            resetCalls++;
          },
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.outboxStorageRecovery.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.status.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.retry.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.reset.value), findsOneWidget);
    final screen = tester.widget<Semantics>(
      find.bySemanticsIdentifier(ScreenAutomationIds.outboxStorageRecovery.value),
    );
    expect(screen.properties.value, 'Unsent data could not be read');

    await tester.tap(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.retry.value));
    await tester.pump();
    expect(retryCalls, 1);

    await tester.tap(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.reset.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.resetDialog.value), findsOneWidget);
    expect(find.textContaining('never deleted or sent automatically'), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.resetCancel.value));
    await tester.pumpAndSettle();
    expect(resetCalls, 0);

    await tester.tap(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.reset.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.resetConfirm.value));
    await tester.pumpAndSettle();
    expect(resetCalls, 1);
  });

  testWidgets('temporary unavailable state offers retry without destructive reset', (tester) async {
    await tester.pumpWidget(
      _app(
        OutboxStorageRecoveryScreen(
          state: const OutboxStorageRecoveryState(
            phase: OutboxStorageRecoveryPhase.recoveryRequired,
            failure: OutboxStorageRecoveryFailure.unavailable,
          ),
          onRetry: () async {},
          onResetConfirmed: () async {},
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.retry.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.reset.value), findsNothing);
    expect(
      find.text('Device storage is temporarily unavailable. Retry later without discarding the data.'),
      findsOneWidget,
    );
  });

  testWidgets('resetting state is automation-observable and disables actions', (tester) async {
    await tester.pumpWidget(
      _app(
        OutboxStorageRecoveryScreen(
          state: const OutboxStorageRecoveryState(
            phase: OutboxStorageRecoveryPhase.resetting,
            failure: OutboxStorageRecoveryFailure.corrupt,
          ),
          onRetry: () async {},
          onResetConfirmed: () async {},
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.loading.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.retry.value), findsNothing);
    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.reset.value), findsNothing);
  });

  testWidgets('recovery actions remain reachable in a short viewport', (tester) async {
    tester.view.physicalSize = const Size(320, 360);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _app(
        OutboxStorageRecoveryScreen(
          state: const OutboxStorageRecoveryState(
            phase: OutboxStorageRecoveryPhase.recoveryRequired,
            failure: OutboxStorageRecoveryFailure.corrupt,
          ),
          onRetry: () async {},
          onResetConfirmed: () async {},
        ),
      ),
    );

    final reset = find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.reset.value);
    await tester.ensureVisible(reset);
    await tester.tap(reset);
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(OutboxStorageRecoveryAutomationIds.resetDialog.value), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Widget _app(Widget home) => MaterialApp(
  locale: const Locale('en', 'US'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);
