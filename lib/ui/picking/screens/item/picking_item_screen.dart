import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/picking/screens/selection/picking_selection_screen.dart';
import 'package:fl_app/ui/picking/screens/selection/picking_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Binds scalar route input to an independent selection screen.
class PickingItemScreen extends StatelessWidget {
  /// Creates this screen from validated route arguments.
  const PickingItemScreen({required this.partnerId, required this.officeId, super.key});

  /// Validated route identity.
  final int partnerId;

  /// Validated route identity.
  final int officeId;
  @override
  Widget build(BuildContext context) => PickingSelectionScreen(
    input: PickingSelectionInput.item(partnerId: partnerId, officeId: officeId),
    semanticId: ScreenSemanticIds.pickingItem,
  );
}
