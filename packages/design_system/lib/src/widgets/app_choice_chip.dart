import 'package:flutter/material.dart' hide ChoiceChip;
import 'package:flutter/material.dart' as material show ChoiceChip;

import '../foundations/app_choice_chip_theme.dart';
import '../automation/semantic_id.dart';

/// A compact single-selection control backed by Material [ChoiceChip].
class ChoiceChip extends StatelessWidget {
  const ChoiceChip({
    required this.semanticId,
    required this.label,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final SemanticId semanticId;
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appTheme = theme.extension<AppChoiceChipThemeData>();
    final baseLabelStyle = theme.chipTheme.labelStyle ?? theme.textTheme.labelMedium;

    return Semantics(
      identifier: semanticId.value,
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
