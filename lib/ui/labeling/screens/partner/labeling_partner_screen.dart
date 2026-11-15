import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/labeling/screens/selection/labeling_selection_screen.dart';
import 'package:fl_app/ui/labeling/screens/selection/labeling_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Connects scalar route arguments to this screen's independent owner.
class LabelingPartnerScreen extends StatelessWidget {
  /// Creates a screen from validated route input.
  const LabelingPartnerScreen({super.key});

  @override
  Widget build(BuildContext context) => const LabelingSelectionScreen(
    input: LabelingSelectionInput.partner(),
    semanticId: ScreenSemanticIds.labelingPartner,
  );
}
