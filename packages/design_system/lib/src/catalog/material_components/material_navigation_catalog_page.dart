import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../../foundations/app_tokens.dart';
import 'material_catalog_shared.dart';

@widgetbook.UseCase(
  name: 'Overview',
  type: MaterialNavigationCatalogPage,
  path: '[Material]/components',
)
Widget materialNavigationOverview(BuildContext context) {
  return MaterialNavigationCatalogPage(
    japanese: Localizations.localeOf(context).languageCode == 'ja',
  );
}

class MaterialNavigationCatalogPage extends StatefulWidget {
  const MaterialNavigationCatalogPage({required this.japanese, super.key});

  final bool japanese;

  @override
  State<MaterialNavigationCatalogPage> createState() =>
      _MaterialNavigationCatalogPageState();
}

class _MaterialNavigationCatalogPageState
    extends State<MaterialNavigationCatalogPage> {
  int _navigationIndex = 0;
  int _railIndex = 0;
  int _drawerIndex = 0;

  @override
  Widget build(BuildContext context) {
    final japanese = widget.japanese;
    String text(String english, String japaneseText) =>
        japanese ? japaneseText : english;

    return MaterialCatalogPage(
      id: 'navigation',
      title: text('Navigation', 'ナビゲーション'),
      description: text(
        'App bars, tabs, navigation destinations, rails, and drawers.',
        'アプリバー、タブ、ナビゲーション先、レール、ドロワー。',
      ),
      sections: [
        MaterialCatalogSection(
          id: 'navigation.app-bars',
          title: text('App bars', 'アプリバー'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MaterialVariantGroup(
                label: text('Small', '小'),
                child: _AppBarSpecimen(japanese: japanese),
              ),
              MaterialVariantGroup(
                label: text('Sliver medium', 'スクロール連動ヘッダー（中）'),
                child: _SliverAppBarSpecimen(medium: true, japanese: japanese),
              ),
              MaterialVariantGroup(
                label: text('Sliver large', 'スクロール連動ヘッダー（大）'),
                child: _SliverAppBarSpecimen(medium: false, japanese: japanese),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'navigation.navigation-bar',
          title: text('Navigation bar', 'ナビゲーションバー'),
          child: NavigationBar(
            selectedIndex: _navigationIndex,
            onDestinationSelected: (index) =>
                setState(() => _navigationIndex = index),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home),
                label: text('Home', 'ホーム'),
              ),
              NavigationDestination(
                icon: const Badge(child: Icon(Icons.notifications_outlined)),
                selectedIcon: const Badge(child: Icon(Icons.notifications)),
                label: text('Updates', '更新'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.settings_outlined),
                selectedIcon: const Icon(Icons.settings),
                label: text('Settings', '設定'),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'navigation.tabs',
          title: text('Tabs', 'タブ'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MaterialVariantGroup(
                label: text('Primary', 'プライマリ'),
                child: DefaultTabController(
                  length: 3,
                  child: TabBar(
                    tabs: [
                      Tab(text: text('Overview', '概要')),
                      Tab(text: text('Activity', 'アクティビティ')),
                      Tab(text: text('Details', '詳細')),
                    ],
                  ),
                ),
              ),
              MaterialVariantGroup(
                label: text('Secondary', 'セカンダリ'),
                child: DefaultTabController(
                  length: 3,
                  child: TabBar.secondary(
                    tabs: [
                      Tab(text: text('Overview', '概要')),
                      Tab(text: text('Activity', 'アクティビティ')),
                      Tab(text: text('Details', '詳細')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'navigation.rail',
          title: text('Navigation rail', 'ナビゲーションレール'),
          child: SizedBox(
            height: 360,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                NavigationRail(
                  selectedIndex: _railIndex,
                  labelType: NavigationRailLabelType.all,
                  leading: const FloatingActionButton.small(
                    heroTag: 'catalog-rail-fab',
                    onPressed: _doNothing,
                    child: Icon(Icons.add),
                  ),
                  onDestinationSelected: (index) =>
                      setState(() => _railIndex = index),
                  destinations: [
                    NavigationRailDestination(
                      icon: const Icon(Icons.home_outlined),
                      selectedIcon: const Icon(Icons.home),
                      label: Text(text('Home', 'ホーム')),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.favorite_outline),
                      selectedIcon: const Icon(Icons.favorite),
                      label: Text(text('Saved', '保存済み')),
                    ),
                    NavigationRailDestination(
                      icon: const Icon(Icons.settings_outlined),
                      selectedIcon: const Icon(Icons.settings),
                      label: Text(text('Settings', '設定')),
                    ),
                  ],
                ),
                Expanded(
                  child: Center(
                    child: Text(text('Destination content', '遷移先のコンテンツ')),
                  ),
                ),
              ],
            ),
          ),
        ),
        MaterialCatalogSection(
          id: 'navigation.drawer',
          title: text('Navigation drawer', 'ナビゲーションドロワー'),
          child: Wrap(
            alignment: materialCatalogWrap,
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.medium,
            children: [
              SizedBox(
                width: 320,
                height: 400,
                child: NavigationDrawer(
                  selectedIndex: _drawerIndex,
                  onDestinationSelected: (index) =>
                      setState(() => _drawerIndex = index),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(28, 16, 16, 10),
                      child: Text(text('Navigation drawer', 'ナビゲーションドロワー')),
                    ),
                    NavigationDrawerDestination(
                      icon: const Icon(Icons.inbox_outlined),
                      selectedIcon: const Icon(Icons.inbox),
                      label: Text(text('Inbox', '受信トレイ')),
                    ),
                    NavigationDrawerDestination(
                      icon: const Icon(Icons.send_outlined),
                      selectedIcon: const Icon(Icons.send),
                      label: Text(text('Sent', '送信済み')),
                    ),
                    const Divider(),
                    NavigationDrawerDestination(
                      icon: const Icon(Icons.delete_outline),
                      selectedIcon: const Icon(Icons.delete),
                      label: Text(text('Trash', 'ゴミ箱')),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 320,
                height: 400,
                child: Drawer(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      DrawerHeader(
                        child: Text(text('Standard drawer', '標準ドロワー')),
                      ),
                      ListTile(
                        leading: const Icon(Icons.home_outlined),
                        title: Text(text('Home', 'ホーム')),
                      ),
                      ListTile(
                        leading: const Icon(Icons.settings_outlined),
                        title: Text(text('Settings', '設定')),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        MaterialCatalogSection(
          id: 'navigation.bottom-app-bar',
          title: text('Bottom app bar', '下部アプリバー'),
          child: const SizedBox(
            height: 80,
            child: BottomAppBar(
              child: Row(
                children: [
                  IconButton(onPressed: _doNothing, icon: Icon(Icons.menu)),
                  Spacer(),
                  IconButton(onPressed: _doNothing, icon: Icon(Icons.search)),
                  IconButton(
                    onPressed: _doNothing,
                    icon: Icon(Icons.more_vert),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  static void _doNothing() {}
}

class _AppBarSpecimen extends StatelessWidget {
  const _AppBarSpecimen({required this.japanese});

  final bool japanese;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const BackButton(onPressed: _doNothing),
      title: Text(japanese ? 'アプリバーのタイトル' : 'App bar title'),
      actions: const [
        IconButton(onPressed: _doNothing, icon: Icon(Icons.search)),
        IconButton(onPressed: _doNothing, icon: Icon(Icons.more_vert)),
      ],
    );
  }

  static void _doNothing() {}
}

class _SliverAppBarSpecimen extends StatelessWidget {
  const _SliverAppBarSpecimen({required this.medium, required this.japanese});

  final bool medium;
  final bool japanese;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: CustomScrollView(
        slivers: [
          if (medium)
            SliverAppBar.medium(
              title: Text(japanese ? '中サイズのアプリバー' : 'Medium app bar'),
              actions: [
                const IconButton(
                  onPressed: _doNothing,
                  icon: Icon(Icons.search),
                ),
              ],
            )
          else
            SliverAppBar.large(
              title: Text(japanese ? '大サイズのアプリバー' : 'Large app bar'),
              actions: [
                const IconButton(
                  onPressed: _doNothing,
                  icon: Icon(Icons.search),
                ),
              ],
            ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 240,
              child: Center(
                child: Text(japanese ? 'スクロール可能なコンテンツ' : 'Scrollable content'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static void _doNothing() {}
}
