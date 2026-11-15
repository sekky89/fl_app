import 'package:design_system/src/catalog/material_components/material_catalog_shared.dart';
import 'package:design_system/src/foundations/app_tokens.dart';
import 'package:material_ui/material_ui.dart';
// Catalog metadata stays in dev dependencies and is excluded from production exports.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Overview', type: MaterialActionsCatalogPage, path: '[Material]/components')
Widget materialActionsOverview(BuildContext context) {
  return MaterialActionsCatalogPage(japanese: Localizations.localeOf(context).languageCode == 'ja');
}

/// Interactive examples of Material action controls.
class MaterialActionsCatalogPage extends StatefulWidget {
  /// Creates action specimens with optional Japanese preview labels.
  const MaterialActionsCatalogPage({this.japanese = false, super.key});

  /// Whether the specimen uses Japanese labels to exercise localization.
  final bool japanese;

  @override
  State<MaterialActionsCatalogPage> createState() => _MaterialActionsCatalogPageState();
}

class _MaterialActionsCatalogPageState extends State<MaterialActionsCatalogPage> {
  bool _iconSelected = true;

  @override
  Widget build(BuildContext context) {
    final japanese = widget.japanese;
    String text(String english, String japaneseText) => japanese ? japaneseText : english;

    return MaterialCatalogPage(
      id: 'actions',
      title: text('Actions', 'アクション'),
      description: text(
        'Button, icon button, and floating action button variants.',
        'ボタン、アイコンボタン、フローティングアクションボタンのバリエーション。',
      ),
      sections: [
        MaterialCatalogSection(
          id: 'actions.buttons',
          title: text('Buttons', 'ボタン'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MaterialVariantGroup(
                label: text('Enabled', '有効'),
                child: Wrap(
                  spacing: AppSpacing.small,
                  runSpacing: AppSpacing.small,
                  children: [
                    FilledButton(onPressed: _doNothing, child: Text(text('Filled', '塗りつぶし'))),
                    FilledButton.tonal(onPressed: _doNothing, child: Text(text('Tonal', 'トーン'))),
                    ElevatedButton(onPressed: _doNothing, child: Text(text('Elevated', '立体'))),
                    OutlinedButton(onPressed: _doNothing, child: Text(text('Outlined', 'アウトライン'))),
                    TextButton(onPressed: _doNothing, child: Text(text('Text', 'テキスト'))),
                  ],
                ),
              ),
              MaterialVariantGroup(
                label: text('With icon', 'アイコン付き'),
                child: Wrap(
                  spacing: AppSpacing.small,
                  runSpacing: AppSpacing.small,
                  children: [
                    FilledButton.icon(
                      onPressed: _doNothing,
                      icon: const Icon(Icons.add),
                      label: Text(text('Filled', '塗りつぶし')),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: _doNothing,
                      icon: const Icon(Icons.add),
                      label: Text(text('Tonal', 'トーン')),
                    ),
                    ElevatedButton.icon(
                      onPressed: _doNothing,
                      icon: const Icon(Icons.add),
                      label: Text(text('Elevated', '立体')),
                    ),
                    OutlinedButton.icon(
                      onPressed: _doNothing,
                      icon: const Icon(Icons.add),
                      label: Text(text('Outlined', 'アウトライン')),
                    ),
                    TextButton.icon(
                      onPressed: _doNothing,
                      icon: const Icon(Icons.add),
                      label: Text(text('Text', 'テキスト')),
                    ),
                  ],
                ),
              ),
              MaterialVariantGroup(
                label: text('Disabled', '無効'),
                child: Wrap(
                  spacing: AppSpacing.small,
                  runSpacing: AppSpacing.small,
                  children: [
                    FilledButton(onPressed: null, child: Text(text('Filled', '塗りつぶし'))),
                    FilledButton.tonal(onPressed: null, child: Text(text('Tonal', 'トーン'))),
                    ElevatedButton(onPressed: null, child: Text(text('Elevated', '立体'))),
                    OutlinedButton(onPressed: null, child: Text(text('Outlined', 'アウトライン'))),
                    TextButton(onPressed: null, child: Text(text('Text', 'テキスト'))),
                  ],
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'actions.icon-buttons',
          title: text('Icon buttons', 'アイコンボタン'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MaterialVariantGroup(
                label: text('Standard constructors', '標準コンストラクター'),
                child: Wrap(
                  spacing: AppSpacing.medium,
                  runSpacing: AppSpacing.medium,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    IconButton(
                      tooltip: text('Standard', '標準'),
                      onPressed: _doNothing,
                      icon: const Icon(Icons.favorite_outline),
                    ),
                    IconButton.filled(
                      tooltip: text('Filled', '塗りつぶし'),
                      onPressed: _doNothing,
                      icon: const Icon(Icons.favorite),
                    ),
                    IconButton.filledTonal(
                      tooltip: text('Tonal', 'トーン'),
                      onPressed: _doNothing,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton.outlined(
                      tooltip: text('Outlined', 'アウトライン'),
                      onPressed: _doNothing,
                      icon: const Icon(Icons.share_outlined),
                    ),
                    IconButton(tooltip: text('Disabled', '無効'), onPressed: null, icon: const Icon(Icons.block)),
                  ],
                ),
              ),
              MaterialVariantGroup(
                label: text('Selectable', '選択可能'),
                child: IconButton.filledTonal(
                  key: const ValueKey<String>('material.actions.select-icon'),
                  tooltip: text('Favorite selection', 'お気に入りを選択'),
                  isSelected: _iconSelected,
                  selectedIcon: const Icon(Icons.favorite),
                  onPressed: () => setState(() => _iconSelected = !_iconSelected),
                  icon: const Icon(Icons.favorite_outline),
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'actions.fabs',
          title: text('Floating action buttons', 'フローティングアクションボタン'),
          child: Wrap(
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.medium,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const FloatingActionButton.small(
                heroTag: 'catalog-small-fab',
                onPressed: _doNothing,
                child: Icon(Icons.add),
              ),
              const FloatingActionButton(
                heroTag: 'catalog-regular-fab',
                onPressed: _doNothing,
                child: Icon(Icons.edit),
              ),
              const FloatingActionButton.large(
                heroTag: 'catalog-large-fab',
                onPressed: _doNothing,
                child: Icon(Icons.add_photo_alternate_outlined),
              ),
              FloatingActionButton.extended(
                heroTag: 'catalog-extended-fab',
                onPressed: _doNothing,
                icon: const Icon(Icons.navigation_outlined),
                label: Text(text('Extended', '拡張')),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static void _doNothing() {}
}
