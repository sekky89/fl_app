import 'package:design_system/design_system.dart' as ds;
import 'package:design_system/src/catalog/material_components/material_selection_input_catalog_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('search input keeps its background while focused and uses 16px text', (tester) async {
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(
      MaterialApp(
        theme: ds.AppTheme.lightVariant(),
        home: Scaffold(body: SearchBar(focusNode: focusNode)),
      ),
    );

    focusNode.requestFocus();
    await tester.pump();

    final inkWell = tester.widget<InkWell>(find.descendant(of: find.byType(SearchBar), matching: find.byType(InkWell)));
    expect(inkWell.overlayColor?.resolve({WidgetState.focused}), Colors.transparent);
    expect(tester.widget<EditableText>(find.byType(EditableText)).style.fontSize, 16);
  });

  testWidgets('single-line input keeps the pill shape and 16px text', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ds.AppTheme.lightVariant(),
        home: const Scaffold(body: TextField()),
      ),
    );

    final border = tester.widget<InputDecorator>(find.byType(InputDecorator)).decoration.border;

    expect(border, isA<OutlineInputBorder>());
    expect((border! as OutlineInputBorder).borderRadius, BorderRadius.circular(999));
    expect(tester.widget<EditableText>(find.byType(EditableText)).style.fontSize, 16);
  });

  testWidgets('multiline catalog input uses a moderate corner radius', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ds.AppTheme.lightVariant(),
        home: const Scaffold(body: MaterialSelectionInputCatalogPage()),
      ),
    );

    final multilineField = find.byWidgetPredicate((widget) => widget is TextField && widget.maxLines == 3);
    await tester.scrollUntilVisible(multilineField, 500);
    final border = tester
        .widget<InputDecorator>(find.descendant(of: multilineField, matching: find.byType(InputDecorator)))
        .decoration
        .border;

    expect(border, isA<OutlineInputBorder>());
    expect((border! as OutlineInputBorder).borderRadius, BorderRadius.circular(ds.AppRadii.medium));
  });

  testWidgets('all application themes use 16px input text', (tester) async {
    for (final theme in [ds.AppTheme.light(), ds.AppTheme.dark(), ds.AppTheme.lightVariant()]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: const Scaffold(body: TextField()),
        ),
      );

      expect(tester.widget<EditableText>(find.byType(EditableText)).style.fontSize, 16);
    }
  });
}
