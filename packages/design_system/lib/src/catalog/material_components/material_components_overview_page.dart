import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../../foundations/app_tokens.dart';
import 'material_catalog_shared.dart';

@widgetbook.UseCase(
  name: 'Overview',
  type: MaterialComponentsCatalogPage,
  path: '[Material]/components',
)
Widget materialComponentsOverview(BuildContext context) {
  return MaterialComponentsCatalogPage(
    japanese: Localizations.localeOf(context).languageCode == 'ja',
  );
}

/// Keeps the original Widgetbook path valid after the catalog was split.
class MaterialComponentsCatalogPage extends StatelessWidget {
  const MaterialComponentsCatalogPage({required this.japanese, super.key});

  final bool japanese;

  @override
  Widget build(BuildContext context) {
    return MaterialCatalogPage(
      id: 'overview',
      title: japanese ? 'Materialコンポーネント' : 'Material components',
      description: japanese
          ? 'カテゴリページを選択して、Materialコンポーネントと各バリエーションを比較できます。'
          : 'Choose a category page to compare Material components and their variants.',
      sections: [
        MaterialCatalogSection(
          id: 'overview.categories',
          title: japanese ? 'カテゴリ' : 'Categories',
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.medium,
            children: [
              _CategoryCard(
                icon: Icons.touch_app_outlined,
                title: japanese ? 'アクション' : 'Actions',
                description: japanese
                    ? 'ボタン、アイコンボタン、FAB、トグル'
                    : 'Buttons, icon buttons, FABs, and toggles',
              ),
              _CategoryCard(
                icon: Icons.tune,
                title: japanese ? '選択と入力' : 'Selection and input',
                description: japanese
                    ? '選択コントロール、入力欄、検索、ピッカー'
                    : 'Controls, fields, search, and pickers',
              ),
              _CategoryCard(
                icon: Icons.route_outlined,
                title: japanese ? 'ナビゲーション' : 'Navigation',
                description: japanese
                    ? 'アプリバー、タブ、レール、ドロワー'
                    : 'App bars, tabs, rails, and drawers',
              ),
              _CategoryCard(
                icon: Icons.dataset_outlined,
                title: japanese ? 'コンテナとデータ' : 'Containment and data',
                description: japanese
                    ? 'カード、リスト、テーブル、コンテンツ'
                    : 'Cards, lists, tables, and content',
              ),
              _CategoryCard(
                icon: Icons.notifications_outlined,
                title: japanese ? 'フィードバックとオーバーレイ' : 'Feedback and overlays',
                description: japanese
                    ? 'ダイアログ、シート、バナー、メニュー、進捗表示'
                    : 'Dialogs, sheets, banners, menus, and progress',
              ),
              _CategoryCard(
                icon: Icons.build_outlined,
                title: japanese ? 'ユーティリティ' : 'Utilities',
                description: japanese
                    ? '操作・コンテンツユーティリティ'
                    : 'Interaction and content utilities',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Card.outlined(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon),
              const SizedBox(height: AppSpacing.small),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xSmall),
              Text(description),
            ],
          ),
        ),
      ),
    );
  }
}
