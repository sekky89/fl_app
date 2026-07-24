import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/ui/large_list_lab/large_list_lab_screen.dart';
import 'package:fl_app/ui/large_list_lab/view_models/large_list_lab_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_outbox_repository_handle.dart';

void main() {
  testWidgets('100000 records remain virtualized and the last record is observable', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: LargeListLabScreen(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    final viewModel = container.read(largeListLabViewModelProvider.notifier);
    viewModel.selectRecordCount(100000);
    final load = viewModel.loadSelected();
    await tester.pump(const Duration(milliseconds: 1));
    await load;
    await tester.pump();

    final count = tester.widget<Semantics>(find.bySemanticsIdentifier(LargeListLabAutomationIds.recordCount.value));
    expect(count.properties.value, '100000 items');
    expect(find.byType(ListTile).evaluate().length, lessThan(100));
    expect(find.byKey(const ValueKey('record-100000')), findsNothing);

    await tester.tap(find.bySemanticsIdentifier(LargeListLabAutomationIds.jumpToEnd.value));
    await tester.pump();

    expect(find.byKey(const ValueKey('record-100000')), findsOneWidget);
    final endReached = tester.widget<Semantics>(find.bySemanticsIdentifier(LargeListLabAutomationIds.endReached.value));
    expect(endReached.properties.value, 'Last record reached');
    expect(find.byType(ListTile).evaluate().length, lessThan(100));
  });

  testWidgets('menu exposes a debug route to the large list lab', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          splashDelayProvider.overrideWithValue(Duration.zero),
          outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(LoginAutomationIds.submit.value));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsIdentifier(MenuAutomationIds.largeListLab.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.largeListLab.value), findsOneWidget);
  });
}
