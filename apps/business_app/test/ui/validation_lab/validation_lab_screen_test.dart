import 'package:design_system/design_system.dart';
import 'package:fl_app/app.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/validation_lab/validation_lab_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('opens from the debug menu without becoming a business menu option', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero))],
        child: const App(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.bySemanticsIdentifier(LoginAutomationIds.submit.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(MenuAutomationIds.option.value), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(MenuAutomationIds.validationLab.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.validationLab.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(MenuAutomationIds.option.value), findsNothing);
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
          home: ValidationLabScreen(),
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.validationLab.value), findsOneWidget);
    expect(find.text('2 shelves / 4 products'), findsOneWidget);

    await tester.tap(find.text('Large'));
    await tester.pump();

    expect(find.text('100 shelves / 5960 products'), findsOneWidget);
    expect(find.bySemanticsIdentifier(ValidationLabAutomationIds.pending.value), findsOneWidget);
    final state = container.read(validationLabControllerProvider);
    expect(state.pendingDataProfile, InventoryDataProfile.large);
    expect(state.activeDataProfile, InventoryDataProfile.small);
    expect(tester.takeException(), isNull);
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
          home: ValidationLabScreen(),
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(ValidationLabAutomationIds.sendOutcome.value), findsOneWidget);
    await tester.tap(find.text('Online success'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pessimistic lock conflict (retryable)').last);
    await tester.pumpAndSettle();

    final state = container.read(validationLabControllerProvider);
    expect(state.pendingSendOutcome, SendOutcomeFixture.pessimisticLockConflict);
    expect(state.activeSendOutcome, SendOutcomeFixture.onlineSuccess);
    expect(find.bySemanticsIdentifier(ValidationLabAutomationIds.pending.value), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
