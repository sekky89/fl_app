import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:marionette_flutter/marionette_flutter.dart';

/// Installs Marionette only in debug builds.
///
/// Patrol and integration-test entrypoints must install their own binding and
/// must not call this function.
void initializeAppBinding() {
  if (kDebugMode) {
    MarionetteBinding.ensureInitialized();
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }
}
