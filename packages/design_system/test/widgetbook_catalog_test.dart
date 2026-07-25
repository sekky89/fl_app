import 'package:design_system/design_system.dart';
import 'package:design_system/widgetbook.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgetbook/widgetbook.dart';

void main() {
  final useCases = _useCases(designSystemCatalogDirectories).toList();

  test('generated catalog contains every integrated design-system component', () {
    expect(
      _components(designSystemCatalogDirectories).toSet(),
      containsAll(<String>{
        'AppBlockingOverlay',
        'AppButton',
        'AppConfirmDialog',
        'AppIconButton',
        'AppLoadingIndicator',
        'AppStateCard',
        'BottomSheetCatalogLauncher',
        'ColorPaletteCatalogSpecimen',
        'SnackbarCatalogLauncher',
        'TokenScaleCatalogSpecimen',
        'TypographyCatalogSpecimen',
      }),
    );
  });

  for (final useCase in useCases) {
    testWidgets('${useCase.name} renders on a phone with large text', (tester) async {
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
  const _UseCaseHost({required this.useCase, this.textScaler = TextScaler.noScaling});

  final WidgetbookUseCase useCase;
  final TextScaler textScaler;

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
      theme: AppTheme.light(),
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
