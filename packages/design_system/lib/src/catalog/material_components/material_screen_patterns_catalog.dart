import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../../automation/automation_id.dart';
import '../../foundations/app_layout_theme.dart';
import '../../foundations/app_tokens.dart';
import '../../widgets/app_bar_title.dart';
import '../../widgets/app_progress_indicator.dart';

abstract final class MaterialScreenPatternsCatalog {}

@widgetbook.UseCase(name: 'List and search', type: MaterialScreenPatternsCatalog, path: '[Material]/patterns')
Widget materialListAndSearchPattern(BuildContext context) {
  return const _ListAndSearchScreen();
}

@widgetbook.UseCase(name: 'List, tabs and search', type: MaterialScreenPatternsCatalog, path: '[Material]/patterns')
Widget materialTabbedListAndSearchPattern(BuildContext context) {
  return const _TabbedListAndSearchScreen();
}

@widgetbook.UseCase(name: 'Details', type: MaterialScreenPatternsCatalog, path: '[Material]/patterns')
Widget materialDetailsPattern(BuildContext context) {
  return const _DetailsScreen();
}

@widgetbook.UseCase(name: 'Form', type: MaterialScreenPatternsCatalog, path: '[Material]/patterns')
Widget materialFormPattern(BuildContext context) {
  return const _FormScreen();
}

class _ListAndSearchScreen extends StatefulWidget {
  const _ListAndSearchScreen();

  @override
  State<_ListAndSearchScreen> createState() => _ListAndSearchScreenState();
}

class _ListAndSearchScreenState extends State<_ListAndSearchScreen> {
  int _navigationIndex = 0;
  int _filterIndex = 0;

