import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/shipping/screens/selection/shipping_selection_screen.dart';
import 'package:fl_app/ui/shipping/screens/selection/shipping_selection_view_model.dart';
import 'package:material_ui/material_ui.dart';

/// Connects scalar route arguments to this screen's independent owner.
class ShippingPartnerScreen extends StatelessWidget {
  /// Creates a screen from validated route input.
  const ShippingPartnerScreen({super.key});

  @override
  Widget build(BuildContext context) => const ShippingSelectionScreen(
    input: ShippingSelectionInput.partner(),
    semanticId: ScreenSemanticIds.shippingPartner,
  );
}
