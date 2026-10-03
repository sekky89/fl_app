import 'package:fl_app/ui/tabbed_list_search/screens/tabbed_list_search/tabbed_list_search_screen.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Builds the default search screen inside the catalog environment.
@widgetbook.UseCase(name: 'Default', type: TabbedListSearchScreen, path: '[App Screens]/List, Tabs and Search')
Widget tabbedListSearchScreenDefaultUseCase(BuildContext context) => const TabbedListSearchScreen();
