import 'package:design_system/design_system.dart' as ds;
import 'package:material_ui/material_ui.dart';

/// Scrollable content constrained to a readable width inside the safe area.
class ResponsiveContent extends StatelessWidget {
  /// Creates a safe, width-constrained scrollable wrapper.
  const ResponsiveContent({required this.child, this.maxWidth = 960, super.key});

  /// Content kept mounted while this wrapper supplies layout or feedback.
  final Widget child;

  /// Maximum readable content width in logical pixels.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(ds.AppSpacing.medium),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: child,
          ),
        ),
      ),
    );
  }
}
