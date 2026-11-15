import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/putaway/screens/selection/putaway_selection_screen.dart';
import 'package:fl_app/ui/putaway/screens/selection/putaway_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Binds scalar route input to an independent selection screen.
class PutawayItemScreen extends StatelessWidget {
  /// Creates this screen from validated route arguments.
  const PutawayItemScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const PutawaySelectionScreen(input: PutawaySelectionInput.item(), semanticId: ScreenSemanticIds.putawayItem);
}
