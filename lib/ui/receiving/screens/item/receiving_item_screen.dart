import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/receiving/screens/selection/receiving_selection_screen.dart';
import 'package:fl_app/ui/receiving/screens/selection/receiving_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Binds scalar route input to an independent selection screen.
class ReceivingItemScreen extends StatelessWidget {
  /// Creates this screen from validated route arguments.
  const ReceivingItemScreen({required this.partnerId, super.key});

  /// Validated route identity.
  final int partnerId;
  @override
  Widget build(BuildContext context) => ReceivingSelectionScreen(
    input: ReceivingSelectionInput.item(partnerId: partnerId),
    semanticId: ScreenSemanticIds.receivingItem,
  );
}
