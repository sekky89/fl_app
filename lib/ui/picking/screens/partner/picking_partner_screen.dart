import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/picking/screens/selection/picking_selection_screen.dart';
import 'package:fl_app/ui/picking/screens/selection/picking_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Binds scalar route input to an independent selection screen.
class PickingPartnerScreen extends StatelessWidget {
  /// Creates this screen from validated route arguments.
  const PickingPartnerScreen({super.key});

  @override
  Widget build(BuildContext context) => const PickingSelectionScreen(
    input: PickingSelectionInput.partner(),
    semanticId: ScreenSemanticIds.pickingPartner,
  );
}
