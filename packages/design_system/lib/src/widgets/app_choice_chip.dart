import 'package:flutter/material.dart' hide ChoiceChip;
import 'package:flutter/material.dart' as material show ChoiceChip;
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_choice_chip_theme.dart';
import '../automation/automation_id.dart';

/// A compact single-selection control backed by Material [ChoiceChip].
class ChoiceChip extends StatelessWidget {
  const ChoiceChip({
    required this.automationId,
    required this.label,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final AutomationId automationId;
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appTheme = theme.extension<AppChoiceChipThemeData>();
    final baseLabelStyle = theme.chipTheme.labelStyle ?? theme.textTheme.labelMedium;

    return Semantics(
      identifier: automationId.value,
      child: material.ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: onSelected,
        showCheckmark: false,
        color: appTheme == null
            ? null
            : WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.disabled)) {
                  return appTheme.disabledBackgroundColor;
                }
                return states.contains(WidgetState.selected)
                    ? appTheme.selectedBackgroundColor
                    : appTheme.unselectedBackgroundColor;
              }),
        labelStyle: appTheme == null
            ? null
            : (baseLabelStyle ?? const TextStyle()).copyWith(
                color: WidgetStateColor.resolveWith((states) {
                  return states.contains(WidgetState.disabled)
                      ? appTheme.disabledForegroundColor
                      : states.contains(WidgetState.selected)
                      ? appTheme.selectedForegroundColor
                      : appTheme.unselectedForegroundColor;
                }),
              ),
        side: appTheme == null
            ? null
            : WidgetStateBorderSide.resolveWith((states) {
                final color = states.contains(WidgetState.disabled)
                    ? appTheme.disabledForegroundColor
                    : appTheme.borderColor;
                return BorderSide(color: color);
              }),
      ),
    );
  }
}

@widgetbook.UseCase(name: 'Single selection', type: ChoiceChip)
Widget appChoiceChipUseCase(BuildContext context) => const _AppChoiceChipCatalogSpecimen();

class _AppChoiceChipCatalogSpecimen extends StatefulWidget {
  const _AppChoiceChipCatalogSpecimen();

  @override
  State<_AppChoiceChipCatalogSpecimen> createState() => _AppChoiceChipCatalogSpecimenState();
}

class _AppChoiceChipCatalogSpecimenState extends State<_AppChoiceChipCatalogSpecimen> {
  var _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        for (var index = 0; index < 3; index++)
          ChoiceChip(
            automationId: AutomationId('catalog.app-choice-chip.$index'),
            label: ['Option A', 'Option B', 'Option C'][index],
            selected: _selectedIndex == index,
            onSelected: (selected) {
              if (selected) {
                setState(() => _selectedIndex = index);
              }
            },
          ),
      ],
    );
  }
}
