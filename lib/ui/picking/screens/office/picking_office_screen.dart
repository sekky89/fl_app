import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/picking/screens/selection/picking_selection_screen.dart';
import 'package:fl_app/ui/picking/screens/selection/picking_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Binds scalar route input to an independent selection screen.
class PickingOfficeScreen extends StatelessWidget {
  /// Creates this screen from validated route arguments.
  const PickingOfficeScreen({required this.partnerId, super.key});

  /// Validated route identity.
  final int partnerId;
  @override
  Widget build(BuildContext context) => PickingSelectionScreen(
    input: PickingSelectionInput.office(partnerId: partnerId),
    semanticId: ScreenSemanticIds.pickingOffice,
  );
}
