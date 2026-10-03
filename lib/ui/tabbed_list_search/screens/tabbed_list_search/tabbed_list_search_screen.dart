import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/tabbed_list_search/screens/tabbed_list_search/tabbed_list_search_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Renders tabs and draft search controls with widget-owned tab animation.
class TabbedListSearchScreen extends ConsumerStatefulWidget {
  /// Creates the search screen with an optional View-owned back action.
  const TabbedListSearchScreen({super.key, this.onBack});

  /// Optional View-owned handler for the screen back action.
  final VoidCallback? onBack;

  @override
  ConsumerState<TabbedListSearchScreen> createState() => _TabbedListSearchScreenState();
}

class _TabbedListSearchScreenState extends ConsumerState<TabbedListSearchScreen> with SingleTickerProviderStateMixin {
  late final TextEditingController _searchController;
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    final initialState = ref.read(tabbedListSearchScreenControllerProvider);
    _searchController = TextEditingController(text: initialState.query);
    _tabController = TabController(
      length: TabbedListSearchTab.values.length,
      initialIndex: initialState.selectedTab.index,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(tabbedListSearchScreenControllerProvider);
    final viewModel = ref.read(tabbedListSearchScreenControllerProvider.notifier);
    ref.listen(tabbedListSearchScreenControllerProvider, (previous, next) {
      if (_searchController.text != next.query) {
        _searchController.value = TextEditingValue(
          text: next.query,
          selection: TextSelection.collapsed(offset: next.query.length),
        );
      }
      if (_tabController.index != next.selectedTab.index) {
        _tabController.animateTo(next.selectedTab.index);
      }
    });

    return Scaffold(
      extendBody: true,
      body: Semantics(
        identifier: ScreenSemanticIds.tabbedListSearch.value,
        container: true,
        child: Builder(
          builder: (bodyContext) {
            final actionPanelInset = MediaQuery.paddingOf(bodyContext).bottom;
            return CustomScrollView(
              key: const ValueKey<String>('tabbed-list-search.scroll'),
              slivers: [
                SliverAppBar(
                  pinned: true,
                  toolbarHeight: Theme.of(context).appBarTheme.toolbarHeight ?? kToolbarHeight,
                  titleSpacing: Theme.of(context).extension<ds.AppLayoutThemeData>()?.appBarTitleSpacingWithLeading,
                  leading: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: ds.IconButton(
                        semanticId: TabbedListSearchSemanticIds.back,
                        tooltip: l10n.tabbedListSearchBack,
                        onPressed: widget.onBack ?? () => Navigator.maybePop(context),
                        iconSize: 24,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints.tightFor(width: 24, height: 24),
                        style: const ButtonStyle(tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                        icon: const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),
                  title: ds.AppBarTitle(child: Text(l10n.tabbedListSearchTitle)),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    ds.AppSpacing.medium,
                    ds.AppSpacing.medium,
                    ds.AppSpacing.medium,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          identifier: TabbedListSearchSemanticIds.search.value,
                          textField: true,
                          child: SearchBar(
                            controller: _searchController,
                            hintText: l10n.tabbedListSearchHint,
                            leading: const _SearchLeadingIcon(),
                            onChanged: viewModel.updateQuery,
                            trailing: [
                              ds.IconButton(
                                semanticId: TabbedListSearchSemanticIds.moreFilters,
                                tooltip: l10n.tabbedListSearchMoreFilters,
                                onPressed: () {},
                                icon: const Icon(Icons.tune),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: ds.AppSpacing.medium),
                        Wrap(
                          spacing: ds.AppSpacing.small,
                          runSpacing: ds.AppSpacing.small,
                          children: [
                            for (final filter in TabbedListSearchFilter.values)
                              FilterChip(
                                key: ValueKey('tabbed-list-search.filter.${filter.name}'),
                                label: Text(_filterLabel(l10n, filter)),
                                selected: state.selectedFilter == filter,
                                onSelected: (_) => viewModel.selectFilter(filter),
                              ),
                          ],
                        ),
                        const SizedBox(height: ds.AppSpacing.small),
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
                    controller: _tabController,
                    onTap: (index) => viewModel.selectTab(TabbedListSearchTab.values[index]),
                    tabs: [for (final tab in TabbedListSearchTab.values) Tab(text: _tabLabel(l10n, tab))],
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(bottom: actionPanelInset + ds.AppSpacing.medium),
                  sliver: SliverList.builder(
                    itemCount: 200,
                    itemBuilder: (context, index) => ds.ListTile(
                      key: index == 199 ? const ValueKey<String>('tabbed-list-search.end') : null,
                      leading: ds.ProgressIndicator(
                        semanticId: TabbedListSearchSemanticIds.progress(index),
                        percent: (index * 17 + 20) % 101,
                        semanticsLabel: l10n.tabbedListSearchProgress,
                      ),
                      title: Text(l10n.tabbedListSearchItem(index + 1)),
                      subtitle: _listTileSubtitle(l10n, index),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {},
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: DecoratedBox(
        key: const ValueKey<String>('tabbed-list-search.actions'),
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
            ds.AppSpacing.medium,
            ds.AppSpacing.large,
            ds.AppSpacing.medium,
            ds.AppSpacing.medium,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                key: ValueKey<String>(TabbedListSearchSemanticIds.reset.value),
                identifier: TabbedListSearchSemanticIds.reset.value,
                label: l10n.tabbedListSearchReset,
                button: true,
                onTap: viewModel.resetFilters,
                excludeSemantics: true,
                child: FilledButton.tonal(onPressed: viewModel.resetFilters, child: Text(l10n.tabbedListSearchReset)),
              ),
              const SizedBox(height: ds.AppSpacing.small),
              Semantics(
                key: ValueKey<String>(TabbedListSearchSemanticIds.apply.value),
                identifier: TabbedListSearchSemanticIds.apply.value,
                label: l10n.tabbedListSearchApply,
                button: true,
                onTap: viewModel.applyFilters,
                excludeSemantics: true,
                child: FilledButton(onPressed: viewModel.applyFilters, child: Text(l10n.tabbedListSearchApply)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchLeadingIcon extends StatelessWidget {
  const _SearchLeadingIcon();

  @override
  Widget build(BuildContext context) {
    final padding = Theme.of(context).extension<ds.AppLayoutThemeData>()?.searchLeadingPadding ?? EdgeInsets.zero;
    return Padding(padding: padding, child: const Icon(Icons.search));
  }
}

String _filterLabel(AppLocalizations l10n, TabbedListSearchFilter filter) => switch (filter) {
  TabbedListSearchFilter.all => l10n.tabbedListSearchFilterAll,
  TabbedListSearchFilter.active => l10n.tabbedListSearchFilterActive,
  TabbedListSearchFilter.archived => l10n.tabbedListSearchFilterArchived,
};

String _tabLabel(AppLocalizations l10n, TabbedListSearchTab tab) => switch (tab) {
  TabbedListSearchTab.recent => l10n.tabbedListSearchTabRecent,
  TabbedListSearchTab.assigned => l10n.tabbedListSearchTabAssigned,
  TabbedListSearchTab.all => l10n.tabbedListSearchTabAll,
};

Text? _listTileSubtitle(AppLocalizations l10n, int index) => switch (index % 3) {
  0 => null,
  1 => Text(l10n.tabbedListSearchSupportingDescription),
  _ => Text('${l10n.tabbedListSearchSupportingDescription}\n${l10n.tabbedListSearchAdditionalDetails}'),
};
