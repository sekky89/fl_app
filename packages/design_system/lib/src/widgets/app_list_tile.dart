import 'package:flutter/material.dart' hide ListTile;
// Dev-only catalog metadata; production exports only [ListTile].
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// A flat list row with a fixed 16px content inset.
///
/// Unlike Material's [ListTile], the row height is derived only from its
/// content plus the fixed inset. This keeps one-, two-, and three-line rows
/// consistent and centers [leading] and [trailing] against the whole row.
class ListTile extends StatelessWidget {
  const ListTile({required this.title, this.leading, this.subtitle, this.trailing, this.onTap, super.key});

  final Widget title;
  final Widget? leading;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final listTileTheme = ListTileTheme.of(context);
    final shape = listTileTheme.shape ?? const RoundedRectangleBorder();

    return Material(
      color: listTileTheme.tileColor ?? Colors.transparent,
      shape: shape,
      child: InkWell(
        customBorder: shape,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 16)],
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DefaultTextStyle(style: listTileTheme.titleTextStyle ?? theme.textTheme.bodyLarge!, child: title),
                    if (subtitle != null)
                      DefaultTextStyle(
                        style: listTileTheme.subtitleTextStyle ?? theme.textTheme.bodyMedium!,
                        child: subtitle!,
                      ),
                  ],
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: 16), trailing!],
            ],
          ),
        ),
      ),
    );
  }
}

@widgetbook.UseCase(name: 'Default', type: ListTile, path: '[Components]')
Widget listTileUseCase(BuildContext context) => ListTile(
  leading: const Icon(Icons.inventory_2_outlined),
  title: const Text('Item title'),
  subtitle: const Text('Supporting text'),
  trailing: const Icon(Icons.chevron_right),
  onTap: () {},
);
