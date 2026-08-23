import 'package:widgetbook_catalog/src/app.dart';
import 'package:widgetbook_catalog/src/screens/large_list_lab_screen_use_cases.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgetbook/widgetbook.dart';

void main() {
  test('app Screen use case has an app-owned Widgetbook path', () {
    expect(
      _useCaseAt(appScreenCatalogDirectories, const [
        'App Screens',
        'Large List Lab',
        'LargeListLabScreen',
        'Loaded 3,000 records',
      ]),
      isA<WidgetbookUseCase>(),
    );
  });

  test('tabbed list and search has an app-owned Widgetbook path', () {
    expect(
      _useCaseAt(appScreenCatalogDirectories, const [
        'App Screens',
        'List, Tabs and Search',
        'TabbedListSearchScreen',
        'Default',
      ]),
      isA<WidgetbookUseCase>(),
    );
  });

  test('aggregate catalog namespaces Design System component Use Cases', () {
    expect(
      _useCaseAt(aggregateCatalogDirectories, const ['Design System', 'Components', 'IconButton', 'Playground']),
      isA<WidgetbookUseCase>(),
    );
  });

  testWidgets('app Screen use case renders the real Screen with a ProviderScope fixture', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(builder: largeListLabScreenLoadedUseCase),
      ),
    );
    await tester.pump();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.largeListLab.value), findsOneWidget);
    expect(find.text('3000 items'), findsNWidgets(2));
  });

  testWidgets('the single aggregate Widgetbook boots', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: App()));
    await tester.pump();

    expect(find.byType(Widgetbook), findsOneWidget);
    final widgetbook = tester.widget<Widgetbook>(find.byType(Widgetbook));
    final themeAddon = widgetbook.addons!.whereType<MaterialThemeAddon>().single;
    expect(themeAddon.themes.map((theme) => theme.name), orderedEquals(const ['Light', 'Light variant', 'Dark']));
    expect(themeAddon.initialTheme?.name, 'Light variant');
  });

  testWidgets('the root ProviderScope supplies Riverpod to app Screen use cases', (tester) async {
    final useCase = _useCaseAt(appScreenCatalogDirectories, const [
      'App Screens',
      'List, Tabs and Search',
      'TabbedListSearchScreen',
      'Default',
    ]);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(builder: useCase.build),
        ),
      ),
    );
    await tester.pump();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.tabbedListSearch.value), findsOneWidget);
  });
}

WidgetbookUseCase _useCaseAt(Iterable<WidgetbookNode> roots, List<String> path) {
  Iterable<WidgetbookNode> candidates = roots;
  WidgetbookNode? current;
  for (final segment in path) {
    final matches = candidates.where((node) => node.name == segment).toList();
    if (matches.length != 1) {
      throw StateError('Expected one Widgetbook node at ${path.join('/')}; segment "$segment" had ${matches.length}.');
    }
    current = matches.single;
    candidates = current.children ?? const <WidgetbookNode>[];
  }
  if (current is! WidgetbookUseCase) throw StateError('${path.join('/')} is not a Widgetbook use case.');
  return current;
}
