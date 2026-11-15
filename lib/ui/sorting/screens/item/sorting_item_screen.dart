import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/sorting/screens/selection/sorting_selection_screen.dart';
import 'package:fl_app/ui/sorting/screens/selection/sorting_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Connects scalar route arguments to this screen's independent owner.
class SortingItemScreen extends StatelessWidget {
  /// Creates a screen from validated route input.
  const SortingItemScreen({required this.partnerId, super.key});

  /// Validated route scope.
  final int partnerId;

  @override
  Widget build(BuildContext context) => SortingSelectionScreen(
    input: SortingSelectionInput.item(partnerId: partnerId),
    semanticId: ScreenSemanticIds.sortingItem,
  );
}
