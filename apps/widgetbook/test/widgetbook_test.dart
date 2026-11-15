import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_catalog/src/app.dart';

void main() {
  test('aggregate catalog namespaces Design System component Use Cases', () {
    expect(
      _useCaseAt(aggregateCatalogDirectories, const ['Design System', 'Components', 'IconButton', 'Playground']),
      isA<WidgetbookUseCase>(),
    );
  });

  testWidgets('the single aggregate Widgetbook boots', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: App()));
    await tester.pump();

    expect(find.byType(Widgetbook), findsOneWidget);
    final widgetbook = tester.widget<Widgetbook>(find.byType(Widgetbook));
    final themeAddon = widgetbook.addons!.whereType<ThemeAddon<ThemeData>>().single;
    expect(themeAddon.themes.map((theme) => theme.name), orderedEquals(const ['Light', 'Light variant', 'Dark']));
    expect(themeAddon.initialTheme?.name, 'Light variant');
  });
}

WidgetbookUseCase _useCaseAt(Iterable<WidgetbookNode> roots, List<String> path) {
  var candidates = roots;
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
