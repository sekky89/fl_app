import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildSubject({
    required ThemeData theme,
    required bool selected,
    ValueChanged<bool>? onSelected,
  }) {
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

  testWidgets('light variant renders the requested selected states', (
    tester,
  ) async {
    final theme = AppTheme.lightVariant();
    final appTheme = theme.extension<AppChoiceChipThemeData>()!;

    await tester.pumpWidget(
      buildSubject(theme: theme, selected: false, onSelected: (_) {}),
    );

    var chip = tester.widget<ChoiceChip>(find.byType(ChoiceChip));
    expect(chip.showCheckmark, isFalse);
    expect(chip.color?.resolve(<WidgetState>{}), Colors.white);
    expect(
      WidgetStateProperty.resolveAs<Color?>(
        chip.labelStyle!.color,
        <WidgetState>{},
      ),
      theme.colorScheme.primary,
    );
    expect(
      (chip.side! as WidgetStateBorderSide).resolve(<WidgetState>{})!.color,
      theme.colorScheme.primary,
    );

    await tester.pumpWidget(
      buildSubject(theme: theme, selected: true, onSelected: (_) {}),
    );
    chip = tester.widget<ChoiceChip>(find.byType(ChoiceChip));
    const selectedStates = <WidgetState>{WidgetState.selected};
    expect(
      chip.color?.resolve(selectedStates),
      appTheme.selectedBackgroundColor,
    );
    expect(
      WidgetStateProperty.resolveAs<Color?>(
        chip.labelStyle!.color,
        selectedStates,
      ),
      appTheme.selectedForegroundColor,
    );
    expect(
      (chip.side! as WidgetStateBorderSide).resolve(selectedStates)!.color,
      theme.colorScheme.primary,
    );
  });

  testWidgets('selection stays caller-owned', (tester) async {
    bool? nextValue;
    await tester.pumpWidget(
      buildSubject(
        theme: AppTheme.lightVariant(),
        selected: false,
        onSelected: (value) => nextValue = value,
      ),
    );

    await tester.tap(find.byType(ChoiceChip));

    expect(nextValue, isTrue);
    expect(
      tester.widget<ChoiceChip>(find.byType(ChoiceChip)).selected,
      isFalse,
    );
  });

  testWidgets('plain themes keep Material choice-chip colors', (tester) async {
    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      expect(theme.extension<AppChoiceChipThemeData>(), isNull);
      await tester.pumpWidget(
        buildSubject(theme: theme, selected: false, onSelected: (_) {}),
      );

      final chip = tester.widget<ChoiceChip>(find.byType(ChoiceChip));
      expect(chip.color, isNull);
      expect(chip.labelStyle, isNull);
      expect(chip.side, isNull);
    }
  });
}
