import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_layout_theme.dart';

/// An app-bar title that applies the active design-system layout theme.
class AppBarTitle extends StatelessWidget {
  const AppBarTitle({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final padding = Theme.of(context).extension<AppLayoutThemeData>()?.appBarTitlePadding ?? EdgeInsets.zero;
    return Padding(padding: padding, child: child);
  }
}

@widgetbook.UseCase(name: 'Default', type: AppBarTitle)
Widget appBarTitleDefault(BuildContext context) => Scaffold(
  appBar: AppBar(title: const AppBarTitle(child: Text('Page title'))),
);
