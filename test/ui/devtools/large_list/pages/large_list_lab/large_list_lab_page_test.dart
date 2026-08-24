import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/devtools/large_list/pages/large_list_lab/large_list_lab_page.dart';
import 'package:fl_app/ui/devtools/large_list/pages/large_list_lab/large_list_lab_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../support/fake_outbox_repository_handle.dart';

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
          home: LargeListLabPage(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    final viewModel = container.read(largeListLabPageControllerProvider.notifier);
    viewModel.selectRecordCount(100000);
    final load = viewModel.loadSelected();
    await tester.pump(const Duration(milliseconds: 1));
    await load;
    await tester.pump();

    final count = tester.widget<Semantics>(find.bySemanticsIdentifier(LargeListLabSemanticIds.recordCount.value));
    expect(count.properties.value, '100000 items');
    expect(find.byType(ListTile).evaluate().length, lessThan(100));
    expect(find.byKey(const ValueKey('record-100000')), findsNothing);

    await tester.tap(find.bySemanticsIdentifier(LargeListLabSemanticIds.jumpToEnd.value));
    await tester.pump();

    expect(find.byKey(const ValueKey('record-100000')), findsOneWidget);
    final endReached = tester.widget<Semantics>(find.bySemanticsIdentifier(LargeListLabSemanticIds.endReached.value));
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
    await tester.tap(find.bySemanticsIdentifier(LoginSemanticIds.submit.value));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.largeListLab.value));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.largeListLab.value), findsOneWidget);
  });
}
