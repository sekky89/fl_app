import 'package:design_system/design_system.dart';
import 'package:design_system/widgetbook.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgetbook/widgetbook.dart';

void main() {
  final useCases = _useCases(designSystemCatalogDirectories).toList();
  const materialCases = <_MaterialCatalogCase>[
    _MaterialCatalogCase('overview', 'MaterialComponentsCatalogPage', ['categories']),
    _MaterialCatalogCase('actions', 'MaterialActionsCatalogPage', ['buttons', 'icon-buttons', 'fabs']),
    _MaterialCatalogCase('selection-input', 'MaterialSelectionInputCatalogPage', [
      'binary',
      'radio',
      'sliders',
      'segmented',
      'chips',
      'text-fields',
      'dropdown-search',
      'pickers',
    ]),
    _MaterialCatalogCase('navigation', 'MaterialNavigationCatalogPage', [
      'app-bars',
      'navigation-bar',
      'tabs',
      'rail',
      'drawer',
      'bottom-app-bar',
    ]),
    _MaterialCatalogCase('content-data', 'MaterialContentDataCatalogPage', [
      'cards',
      'list-tiles',
      'expansion',
      'table',
      'paginated-table',
      'stepper',
      'carousel',
      'content',
    ]),
    _MaterialCatalogCase('feedback', 'MaterialFeedbackCatalogPage', [
      'dialogs',
      'bottom-sheets',
      'snackbars',
      'banner',
      'menus',
      'progress',
    ]),
    _MaterialCatalogCase('utility', 'MaterialUtilityCatalogPage', ['refresh', 'reorderable', 'selection', 'ink']),
  ];
  const screenPatterns = <(String, String)>[
    ('List and search', 'list'),
    ('List, tabs and search', 'tabbed-list'),
    ('Details', 'details'),
    ('Form', 'form'),
  ];

  test('generated catalog contains every integrated design-system component', () {
    expect(
      _components(designSystemCatalogDirectories).toSet(),
      containsAll(<String>{
        'AppBlockingOverlay',
        'AppButton',
        'AppConfirmDialog',
        'AppIconButton',
        'AppProgressIndicator',
        'AppLoadingIndicator',
        'AppStateCard',
        'BottomSheetCatalogLauncher',
        'ColorPaletteCatalogSpecimen',
        for (final materialCase in materialCases) materialCase.component,
        'MaterialScreenPatternsCatalog',
        'SnackbarCatalogLauncher',
        'TokenScaleCatalogSpecimen',
        'TypographyCatalogSpecimen',
      }),
    );
  });

  test('generated catalog contains every Material category path', () {
    for (final materialCase in materialCases) {
      expect(_useCaseAt(designSystemCatalogDirectories, materialCase.widgetbookPath), isA<WidgetbookUseCase>());
    }
  });

  test('generated catalog contains every Material screen pattern', () {
    for (final (name, _) in screenPatterns) {
      expect(
        _useCaseAt(designSystemCatalogDirectories, ['Material', 'patterns', 'MaterialScreenPatternsCatalog', name]),
        isA<WidgetbookUseCase>(),
      );
    }
  });

  for (final (name, id) in screenPatterns) {
    for (final locale in const [Locale('en'), Locale('ja')]) {
      for (final brightness in Brightness.values) {
        testWidgets('$name screen renders in ${locale.languageCode} ${brightness.name}', (tester) async {
          await tester.binding.setSurfaceSize(const Size(390, 844));
          addTearDown(() => tester.binding.setSurfaceSize(null));
          final useCase = _useCaseAt(designSystemCatalogDirectories, [
            'Material',
            'patterns',
            'MaterialScreenPatternsCatalog',
            name,
          ]);
          await tester.pumpWidget(
            _UseCaseHost(
              useCase: useCase,
              locale: locale,
              textScaler: const TextScaler.linear(3),
              theme: brightness == Brightness.light ? AppTheme.light() : AppTheme.dark(),
            ),
          );

          final scroll = find.byKey(ValueKey<String>('material.patterns.$id.scroll'));
          final scrollable = tester.state<ScrollableState>(
            find.descendant(of: scroll, matching: find.byType(Scrollable)).first,
          );
          final end = find.byKey(ValueKey<String>('material.patterns.$id.end'));
          for (var attempt = 0; end.evaluate().isEmpty; attempt += 1) {
            expect(attempt, lessThan(400), reason: 'end was never built');
            final position = scrollable.position;
            final nextOffset = (position.pixels + 600).clamp(position.minScrollExtent, position.maxScrollExtent);
            expect(nextOffset, greaterThan(position.pixels));
            position.jumpTo(nextOffset);
            await tester.pump();
          }
          await Scrollable.ensureVisible(tester.element(end));
          await tester.pump();

          expect(tester.takeException(), isNull, reason: '$name ${locale.languageCode} ${brightness.name}');
        });
      }
    }
  }

  testWidgets('list pattern keeps the same plain tree across themes', (tester) async {
    final useCase = _useCaseAt(designSystemCatalogDirectories, [
      'Material',
      'patterns',
      'MaterialScreenPatternsCatalog',
      'List and search',
    ]);

    for (final theme in [AppTheme.light(), AppTheme.dark(), AppTheme.lightVariant()]) {
      await tester.pumpWidget(_UseCaseHost(useCase: useCase, theme: theme));
      await tester.pump();

      expect(find.byType(Card), findsNothing);
      expect(find.byType(ListTile), findsNWidgets(3));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('tabbed list uses a fixed two-tier action panel', (tester) async {
    final useCase = _useCaseAt(designSystemCatalogDirectories, [
      'Material',
      'patterns',
      'MaterialScreenPatternsCatalog',
      'List, tabs and search',
    ]);

    await tester.pumpWidget(_UseCaseHost(useCase: useCase, theme: AppTheme.lightVariant()));
    await tester.pump();

    expect(find.byType(FloatingActionButton), findsNothing);
    expect(find.byType(NavigationBar), findsNothing);
    final appBars = tester.widgetList<SliverAppBar>(find.byType(SliverAppBar));
    final titleAppBar = appBars.first;
    expect(titleAppBar.centerTitle, isNull);
    expect(titleAppBar.toolbarHeight, 40);
    expect(Theme.of(tester.element(find.byType(SliverAppBar).first)).appBarTheme.toolbarHeight, 40);
    expect(titleAppBar.titleSpacing, 0);
    expect(titleAppBar.title, isA<AppBarTitle>());
    final titlePadding = tester.widget<Padding>(
      find.descendant(of: find.byType(AppBarTitle), matching: find.byType(Padding)),
    );
    expect(titlePadding.padding, const EdgeInsets.only(bottom: 2));
    expect(Theme.of(tester.element(find.byType(SliverAppBar).first)).appBarTheme.centerTitle, isFalse);
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    final searchLeading = tester.widget<Padding>(
      find.byKey(const ValueKey<String>('material.patterns.search.leading')),
    );
    expect(searchLeading.padding, const EdgeInsets.only(left: 8));
    final backButton = tester.widget<IconButton>(find.widgetWithIcon(IconButton, Icons.arrow_back));
    expect(backButton.iconSize, 24);
    expect(backButton.padding, EdgeInsets.zero);
    expect(backButton.constraints, const BoxConstraints.tightFor(width: 24, height: 24));
    expect(tester.getSize(find.widgetWithIcon(IconButton, Icons.arrow_back)), const Size.square(24));
    expect(
      tester.getTopLeft(find.widgetWithIcon(IconButton, Icons.arrow_back)).dx -
          tester.getTopLeft(find.byKey(const ValueKey<String>('material.patterns.tabbed-list.scroll'))).dx,
      16,
    );
    expect(
      tester.getTopLeft(find.text('Items')).dx -
          tester.getTopRight(find.widgetWithIcon(IconButton, Icons.arrow_back)).dx,
      8,
    );
    expect(find.byType(Badge), findsNothing);
    final firstProgress = find.byKey(const ValueKey<String>('material.patterns.tabbed-list.progress.0'));
    expect(firstProgress, findsOneWidget);
    expect(find.descendant(of: firstProgress, matching: find.byType(CircularProgressIndicator)), findsOneWidget);
    expect(
      tester
          .widget<CircularProgressIndicator>(
            find.descendant(of: firstProgress, matching: find.byType(CircularProgressIndicator)),
          )
          .value,
      0.2,
    );
    expect(
      tester
          .widget<CircularProgressIndicator>(
            find.descendant(of: firstProgress, matching: find.byType(CircularProgressIndicator)),
          )
          .strokeWidth,
      isNull,
    );
    final progressTheme = Theme.of(tester.element(firstProgress)).progressIndicatorTheme;
    expect(progressTheme.strokeWidth, 5);
    expect(
      progressTheme.circularTrackColor,
      Theme.of(tester.element(firstProgress)).colorScheme.onSurface.withValues(alpha: 0.12),
    );
    expect(progressTheme.strokeCap, StrokeCap.round);
    expect(find.descendant(of: firstProgress, matching: find.text('20%')), findsOneWidget);
    final progressText = tester.widget<Text>(find.descendant(of: firstProgress, matching: find.byType(Text)));
    final progressTextSpans = (progressText.textSpan! as TextSpan).children!;
    expect(progressText.style?.fontSize, 13);
    expect(progressText.style?.fontWeight, FontWeight.w700);
    expect((progressTextSpans.first as TextSpan).text, '20');
    expect((progressTextSpans.last as TextSpan).text, '%');
    expect((progressTextSpans.last as TextSpan).style?.fontSize, 8);
    expect((progressTextSpans.last as TextSpan).style?.fontWeight, FontWeight.w400);
    final tabAppBar = appBars.last;
    expect(tabAppBar.backgroundColor, Theme.of(tester.element(find.byType(SliverAppBar).last)).scaffoldBackgroundColor);
    expect(tabAppBar.surfaceTintColor, isNull);
    expect(
      Theme.of(tester.element(find.byType(SliverAppBar).last)).appBarTheme.backgroundColor,
      Theme.of(tester.element(find.byType(SliverAppBar).last)).colorScheme.surfaceContainer,
    );
    final panel = find.byKey(const ValueKey<String>('material.patterns.tabbed-list.actions'));
    expect(panel, findsOneWidget);
    final panelDecoration = tester.widget<DecoratedBox>(panel).decoration as BoxDecoration;
    final panelGradient = panelDecoration.gradient! as LinearGradient;
    final panelSurface = Theme.of(tester.element(panel)).colorScheme.surfaceContainerLowest;
    expect(panelGradient.colors.first, panelSurface.withValues(alpha: 0));
    expect(panelGradient.colors.last, panelSurface);
    expect(find.descendant(of: panel, matching: find.byType(OutlinedButton)), findsNothing);
    expect(find.descendant(of: panel, matching: find.byType(FilledButton)), findsNWidgets(2));
    expect(find.ancestor(of: find.text('Reset filters'), matching: find.byType(FilledButton)), findsOneWidget);
    expect(find.text('Reset filters'), findsOneWidget);
    expect(find.text('Apply filters'), findsOneWidget);

    final scroll = find.byKey(const ValueKey<String>('material.patterns.tabbed-list.scroll'));
    final scrollable = tester.state<ScrollableState>(
      find.descendant(of: scroll, matching: find.byType(Scrollable)).first,
    );
    final end = find.byKey(const ValueKey<String>('material.patterns.tabbed-list.end'));
    for (var attempt = 0; end.evaluate().isEmpty; attempt += 1) {
      expect(attempt, lessThan(400), reason: 'end was never built');
      final position = scrollable.position;
      position.jumpTo((position.pixels + 600).clamp(position.minScrollExtent, position.maxScrollExtent));
      await tester.pump();
    }
    await Scrollable.ensureVisible(tester.element(end));
    await tester.pump();

    expect(tester.getBottomRight(end).dy, lessThanOrEqualTo(tester.getTopLeft(panel).dy));
    expect(tester.takeException(), isNull);
  });

  for (final (index, useCase) in useCases.indexed) {
    testWidgets('$index ${useCase.name} renders on a phone with large text', (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(_UseCaseHost(useCase: useCase, textScaler: const TextScaler.linear(2)));
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Widgetbook boots without a composition exception', (tester) async {
    await tester.pumpWidget(const DesignSystemCatalogApp());
    await tester.pump();

    expect(find.byType(Widgetbook), findsOneWidget);
    final widgetbook = tester.widget<Widgetbook>(find.byType(Widgetbook));
    final localizationAddon = widgetbook.addons!.whereType<LocalizationAddon>().single;
    final themeAddon = widgetbook.addons!.whereType<MaterialThemeAddon>().single;
    expect(localizationAddon.initialLocale, const Locale('ja'));
    expect(themeAddon.themes.map((theme) => theme.name), ['Light', 'Light variant', 'Dark']);
    expect(themeAddon.initialTheme?.name, 'Light variant');
    expect(tester.takeException(), isNull);
  });

  for (final materialCase in materialCases) {
    testWidgets('${materialCase.id} renders every section with large text', (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final useCase = _useCaseAt(designSystemCatalogDirectories, materialCase.widgetbookPath);
      await tester.pumpWidget(_UseCaseHost(useCase: useCase, textScaler: const TextScaler.linear(3)));

      final page = find.byKey(ValueKey<String>('material.${materialCase.id}.scroll'));
      final scrollableFinder = find.descendant(of: page, matching: find.byType(Scrollable)).first;
      final scrollable = tester.state<ScrollableState>(scrollableFinder);

      Future<void> reveal(Finder target) async {
        for (var attempt = 0; target.evaluate().isEmpty; attempt += 1) {
          expect(attempt, lessThan(100), reason: 'target was never built');
          final position = scrollable.position;
          final nextOffset = (position.pixels + 300).clamp(position.minScrollExtent, position.maxScrollExtent);
          expect(
            nextOffset,
            greaterThan(position.pixels),
            reason: 'target was not found before the end of the catalog',
          );
          position.jumpTo(nextOffset);
          await tester.pump();
        }
        await Scrollable.ensureVisible(tester.element(target));
        await tester.pump();
      }

      for (final section in materialCase.sections) {
        await reveal(find.byKey(ValueKey<String>('material.${materialCase.id}.$section')));
        expect(tester.takeException(), isNull, reason: 'section ${materialCase.id}.$section');
      }

      await reveal(find.byKey(ValueKey<String>('material.${materialCase.id}.end')));
      expect(tester.takeException(), isNull, reason: 'end of ${materialCase.id}');
    });
  }

  testWidgets('paginated data table has a finite width in its scroller', (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final useCase = _useCaseAt(designSystemCatalogDirectories, materialCases[4].widgetbookPath);
    await tester.pumpWidget(_UseCaseHost(useCase: useCase));

    final page = find.byKey(const ValueKey<String>('material.content-data.scroll'));
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey<String>('material.content-data.paginated-table')),
      300,
      scrollable: find.descendant(of: page, matching: find.byType(Scrollable)).first,
    );
    await tester.pump();

    expect(find.byType(PaginatedDataTable), findsOneWidget);
    expect(tester.getSize(find.byType(PaginatedDataTable)).width.isFinite, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Material selection controls are interactive', (tester) async {
    final useCase = _useCaseAt(designSystemCatalogDirectories, materialCases[2].widgetbookPath);
    await tester.pumpWidget(_UseCaseHost(useCase: useCase));

    await tester.tap(find.byKey(const ValueKey<String>('material.selection.switch')));
    await tester.pump();

    final switchWidget = tester.widget<Switch>(find.byKey(const ValueKey<String>('material.selection.switch')));
    expect(switchWidget.value, isFalse);
    expect(tester.takeException(), isNull);
  });

  for (final interaction in <(String, String, String)>[
    ('Destructive confirmation', 'Open confirmation', 'Discard changes?'),
    ('Live region message', 'Show snackbar', 'The changes were saved.'),
    ('Safe-area sheet', 'Open bottom sheet', 'Sheet content'),
  ]) {
    testWidgets('${interaction.$1} launcher opens its feedback surface', (tester) async {
      final useCase = useCases.singleWhere((candidate) => candidate.name == interaction.$1);
      await tester.pumpWidget(_UseCaseHost(useCase: useCase));

      await tester.tap(find.text(interaction.$2));
      await tester.pumpAndSettle();

      expect(find.text(interaction.$3), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}

class _MaterialCatalogCase {
  const _MaterialCatalogCase(this.id, this.component, this.sections);

  final String id;
  final String component;
  final List<String> sections;

  List<String> get widgetbookPath => <String>['Material', 'components', component, 'Overview'];
}

WidgetbookUseCase _useCaseAt(Iterable<WidgetbookNode> roots, List<String> path) {
  Iterable<WidgetbookNode> candidates = roots;
  WidgetbookNode? current;
  for (final segment in path) {
    final matches = candidates.where((node) => node.name == segment).toList();
    if (matches.length != 1) {
      throw StateError(
        'Expected one Widgetbook node at ${path.join('/')}; '
        'segment "$segment" had ${matches.length} matches.',
      );
    }
    current = matches.single;
    candidates = current.children ?? const <WidgetbookNode>[];
  }
  if (current is! WidgetbookUseCase) {
    throw StateError('${path.join('/')} is not a Widgetbook use case.');
  }
  return current;
}

Iterable<WidgetbookUseCase> _useCases(Iterable<WidgetbookNode> nodes) sync* {
  for (final node in nodes) {
    if (node is WidgetbookUseCase) yield node;
    final children = node.children;
    if (children != null) yield* _useCases(children);
  }
}

Iterable<String> _components(Iterable<WidgetbookNode> nodes) sync* {
  for (final node in nodes) {
    if (node is WidgetbookComponent) yield node.name;
    final children = node.children;
    if (children != null) yield* _components(children);
  }
}

class _UseCaseHost extends StatefulWidget {
  const _UseCaseHost({
    required this.useCase,
    this.locale = const Locale('en'),
    this.textScaler = TextScaler.noScaling,
    this.theme,
  });

  final WidgetbookUseCase useCase;
  final Locale locale;
  final TextScaler textScaler;
  final ThemeData? theme;

  @override
  State<_UseCaseHost> createState() => _UseCaseHostState();
}

class _UseCaseHostState extends State<_UseCaseHost> {
  late final WidgetbookState _widgetbookState;

  @override
  void initState() {
    super.initState();
    _widgetbookState = WidgetbookState(
      queryParams: const {},
      root: WidgetbookRoot(children: const []),
    );
  }

  @override
  void dispose() {
    _widgetbookState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => WidgetbookScope(
    state: _widgetbookState,
    child: MaterialApp(
      locale: widget.locale,
      supportedLocales: const [Locale('en'), Locale('ja')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: widget.theme ?? AppTheme.light(),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: widget.textScaler),
        child: child!,
      ),
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Builder(builder: widget.useCase.builder),
          ),
        ),
      ),
    ),
  );
}
