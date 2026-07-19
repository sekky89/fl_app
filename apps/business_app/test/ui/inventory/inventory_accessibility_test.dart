import 'package:design_system/design_system.dart';
import 'package:fl_app/app.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_recognition_controller.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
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
    expect(find.text('Enter a quantity for every item.'), findsOneWidget);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryEdit.value), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('fixture scanner exposes accepted, duplicate, and failure states then releases its session', (
    tester,
  ) async {
    final session = FixtureImageRecognitionSession();
    await _pumpApp(tester, inventoryDelay: Duration.zero, recognitionSession: session);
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

    await tester.tap(replay);
    await tester.pump();
    expect(find.text('This scan event was already processed.'), findsOneWidget);

    await tester.tap(replay);
    await tester.pump();
    expect(find.bySemanticsIdentifier(InventoryAutomationIds.scanError.value), findsOneWidget);

    _performSemanticsTap(tester, find.bySemanticsIdentifier(InventoryAutomationIds.scanCancel.value));
    await tester.pumpAndSettle();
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
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
        inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: inventoryDelay)),
        if (recognitionSession != null)
          inventoryRecognitionSessionProvider.overrideWith((ref, flowInstanceId) => recognitionSession),
      ],
      child: const App(),
    ),
  );
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> _login(WidgetTester tester) async {
  final login = find.bySemanticsIdentifier(LoginAutomationIds.submit.value);
  expect(login, findsOneWidget);
  await tester.ensureVisible(login);
  await tester.tap(login);
  await tester.pumpAndSettle();
}
