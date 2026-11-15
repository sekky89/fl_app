import 'package:design_system/src/foundations/app_layout_theme.dart';
import 'package:material_ui/material_ui.dart';
// Dev-only catalog metadata; production exports only [AppBarTitle].
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// An app-bar title that applies the active design-system layout theme.
class AppBarTitle extends StatelessWidget {
  /// Wraps title content with the layout extension from the active theme.
  const AppBarTitle({required this.child, super.key});

  /// Content rendered inside this presentation surface.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final padding = Theme.of(context).extension<AppLayoutThemeData>()?.appBarTitlePadding ?? EdgeInsets.zero;
    return Padding(padding: padding, child: child);
  }
}

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Default', type: AppBarTitle, path: '[Components]')
Widget appBarTitleUseCase(BuildContext context) => Scaffold(
  appBar: AppBar(title: const AppBarTitle(child: Text('Page title'))),
);
