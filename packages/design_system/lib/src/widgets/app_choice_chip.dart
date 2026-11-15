import 'package:design_system/src/automation/semantic_id.dart';
import 'package:design_system/src/foundations/app_choice_chip_theme.dart';
import 'package:material_ui/material_ui.dart' as material show ChoiceChip;
import 'package:material_ui/material_ui.dart' hide ChoiceChip;
// Catalog metadata stays in dev dependencies and is excluded from production exports.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// A compact single-selection control backed by Material [ChoiceChip].
class ChoiceChip extends StatelessWidget {
  /// Creates a controlled chip whose parent owns the selection state.
  const ChoiceChip({
    required this.semanticId,
    required this.label,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  /// Stable identifier exposed to accessibility and automation tools.
  final SemanticId semanticId;

  /// Visible label supplied by the caller.
  final String label;

  /// Current selection state owned by the parent.
  final bool selected;

  /// Reports requested selection changes; null disables the chip.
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

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Single selection', type: ChoiceChip, path: '[Components]')
Widget choiceChipUseCase(BuildContext context) => const _ChoiceChipSpecimen();

class _ChoiceChipSpecimen extends StatefulWidget {
  const _ChoiceChipSpecimen();

  @override
  State<_ChoiceChipSpecimen> createState() => _ChoiceChipSpecimenState();
}

class _ChoiceChipSpecimenState extends State<_ChoiceChipSpecimen> {
  var _selectedIndex = 0;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    children: [
      for (var index = 0; index < 3; index++)
        ChoiceChip(
          semanticId: SemanticId('catalog.app-choice-chip.$index'),
          label: ['Option A', 'Option B', 'Option C'][index],
          selected: _selectedIndex == index,
          onSelected: (selected) {
            if (selected) setState(() => _selectedIndex = index);
          },
        ),
    ],
  );
}
