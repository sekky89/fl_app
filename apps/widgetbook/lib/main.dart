import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgetbook_catalog/src/app.dart';

/// Starts the catalog with its own provider scope.
void main() => runApp(const ProviderScope(child: App()));
