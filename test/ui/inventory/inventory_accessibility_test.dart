import 'package:clock/clock.dart';
import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:fl_app/app/composition/core/app_clock_provider.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_recognition_providers.dart';
import 'package:fl_app/app/composition/feedback/user_feedback_providers.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_recognition/image_recognition.dart';

import '../../support/business_app_test_harness.dart';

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
      await loginBusinessApp(tester);

      expect(find.text(localeCase.menu), findsOneWidget);
      expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(MenuSemanticIds.option.value), findsOneWidget);
      expect(tester.takeException(), isNull);

      await openFirstWorkflow(tester);

      expect(find.text(localeCase.shelfTitle), findsOneWidget);
      expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(InventorySemanticIds.listItem.value), findsNWidgets(2));
      expect(tester.takeException(), isNull);

      await openFirstInventoryItem(tester);

      expect(find.text(localeCase.countTitle), findsOneWidget);
      expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryEdit.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(InventorySemanticIds.scanOpen.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(InventorySemanticIds.reviewSubmit.value), findsOneWidget);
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
    await loginBusinessApp(tester);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
    expect(tester.takeException(), isNull);

    final menuOption = find.bySemanticsIdentifier(MenuSemanticIds.option.value);
    await tester.ensureVisible(menuOption);
    _performSemanticsTap(tester, menuOption);
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.loading.value), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    final shelf = find.bySemanticsIdentifier(InventorySemanticIds.listItem.value).first;
    await tester.ensureVisible(shelf);
    _performSemanticsTap(tester, shelf);
    await tester.pump();
    await tester.pump();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryEdit.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(InventorySemanticIds.scanOpen.value), findsOneWidget);

    final review = find.bySemanticsIdentifier(InventorySemanticIds.reviewSubmit.value);
    await tester.ensureVisible(review);
    await tester.tap(review);
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(InventorySemanticIds.editError.value), findsOneWidget);
    expect(find.text('Enter a quantity for every item.'), findsWidgets);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryEdit.value), findsOneWidget);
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
    await loginBusinessApp(tester);

    await openFirstWorkflow(tester);
    await openFirstInventoryItem(tester);
    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.scanOpen.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryScan.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(InventorySemanticIds.scanViewport.value), findsOneWidget);
    expect(session.state, RecognitionSessionState.running);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(session.state, RecognitionSessionState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(session.state, RecognitionSessionState.running);

    final replay = find.bySemanticsIdentifier(InventorySemanticIds.scanConfirm.value);
    await tester.tap(replay);
    await tester.pump();
    expect(find.bySemanticsIdentifier(InventorySemanticIds.scanResult.value), findsOneWidget);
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
    expect(find.bySemanticsIdentifier(InventorySemanticIds.scanError.value), findsOneWidget);
    expect(audio.cues, [AudioFeedbackCue.scanAccepted, AudioFeedbackCue.error]);
    expect(haptic.cues, [HapticFeedbackCue.scanAccepted, HapticFeedbackCue.error]);

    final released = session.states.firstWhere(
      (state) => state == RecognitionSessionState.stopped || state == RecognitionSessionState.disposed,
    );
    final scanCancel = find.bySemanticsIdentifier(InventorySemanticIds.scanCancel.value);
    await tester.ensureVisible(scanCancel);
    _performSemanticsTap(tester, scanCancel);
    await tester.pump();
    await tester.pumpAndSettle();
    await released;
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryScan.value), findsNothing);
    expect(session.state, isIn([RecognitionSessionState.stopped, RecognitionSessionState.disposed]));

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Discard your changes?'), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.dialogConfirm.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryEdit.value), findsNothing);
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
  await pumpBusinessApp(
    tester,
    overrides: [
      inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: inventoryDelay)),
      if (recognitionSession != null)
        inventoryRecognitionSessionProvider.overrideWith((ref, flowInstanceId) => recognitionSession),
      if (audioFeedback != null) audioFeedbackServiceProvider.overrideWithValue(audioFeedback),
      if (hapticFeedback != null) hapticFeedbackServiceProvider.overrideWithValue(hapticFeedback),
      if (clock != null) appClockProvider.overrideWithValue(clock),
    ],
  );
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
