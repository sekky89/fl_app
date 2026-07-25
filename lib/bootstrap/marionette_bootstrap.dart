import 'package:design_system/design_system.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:marionette_flutter/marionette_flutter.dart';

/// Installs Marionette only in debug builds.
///
/// Patrol and integration-test entrypoints must install their own binding and
/// must not call this function.
void initializeAppBinding() {
  if (kDebugMode) {
    MarionetteBinding.ensureInitialized(
      MarionetteConfiguration(
        isInteractiveWidget: (type) => type == AppButton,
        shouldStopTraversal: (type) => type == AppButton,
        extractText: (element) {
          final widget = element.widget;
          return widget is AppButton ? widget.label : null;
        },
      ),
    );
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }
}
