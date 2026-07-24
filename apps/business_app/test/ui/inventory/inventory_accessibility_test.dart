import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:clock/clock.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/inventory_repository_providers.dart';
import 'package:fl_app/app/providers/inventory_recognition_providers.dart';
import 'package:fl_app/app/providers/app_clock_provider.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/app/providers/user_feedback_providers.dart';
import 'package:fl_app/app/feedback/user_feedback.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_outbox_repository_handle.dart';
import 'package:image_recognition/image_recognition.dart';

void main() {
  for (final localeCase in <({Locale locale, String menu, String shelfTitle, String countTitle})>[
    (locale: const Locale('fr', 'FR'), menu: 'Work menu', shelfTitle: 'Select a shelf', countTitle: 'Count items'),
    (locale: const Locale('ja', 'JP'), menu: '業務メニュー', shelfTitle: '棚を選択', countTitle: '商品をカウント'),
  ]) {
    testWidgets('${localeCase.locale} renders the localized inventory flow with stable identifiers', (tester) async {
      tester.platformDispatcher.localeTestValue = localeCase.locale;
      tester.platformDispatcher.localesTestValue = [localeCase.locale];
      addTearDown(tester.platformDispatcher.clearLocaleTestValue);
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await _pumpApp(tester, inventoryDelay: Duration.zero);
      await _login(tester);

      expect(find.text(localeCase.menu), findsOneWidget);
      expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(MenuAutomationIds.option.value), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.bySemanticsIdentifier(MenuAutomationIds.option.value));
      await tester.pumpAndSettle();

      expect(find.text(localeCase.shelfTitle), findsOneWidget);
      expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryList.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value), findsNWidgets(2));
      expect(tester.takeException(), isNull);

      await tester.tap(find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value).first);
      await tester.pumpAndSettle();

      expect(find.text(localeCase.countTitle), findsOneWidget);
      expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryEdit.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(InventoryAutomationIds.scanOpen.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(InventoryAutomationIds.reviewSubmit.value), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('inventory remains operable at 320px and 3x text with observable loading and validation', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 1000);
    tester.platformDispatcher.localeTestValue = const Locale('en', 'US');
    tester.platformDispatcher.localesTestValue = const [Locale('en', 'US')];
    tester.platformDispatcher.textScaleFactorTestValue = 3;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await _pumpApp(tester, inventoryDelay: const Duration(seconds: 10));
    await _login(tester);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);
    expect(tester.takeException(), isNull);

    final menuOption = find.bySemanticsIdentifier(MenuAutomationIds.option.value);
    await tester.ensureVisible(menuOption);
    _performSemanticsTap(tester, menuOption);
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryList.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(FeedbackAutomationIds.loading.value), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    final shelf = find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value).first;
    await tester.ensureVisible(shelf);
    _performSemanticsTap(tester, shelf);
    await tester.pump();
    await tester.pump();

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryList.value), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryEdit.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(InventoryAutomationIds.scanOpen.value), findsOneWidget);

    final review = find.bySemanticsIdentifier(InventoryAutomationIds.reviewSubmit.value);
    await tester.ensureVisible(review);
    await tester.tap(review);
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(InventoryAutomationIds.editError.value), findsOneWidget);
    expect(find.text('Enter a quantity for every item.'), findsWidgets);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryEdit.value), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('fixture scanner exposes accepted, duplicate, and failure states then releases its session', (
    tester,
  ) async {
    final session = FixtureImageRecognitionSession();
    final capturedResults = <RecognitionResult>[];
    final resultSubscription = session.results.listen(capturedResults.add);
    addTearDown(resultSubscription.cancel);
    final capturedAt = DateTime.utc(2026, 7, 20, 10, 45);
    final audio = _RecordingAudioFeedbackService();
    final haptic = _RecordingHapticFeedbackService();
    await _pumpApp(
      tester,
      inventoryDelay: Duration.zero,
      recognitionSession: session,
      audioFeedback: audio,
      hapticFeedback: haptic,
      clock: Clock.fixed(capturedAt),
    );
    await _login(tester);

    await tester.tap(find.bySemanticsIdentifier(MenuAutomationIds.option.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value).first);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(InventoryAutomationIds.scanOpen.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryScan.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(InventoryAutomationIds.scanViewport.value), findsOneWidget);
    expect(session.state, RecognitionSessionState.running);

    final replay = find.bySemanticsIdentifier(InventoryAutomationIds.scanConfirm.value);
    await tester.tap(replay);
    await tester.pump();
    expect(find.bySemanticsIdentifier(InventoryAutomationIds.scanResult.value), findsOneWidget);
    expect(find.text('The scanned item was added.'), findsOneWidget);
    expect(audio.cues, [AudioFeedbackCue.scanAccepted]);
    expect(haptic.cues, [HapticFeedbackCue.scanAccepted]);
    expect(capturedResults.single.capturedAt, capturedAt);

    await tester.tap(replay);
    await tester.pump();
    expect(find.text('This scan event was already processed.'), findsOneWidget);
    expect(audio.cues, [AudioFeedbackCue.scanAccepted]);
    expect(haptic.cues, [HapticFeedbackCue.scanAccepted]);

    await tester.tap(replay);
    await tester.pump();
    expect(find.bySemanticsIdentifier(InventoryAutomationIds.scanError.value), findsOneWidget);
    expect(audio.cues, [AudioFeedbackCue.scanAccepted, AudioFeedbackCue.error]);
    expect(haptic.cues, [HapticFeedbackCue.scanAccepted, HapticFeedbackCue.error]);

    final released = session.states.firstWhere(
      (state) => state == RecognitionSessionState.stopped || state == RecognitionSessionState.disposed,
    );
    final scanCancel = find.bySemanticsIdentifier(InventoryAutomationIds.scanCancel.value);
    await tester.ensureVisible(scanCancel);
    _performSemanticsTap(tester, scanCancel);
    await tester.pump();
    await tester.pumpAndSettle();
    await released;
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryScan.value), findsNothing);
    expect(session.state, isIn([RecognitionSessionState.stopped, RecognitionSessionState.disposed]));

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

