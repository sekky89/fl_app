import 'dart:io';

import 'package:design_system/design_system.dart' as ds;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_catalog/src/app.dart';

void main() {
  final goldenHost = switch (Platform.operatingSystem) {
    'macos' => 'macos',
    'linux' => 'linux',
    final host => throw UnsupportedError('Widgetbook goldens have no baseline for $host.'),
  };

  const cases = <_GoldenCase>[
    _GoldenCase(
      name: 'list_en_light_default',
      useCaseName: 'List and search',
      locale: Locale('en'),
      theme: _GoldenTheme.light,
    ),
    _GoldenCase(
      name: 'list_ja_dark_large_text',
      useCaseName: 'List and search',
      locale: Locale('ja'),
      theme: _GoldenTheme.dark,
      textScaler: TextScaler.linear(1.5),
    ),
    _GoldenCase(
      name: 'list_en_light_selected_state',
      useCaseName: 'List and search',
      locale: Locale('en'),
      theme: _GoldenTheme.light,
      selectSecondFilter: true,
    ),
    _GoldenCase(
      name: 'details_ja_light_default',
      useCaseName: 'Details',
      locale: Locale('ja'),
      theme: _GoldenTheme.light,
    ),
  ];

  for (final goldenCase in cases) {
    testWidgets(goldenCase.name, (tester) async {
      tester.view
        ..physicalSize = const Size(390, 844)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final useCase = _materialPatternUseCase(goldenCase.useCaseName);
      await tester.pumpWidget(
        _GoldenUseCaseHost(
          useCase: useCase,
          locale: goldenCase.locale,
          textScaler: goldenCase.textScaler,
          theme: switch (goldenCase.theme) {
            _GoldenTheme.light => ds.AppTheme.light(),
            _GoldenTheme.dark => ds.AppTheme.dark(),
          },
        ),
      );
      await tester.pumpAndSettle();

      if (goldenCase.selectSecondFilter) {
        await tester.tap(find.byType(FilterChip).at(1));
        await tester.pumpAndSettle();
      }

      await expectLater(
        find.byKey(_GoldenUseCaseHost.boundaryKey),
        matchesGoldenFile('goldens/$goldenHost/${goldenCase.name}.png'),
      );
    });
  }
}

WidgetbookUseCase _materialPatternUseCase(String name) {
  final designSystem = aggregateCatalogDirectories.singleWhere((node) => node.name == 'Design System');
  final material = designSystem.children!.singleWhere((node) => node.name == 'Material');
  final patterns = material.children!.singleWhere((node) => node.name == 'patterns');
  final component = patterns.children!.singleWhere((node) => node.name == 'MaterialScreenPatternsCatalog');
  final useCase = component.children!.singleWhere((node) => node.name == name);
  if (useCase is! WidgetbookUseCase) {
    throw StateError('Material pattern "$name" is not a Widgetbook use case.');
  }
  return useCase;
}

enum _GoldenTheme { light, dark }

class _GoldenCase {
  const _GoldenCase({
    required this.name,
    required this.useCaseName,
    required this.locale,
    required this.theme,
    this.textScaler = TextScaler.noScaling,
    this.selectSecondFilter = false,
  });

  final String name;
  final String useCaseName;
  final Locale locale;
  final _GoldenTheme theme;
  final TextScaler textScaler;
  final bool selectSecondFilter;
}

class _GoldenUseCaseHost extends StatefulWidget {
  const _GoldenUseCaseHost({
    required this.useCase,
    required this.locale,
    required this.textScaler,
    required this.theme,
  });

  static const boundaryKey = ValueKey<String>('golden-stability-boundary');

  final WidgetbookUseCase useCase;
  final Locale locale;
  final TextScaler textScaler;
  final ThemeData theme;

  @override
  State<_GoldenUseCaseHost> createState() => _GoldenUseCaseHostState();
}

class _GoldenUseCaseHostState extends State<_GoldenUseCaseHost> {
  late final WidgetbookState _widgetbookState;

  @override
  void initState() {
    super.initState();
    _widgetbookState = WidgetbookState(root: WidgetbookRoot(children: const []));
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
      debugShowCheckedModeBanner: false,
      locale: widget.locale,
      supportedLocales: const [Locale('en'), Locale('ja')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: widget.theme,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: widget.textScaler),
        child: RepaintBoundary(key: _GoldenUseCaseHost.boundaryKey, child: child),
      ),
      home: Builder(builder: widget.useCase.builder),
    ),
  );
}
