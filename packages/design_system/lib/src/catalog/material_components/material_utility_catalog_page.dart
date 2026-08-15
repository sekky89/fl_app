import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../../foundations/app_tokens.dart';
import 'material_catalog_shared.dart';

@widgetbook.UseCase(
  name: 'Overview',
  type: MaterialUtilityCatalogPage,
  path: '[Material]/components',
)
Widget materialUtilityOverview(BuildContext context) {
  return const MaterialUtilityCatalogPage();
}

class MaterialUtilityCatalogPage extends StatefulWidget {
  const MaterialUtilityCatalogPage({super.key});

  @override
  State<MaterialUtilityCatalogPage> createState() =>
      _MaterialUtilityCatalogPageState();
}

class _MaterialUtilityCatalogPageState
    extends State<MaterialUtilityCatalogPage> {
  final List<int> _items = <int>[0, 1, 2];

  @override
  Widget build(BuildContext context) {
    final isJapanese = _isJapanese(context);
    final itemLabels = [
      _localized(isJapanese, 'First', '1番目'),
      _localized(isJapanese, 'Second', '2番目'),
      _localized(isJapanese, 'Third', '3番目'),
    ];
    return MaterialCatalogPage(
      id: 'utility',
      title: _localized(isJapanese, 'Utilities', 'ユーティリティ'),
      description: _localized(
        isJapanese,
        'Material interaction and content utilities.',
        'Materialの操作・コンテンツユーティリティ。',
      ),
      sections: [
        MaterialCatalogSection(
          id: 'utility.refresh',
          title: _localized(isJapanese, 'Refresh indicator', '更新インジケーター'),
          child: SizedBox(
            height: 180,
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: 240,
                  child: Center(
                    child: Text(
                      _localized(isJapanese, 'Pull to refresh', '引っ張って更新'),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        MaterialCatalogSection(
          id: 'utility.reorderable',
          title: _localized(isJapanese, 'Reorderable list', '並べ替え可能なリスト'),
          child: SizedBox(
            height: 220,
            child: ReorderableListView(
              onReorderItem: (oldIndex, newIndex) => setState(() {
                final item = _items.removeAt(oldIndex);
                _items.insert(newIndex, item);
              }),
              children: [
                for (final item in _items)
                  ListTile(
                    key: ValueKey<int>(item),
                    leading: const Icon(Icons.drag_handle),
                    title: Text(itemLabels[item]),
                  ),
              ],
            ),
          ),
        ),
        MaterialCatalogSection(
          id: 'utility.selection',
          title: _localized(isJapanese, 'Selectable content', '選択可能なコンテンツ'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SelectableText(
                _localized(
                  isJapanese,
                  'SelectableText supports direct text selection.',
                  'SelectableTextはテキストを直接選択できます。',
                ),
              ),
              const SizedBox(height: AppSpacing.medium),
              SelectionArea(
                child: Wrap(
                  spacing: AppSpacing.small,
                  children: [
                    Text(
                      _localized(
                        isJapanese,
                        'SelectionArea can contain',
                        'SelectionAreaには',
                      ),
                    ),
                    Text(
                      _localized(
                        isJapanese,
                        'multiple text widgets.',
                        '複数のテキストウィジェットを含められます。',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'utility.ink',
          title: _localized(isJapanese, 'Ink responses', 'インクレスポンス'),
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.medium,
            children: [
              Material(
                type: MaterialType.transparency,
                child: InkWell(
                  onTap: _doNothing,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.large),
                    child: Text(_localized(isJapanese, 'InkWell', 'InkWell')),
                  ),
                ),
              ),
              const Material(
                type: MaterialType.transparency,
                child: InkResponse(
                  onTap: _doNothing,
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.large),
                    child: Icon(Icons.touch_app_outlined),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static Future<void> _refresh() async {}
  static void _doNothing() {}
}

bool _isJapanese(BuildContext context) =>
    Localizations.localeOf(context).languageCode == 'ja';

String _localized(bool isJapanese, String english, String japanese) =>
    isJapanese ? japanese : english;
