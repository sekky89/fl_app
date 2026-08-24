import 'package:fl_app/ui/tabbed_list_search/pages/tabbed_list_search/tabbed_list_search_page.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(name: 'Default', type: TabbedListSearchPage, path: '[App Screens]/List, Tabs and Search')
Widget tabbedListSearchScreenDefaultUseCase(BuildContext context) => const TabbedListSearchPage();