  @override
  Widget build(BuildContext context) {
    final japanese = _isJapanese(context);
    String text(String english, String japaneseText) => japanese ? japaneseText : english;

    return Scaffold(
      appBar: AppBar(
        title: AppBarTitle(child: Text(text('Items', '項目一覧'))),
        actions: [
          IconButton(
            tooltip: text('Notifications', '通知'),
            onPressed: _doNothing,
            icon: const Badge(label: Text('3'), child: Icon(Icons.notifications_outlined)),
          ),
        ],
      ),
      body: ListView(
        key: const ValueKey<String>('material.patterns.list.scroll'),
        padding: const EdgeInsets.all(AppSpacing.medium),
        children: [
          SearchBar(
            hintText: text('Search items', '項目を検索'),
            leading: const _SearchLeadingIcon(),
            trailing: [
              IconButton(
                tooltip: text('More filters', 'その他の絞り込み'),
                onPressed: _doNothing,
                icon: const Icon(Icons.tune),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),
          Wrap(
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              for (final (index, label) in [
                text('All', 'すべて'),
                text('Active', '有効'),
                text('Archived', 'アーカイブ'),
              ].indexed)
                FilterChip(
                  label: Text(label),
                  selected: _filterIndex == index,
                  onSelected: (_) => setState(() => _filterIndex = index),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),
          for (final (index, icon) in <IconData>[
            Icons.article_outlined,
            Icons.inventory_2_outlined,
            Icons.folder_outlined,
          ].indexed)
            ListTile(
              key: index == 2 ? const ValueKey<String>('material.patterns.list.end') : null,
              leading: Icon(icon),
              title: Text(text('Item ${index + 1}', '項目 ${index + 1}')),
              subtitle: _listTileSubtitle(index: index, text: text),
              isThreeLine: index % 3 == 2,
              trailing: const Icon(Icons.chevron_right),
              onTap: _doNothing,
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: text('Add item', '項目を追加'),
        onPressed: _doNothing,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navigationIndex,
        onDestinationSelected: (index) => setState(() => _navigationIndex = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.list_outlined),
            selectedIcon: const Icon(Icons.list),
            label: text('Items', '一覧'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite_outline),
            selectedIcon: const Icon(Icons.favorite),
            label: text('Saved', '保存済み'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: text('Settings', '設定'),
          ),
        ],
      ),
    );
  }
}

class _TabbedListAndSearchScreen extends StatefulWidget {
  const _TabbedListAndSearchScreen();

  @override
  State<_TabbedListAndSearchScreen> createState() => _TabbedListAndSearchScreenState();
}

class _TabbedListAndSearchScreenState extends State<_TabbedListAndSearchScreen> {
  int _filterIndex = 0;

  @override
  Widget build(BuildContext context) {
    final japanese = _isJapanese(context);
    String text(String english, String japaneseText) => japanese ? japaneseText : english;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        extendBody: true,
        body: Builder(
          builder: (bodyContext) {
            final actionPanelInset = MediaQuery.paddingOf(bodyContext).bottom;
            return CustomScrollView(
              key: const ValueKey<String>('material.patterns.tabbed-list.scroll'),
              slivers: [
                SliverAppBar(
                  pinned: true,
                  toolbarHeight: Theme.of(context).appBarTheme.toolbarHeight ?? kToolbarHeight,
                  titleSpacing: Theme.of(context).extension<AppLayoutThemeData>()?.appBarTitleSpacingWithLeading,
                  leading: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: IconButton(
                        tooltip: text('Back', '戻る'),
                        onPressed: _doNothing,
                        iconSize: 24,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints.tightFor(width: 24, height: 24),
                        style: const ButtonStyle(tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                        icon: const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),
                  title: AppBarTitle(child: Text(text('Items', '項目一覧'))),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.medium, AppSpacing.medium, AppSpacing.medium, 0),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SearchBar(
                          hintText: text('Search items', '項目を検索'),
                          leading: const _SearchLeadingIcon(),
                          trailing: [
                            IconButton(
                              tooltip: text('More filters', 'その他の絞り込み'),
                              onPressed: _doNothing,
                              icon: const Icon(Icons.tune),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.medium),
                        Wrap(
                          spacing: AppSpacing.small,
                          runSpacing: AppSpacing.small,
                          children: [
                            for (final (index, label) in [
                              text('All', 'すべて'),
                              text('Active', '有効'),
                              text('Archived', 'アーカイブ'),
                            ].indexed)
                              FilterChip(
                                label: Text(label),
                                selected: _filterIndex == index,
                                onSelected: (_) => setState(() => _filterIndex = index),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.small),
                      ],
                    ),
                  ),
                ),
                SliverAppBar(
                  pinned: true,
                  primary: false,
                  automaticallyImplyLeading: false,
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  toolbarHeight: 0,
                  bottom: TabBar.secondary(
                    tabs: [
                      Tab(text: text('Recent', '最近')),
                      Tab(text: text('Assigned', '担当')),
                      Tab(text: text('All', 'すべて')),
                    ],
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(bottom: actionPanelInset + AppSpacing.medium),
                  sliver: SliverList.builder(
                    itemCount: 200,
                    itemBuilder: (context, index) => ListTile(
                      key: index == 199 ? const ValueKey<String>('material.patterns.tabbed-list.end') : null,
                      leading: AppProgressIndicator(
                        automationId: AutomationId('material.patterns.tabbed-list.progress.$index'),
                        percent: (index * 17 + 20) % 101,
                        semanticsLabel: text('Progress', '進捗'),
                      ),
                      title: Text(text('Item ${index + 1}', '項目 ${index + 1}')),
                      subtitle: _listTileSubtitle(index: index, text: text),
                      isThreeLine: index % 3 == 2,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: _doNothing,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        bottomNavigationBar: DecoratedBox(
          key: const ValueKey<String>('material.patterns.tabbed-list.actions'),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Theme.of(context).colorScheme.surfaceContainerLowest.withValues(alpha: 0),
                Theme.of(context).colorScheme.surfaceContainerLowest.withValues(alpha: 0.92),
                Theme.of(context).colorScheme.surfaceContainerLowest,
              ],
              stops: const [0, 0.35, 1],
            ),
          ),
          child: SafeArea(
            top: false,
            minimum: const EdgeInsets.fromLTRB(
              AppSpacing.medium,
              AppSpacing.large,
              AppSpacing.medium,
              AppSpacing.medium,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilledButton.tonal(onPressed: _doNothing, child: Text(text('Reset filters', '条件をリセット'))),
                const SizedBox(height: AppSpacing.small),
                FilledButton(onPressed: _doNothing, child: Text(text('Apply filters', '検索条件を適用'))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailsScreen extends StatelessWidget {
  const _DetailsScreen();

  @override
  Widget build(BuildContext context) {
    final japanese = _isJapanese(context);
    String text(String english, String japaneseText) => japanese ? japaneseText : english;

    return Scaffold(
      appBar: AppBar(
        title: AppBarTitle(child: Text(text('Details', '詳細'))),
        actions: [
          IconButton(tooltip: text('More actions', 'その他の操作'), onPressed: _doNothing, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: ListView(
        key: const ValueKey<String>('material.patterns.details.scroll'),
        padding: const EdgeInsets.all(AppSpacing.medium),
        children: [
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.article_outlined)),
              title: Text(text('Item title', '項目タイトル')),
              subtitle: Text(text('Updated recently', '最近更新されました')),
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Wrap(
            key: const ValueKey<String>('material.patterns.details.end'),
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              Chip(label: Text(text('Active', '有効'))),
              Chip(label: Text(text('Category', 'カテゴリ'))),
              ActionChip(
                avatar: const Icon(Icons.add),
                label: Text(text('Add label', 'ラベルを追加')),
                onPressed: _doNothing,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),
          Card.outlined(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(text('Owner', '担当者')),
                  subtitle: Text(text('Sample person', 'サンプルユーザー')),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.schedule_outlined),
                  title: Text(text('Schedule', '予定')),
                  subtitle: Text(text('No date selected', '日付未選択')),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.notes_outlined),
                  title: Text(text('Notes', 'メモ')),
                  subtitle: Text(text('Supporting details for this item.', 'この項目の補足情報です。')),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.large),
          Wrap(
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: [
              FilledButton.icon(
                onPressed: _doNothing,
                icon: const Icon(Icons.edit_outlined),
                label: Text(text('Edit', '編集')),
              ),
              OutlinedButton.icon(
                onPressed: _doNothing,
                icon: const Icon(Icons.share_outlined),
                label: Text(text('Share', '共有')),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FormScreen extends StatefulWidget {
  const _FormScreen();

  @override
  State<_FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<_FormScreen> {
  String _priority = 'normal';
  bool _notificationsEnabled = true;
  bool _confirmed = false;

  @override
  Widget build(BuildContext context) {
    final japanese = _isJapanese(context);
    String text(String english, String japaneseText) => japanese ? japaneseText : english;

    return Scaffold(
      appBar: AppBar(
        title: AppBarTitle(child: Text(text('Create', '作成'))),
        actions: [
          IconButton(tooltip: text('Save', '保存'), onPressed: _doNothing, icon: const Icon(Icons.save_outlined)),
        ],
      ),
      body: ListView(
        key: const ValueKey<String>('material.patterns.form.scroll'),
        padding: const EdgeInsets.all(AppSpacing.medium),
        children: [
          TextFormField(
            decoration: InputDecoration(labelText: text('Title', 'タイトル'), hintText: text('Enter a title', 'タイトルを入力')),
          ),
          const SizedBox(height: AppSpacing.medium),
          TextFormField(
            maxLines: 3,
            decoration: InputDecoration(labelText: text('Description', '説明'), alignLabelWithHint: true),
          ),
          const SizedBox(height: AppSpacing.medium),
          LayoutBuilder(
            builder: (context, constraints) => DropdownMenu<String>(
              width: constraints.maxWidth,
              label: Text(text('Category', 'カテゴリ')),
              initialSelection: 'general',
              dropdownMenuEntries: [
                DropdownMenuEntry(value: 'general', label: text('General', '一般')),
                DropdownMenuEntry(value: 'planning', label: text('Planning', '計画')),
                DropdownMenuEntry(value: 'review', label: text('Review', '確認')),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'low', label: Text(text('Low', '低'))),
                ButtonSegment(value: 'normal', label: Text(text('Normal', '標準'))),
                ButtonSegment(value: 'high', label: Text(text('High', '高'))),
              ],
              selected: {_priority},
              onSelectionChanged: (selection) => setState(() => _priority = selection.single),
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(text('Enable notifications', '通知を有効にする')),
            value: _notificationsEnabled,
            onChanged: (value) => setState(() => _notificationsEnabled = value),
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(text('Confirm before saving', '保存前に確認する')),
            value: _confirmed,
            onChanged: (value) => setState(() => _confirmed = value ?? false),
          ),
          const SizedBox(height: AppSpacing.medium),
          FilledButton(
            key: const ValueKey<String>('material.patterns.form.end'),
            onPressed: _doNothing,
            child: Text(text('Create item', '項目を作成')),
          ),
        ],
      ),
    );
  }
}

class _SearchLeadingIcon extends StatelessWidget {
  const _SearchLeadingIcon();

  @override
  Widget build(BuildContext context) {
    final padding = Theme.of(context).extension<AppLayoutThemeData>()?.searchLeadingPadding ?? EdgeInsets.zero;
    return Padding(
      key: const ValueKey<String>('material.patterns.search.leading'),
      padding: padding,
      child: const Icon(Icons.search),
    );
  }
}

bool _isJapanese(BuildContext context) => Localizations.localeOf(context).languageCode == 'ja';

Text? _listTileSubtitle({required int index, required String Function(String, String) text}) {
  return switch (index % 3) {
    0 => null,
    1 => Text(text('Supporting description', '補足説明')),
    _ => Text(text('Supporting description\nAdditional details', '補足説明\n追加情報')),
  };
}

void _doNothing() {}
