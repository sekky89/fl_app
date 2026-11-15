import 'package:design_system/design_system.dart' as ds;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget buildSubject({required ThemeData theme, required bool selected, ValueChanged<bool>? onSelected}) {
    return MaterialApp(
      theme: theme,
      home: Scaffold(
        body: ds.ChoiceChip(
          semanticId: const ds.SemanticId('test.choice-chip'),
          label: 'Option',
          selected: selected,
          onSelected: onSelected,
        ),
      ),
    );
  }

  testWidgets('selection stays caller-owned', (tester) async {
    bool? nextValue;
    await tester.pumpWidget(
      buildSubject(theme: ds.AppTheme.lightVariant(), selected: false, onSelected: (value) => nextValue = value),
    );

    await tester.tap(find.byType(ChoiceChip));

    expect(nextValue, isTrue);
    expect(tester.widget<ChoiceChip>(find.byType(ChoiceChip)).selected, isFalse);
  });
}
