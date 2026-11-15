import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/sorting/screens/selection/sorting_selection_screen.dart';
import 'package:fl_app/ui/sorting/screens/selection/sorting_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Connects scalar route arguments to this screen's independent owner.
class SortingPartnerScreen extends StatelessWidget {
  /// Creates a screen from validated route input.
  const SortingPartnerScreen({super.key});

  @override
  Widget build(BuildContext context) => const SortingSelectionScreen(
    input: SortingSelectionInput.partner(),
    semanticId: ScreenSemanticIds.sortingPartner,
  );
}
