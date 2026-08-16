import 'package:design_system/design_system.dart' as ds;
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
        isInteractiveWidget: (type) => type == ds.Button,
        shouldStopTraversal: (type) => type == ds.Button,
        extractText: (element) {
          final widget = element.widget;
          return widget is ds.Button ? widget.label : null;
        },
      ),
    );
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }
}
