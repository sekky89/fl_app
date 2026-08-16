import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildSubject({required ThemeData theme, required bool selected, ValueChanged<bool>? onSelected}) {
    return MaterialApp(
      theme: theme,
      home: Scaffold(
        body: AppChoiceChip(
          automationId: const AutomationId('test.choice-chip'),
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
      buildSubject(theme: AppTheme.lightVariant(), selected: false, onSelected: (value) => nextValue = value),
    );

    await tester.tap(find.byType(ChoiceChip));

    expect(nextValue, isTrue);
    expect(tester.widget<ChoiceChip>(find.byType(ChoiceChip)).selected, isFalse);
  });
}
