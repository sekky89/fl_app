import 'package:fl_app/app/composition/devtools/api_performance_probe_providers.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/composition/feedback/user_feedback_providers.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/validation_lab_page_controller.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:fl_app/domain/validation/api_performance_probe.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/validation_lab_page.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/feedback_probe_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../support/fake_outbox_repository_handle.dart';

void main() {
  testWidgets('opens from the debug menu without becoming a business menu option', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
        ],
        child: const App(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(LoginSemanticIds.submit.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(MenuSemanticIds.option.value), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.validationLab.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.validationLab.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(MenuSemanticIds.option.value), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('selects a deterministic large profile without activating it immediately', (tester) async {
    final container = ProviderContainer.test();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ValidationLabPage(),
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.validationLab.value), findsOneWidget);
    expect(find.text('2 shelves / 4 products'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.bySemanticsIdentifier(ValidationLabSemanticIds.dataProfile.value),
        matching: find.text('Large'),
      ),
    );
    await tester.pump();

    expect(find.text('100 shelves / 5960 products'), findsOneWidget);
    expect(find.bySemanticsIdentifier(ValidationLabSemanticIds.pending.value), findsOneWidget);
    final state = container.read(validationLabPageControllerProvider);
    expect(state.pendingDataProfile, InventoryDataProfile.large);
    expect(state.activeDataProfile, InventoryDataProfile.small);
    expect(tester.takeException(), isNull);
  });

  testWidgets('selects the strict mock API source and exposes an editable session base URL', (tester) async {
    final container = ProviderContainer.test();
    await tester.pumpWidget(_testApp(container));

    await tester.tap(find.text('Strict mock API'));
    await tester.pump();

    final baseUrl = find.bySemanticsIdentifier(ValidationLabSemanticIds.workflowApiBaseUrl.value);
    expect(baseUrl, findsOneWidget);
    await tester.enterText(baseUrl, 'http://192.0.2.20:8080');

    final state = container.read(validationLabPageControllerProvider);
    expect(state.pendingDataSource, InventoryDataSource.mockApi);
    expect(state.pendingApiBaseUrl, 'http://192.0.2.20:8080');
    expect(state.activeDataSource, InventoryDataSource.fixture);
    expect(find.bySemanticsIdentifier(ValidationLabSemanticIds.pending.value), findsOneWidget);
  });

  testWidgets('selects a typed send failure fixture without activating it immediately', (tester) async {
    final container = ProviderContainer.test();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ValidationLabPage(),
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(ValidationLabSemanticIds.sendOutcome.value), findsOneWidget);
    await tester.tap(find.text('Online success'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pessimistic lock conflict (retryable)').last);
    await tester.pumpAndSettle();

    final state = container.read(validationLabPageControllerProvider);
    expect(state.pendingSendOutcome, SendOutcomeFixture.pessimisticLockConflict);
    expect(state.activeSendOutcome, SendOutcomeFixture.onlineSuccess);
    expect(find.bySemanticsIdentifier(ValidationLabSemanticIds.pending.value), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('exposes feedback probe start, completion, fixture, and elapsed time through Semantics', (tester) async {
    final audio = _RecordingAudio();
    final haptic = _RecordingHaptic();
    final container = ProviderContainer.test(
      overrides: [
        audioFeedbackServiceProvider.overrideWithValue(audio),
        hapticFeedbackServiceProvider.overrideWithValue(haptic),
        feedbackProbeStartDelayProvider.overrideWithValue(const Duration(milliseconds: 32)),
      ],
    );
    await tester.pumpWidget(_testApp(container));
    final run = find.bySemanticsIdentifier(ValidationLabSemanticIds.feedbackRun.value);
    await tester.ensureVisible(run);
    await tester.tap(run);
    await tester.pump();

    var semantics = tester.getSemantics(find.bySemanticsIdentifier(ValidationLabSemanticIds.feedbackStatus.value));
    expect(semantics.value, contains('phase=running'));
    expect(semantics.value, contains('fixture=audioAndHaptic'));

    await tester.pump(const Duration(milliseconds: 40));
    semantics = tester.getSemantics(find.bySemanticsIdentifier(ValidationLabSemanticIds.feedbackStatus.value));
    expect(semantics.value, contains('phase=completed'));
    expect(semantics.value, contains('elapsedMs='));
    expect(audio.calls, 1);
    expect(haptic.calls, 1);
  });

  testWidgets('disposing the Validation Lab before probe start prevents platform feedback', (tester) async {
    final audio = _RecordingAudio();
    final haptic = _RecordingHaptic();
    final container = ProviderContainer.test(
      overrides: [
        audioFeedbackServiceProvider.overrideWithValue(audio),
        hapticFeedbackServiceProvider.overrideWithValue(haptic),
        feedbackProbeStartDelayProvider.overrideWithValue(const Duration(milliseconds: 100)),
      ],
    );
    await tester.pumpWidget(_testApp(container));
    final run = find.bySemanticsIdentifier(ValidationLabSemanticIds.feedbackRun.value);
    await tester.ensureVisible(run);
    await tester.tap(run);
    await tester.pump();

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 120));

    expect(audio.calls, 0);
    expect(haptic.calls, 0);
  });

  testWidgets('exposes feedback failure and elapsed time through Semantics', (tester) async {
    final container = ProviderContainer.test(
      overrides: [
        audioFeedbackServiceProvider.overrideWithValue(_FailingAudio()),
        feedbackProbeStartDelayProvider.overrideWithValue(Duration.zero),
      ],
    );
    await tester.pumpWidget(_testApp(container));
    final run = find.bySemanticsIdentifier(ValidationLabSemanticIds.feedbackRun.value);
    await tester.ensureVisible(run);
    await tester.tap(run);
    await tester.pumpAndSettle();

    final semantics = tester.getSemantics(find.bySemanticsIdentifier(ValidationLabSemanticIds.feedbackStatus.value));
    expect(semantics.value, contains('phase=failed'));
    expect(semantics.value, contains('failure=StateError'));
    expect(semantics.value, contains('elapsedMs='));
  });

  testWidgets('runs the HTTP probe and exposes separated timing values through Semantics', (tester) async {
    final runner = _ImmediateApiProbeRunner();
    final container = ProviderContainer.test(overrides: [apiPerformanceProbeRunnerProvider.overrideWithValue(runner)]);
    await tester.pumpWidget(_testApp(container));
    final run = find.bySemanticsIdentifier(ValidationLabSemanticIds.apiRun.value);
    await tester.ensureVisible(run);
    await tester.tap(run);
    await tester.pumpAndSettle();

    final semantics = tester.getSemantics(find.bySemanticsIdentifier(ValidationLabSemanticIds.apiStatus.value));
    expect(semantics.value, contains('phase=completed'));
    expect(semantics.value, contains('items=5000'));
    expect(semantics.value, contains('asyncWaitMs=7.0'));
    expect(semantics.value, contains('decodeMs=14.0'));
    expect(semantics.value, contains('modelMs=3.0'));
    expect(runner.calls, 1);
  });
}

Widget _testApp(ProviderContainer container) => UncontrolledProviderScope(
  container: container,
  child: const MaterialApp(
    locale: Locale('en'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: ValidationLabPage(),
  ),
);

final class _RecordingAudio implements AudioFeedbackService {
  int calls = 0;

  @override
  Future<void> dispose() async {}

  @override
  Future<void> initialize() async {}

  @override
  Future<void> play(AudioFeedbackCue cue) async => calls++;
}

final class _RecordingHaptic implements HapticFeedbackService {
  int calls = 0;

  @override
  Future<void> perform(HapticFeedbackCue cue) async => calls++;
}

final class _FailingAudio implements AudioFeedbackService {
  @override
  Future<void> dispose() async {}

  @override
  Future<void> initialize() async {}

  @override
  Future<void> play(AudioFeedbackCue cue) => throw StateError('fixture failure');
}

final class _ImmediateApiProbeRunner implements ApiPerformanceProbeRunner {
  int calls = 0;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) async {
    calls++;
    return const ApiPerformanceProbeResult(
      itemCount: 5000,
      responseBodyBytes: 1200000,
      responseTransformInputBytes: 1200000,
      backgroundIsolateExpected: true,
      total: Duration(milliseconds: 25),
      httpTotal: Duration(milliseconds: 22),
      asynchronousWaitApproximation: Duration(milliseconds: 7),
      requestEncode: Duration(milliseconds: 1),
      responseTransform: Duration(milliseconds: 14),
      generatedModelConversionApproximation: Duration(milliseconds: 3),
    );
  }
}
