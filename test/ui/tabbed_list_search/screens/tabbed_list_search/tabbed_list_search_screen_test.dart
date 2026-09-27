import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/tabbed_list_search/screens/tabbed_list_search/tabbed_list_search_screen.dart';
import 'package:fl_app/ui/tabbed_list_search/screens/tabbed_list_search/tabbed_list_search_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders the app-owned screen and delegates interactions to its ViewModel', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TabbedListSearchScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.tabbedListSearch.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(TabbedListSearchSemanticIds.search.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(TabbedListSearchSemanticIds.reset.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(TabbedListSearchSemanticIds.apply.value), findsOneWidget);

    await tester.enterText(find.byType(TextField), '  bolts  ');
    await tester.tap(find.byKey(const ValueKey('tabbed-list-search.filter.archived')));
    await tester.tap(find.text('Assigned'));
    await tester.tap(find.bySemanticsIdentifier(TabbedListSearchSemanticIds.apply.value));
    await tester.pump();

    var state = container.read(tabbedListSearchScreenControllerProvider);
    expect(state.selectedTab, TabbedListSearchTab.assigned);
    expect(state.selectedFilter, TabbedListSearchFilter.archived);
    expect(state.appliedFilter, TabbedListSearchFilter.archived);
    expect(state.appliedQuery, 'bolts');

    await tester.tap(find.bySemanticsIdentifier(TabbedListSearchSemanticIds.reset.value));
    await tester.pump();

    state = container.read(tabbedListSearchScreenControllerProvider);
    expect(state.selectedTab, TabbedListSearchTab.assigned);
    expect(state.selectedFilter, TabbedListSearchFilter.all);
    expect(state.query, isEmpty);
    expect(state.appliedQuery, isEmpty);
    expect(tester.widget<TextField>(find.byType(TextField)).controller?.text, isEmpty);
  });

  testWidgets('renders localized Japanese labels', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          locale: Locale('ja'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TabbedListSearchScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('項目一覧'), findsOneWidget);
    expect(find.text('条件をリセット'), findsOneWidget);
    expect(find.text('検索条件を適用'), findsOneWidget);
  });

  testWidgets('light variant theme controls the Material button shape', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: ds.AppTheme.lightVariant(),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const TabbedListSearchScreen(),
        ),
      ),
    );
    await tester.pump();

    final reset = find.descendant(
      of: find.bySemanticsIdentifier(TabbedListSearchSemanticIds.reset.value),
      matching: find.byType(FilledButton),
    );
    final apply = find.descendant(
      of: find.bySemanticsIdentifier(TabbedListSearchSemanticIds.apply.value),
      matching: find.byType(FilledButton),
    );
    expect(reset, findsOneWidget);
    expect(apply, findsOneWidget);

    for (final finder in [reset, apply]) {
      final button = tester.widget<FilledButton>(finder);
      final context = tester.element(finder);
      final style = button.defaultStyleOf(context).merge(Theme.of(context).filledButtonTheme.style).merge(button.style);
      expect(style.shape?.resolve(const {}), isA<StadiumBorder>());
    }
  });
}
