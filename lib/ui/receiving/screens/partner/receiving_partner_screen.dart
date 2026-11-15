import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/receiving/screens/selection/receiving_selection_screen.dart';
import 'package:fl_app/ui/receiving/screens/selection/receiving_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Binds scalar route input to an independent selection screen.
class ReceivingPartnerScreen extends StatelessWidget {
  /// Creates this screen from validated route arguments.
  const ReceivingPartnerScreen({super.key});

  @override
  Widget build(BuildContext context) => const ReceivingSelectionScreen(
    input: ReceivingSelectionInput.partner(),
    semanticId: ScreenSemanticIds.receivingPartner,
  );
}