void _performSemanticsTap(WidgetTester tester, Finder finder) {
  final semantics = tester.widget<Semantics>(finder);
  expect(semantics.properties.onTap, isNotNull);
  semantics.properties.onTap!();
}

Future<void> _pumpApp(
  WidgetTester tester, {
  required Duration inventoryDelay,
  FixtureImageRecognitionSession? recognitionSession,
  AudioFeedbackService? audioFeedback,
  HapticFeedbackService? hapticFeedback,
  Clock? clock,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
        outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
        inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: inventoryDelay)),
        if (recognitionSession != null)
          inventoryRecognitionSessionProvider.overrideWith((ref, flowInstanceId) => recognitionSession),
        if (audioFeedback != null) audioFeedbackServiceProvider.overrideWithValue(audioFeedback),
        if (hapticFeedback != null) hapticFeedbackServiceProvider.overrideWithValue(hapticFeedback),
        if (clock != null) appClockProvider.overrideWithValue(clock),
      ],
      child: const App(),
    ),
  );
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

final class _RecordingAudioFeedbackService implements AudioFeedbackService {
  final cues = <AudioFeedbackCue>[];

  @override
  Future<void> initialize() async {}

  @override
  Future<void> play(AudioFeedbackCue cue) async => cues.add(cue);

  @override
  Future<void> dispose() async {}
}

final class _RecordingHapticFeedbackService implements HapticFeedbackService {
  final cues = <HapticFeedbackCue>[];

  @override
  Future<void> perform(HapticFeedbackCue cue) async => cues.add(cue);
}

Future<void> _login(WidgetTester tester) async {
  final login = find.bySemanticsIdentifier(LoginAutomationIds.submit.value);
  expect(login, findsOneWidget);
  await tester.ensureVisible(login);
  await tester.tap(login);
  await tester.pumpAndSettle();
}
