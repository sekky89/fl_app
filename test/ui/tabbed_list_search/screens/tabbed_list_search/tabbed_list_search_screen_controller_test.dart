import 'package:fl_app/ui/tabbed_list_search/screens/tabbed_list_search/tabbed_list_search_screen_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('owns tab, pending filter, and applied search state', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final subscription = container.listen(tabbedListSearchScreenControllerProvider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(tabbedListSearchScreenControllerProvider.notifier);

    viewModel.selectTab(TabbedListSearchTab.assigned);
    viewModel.selectFilter(TabbedListSearchFilter.archived);
    viewModel.updateQuery('  bolts  ');

    var state = container.read(tabbedListSearchScreenControllerProvider);
    expect(state.selectedTab, TabbedListSearchTab.assigned);
    expect(state.selectedFilter, TabbedListSearchFilter.archived);
    expect(state.query, '  bolts  ');
    expect(state.appliedFilter, TabbedListSearchFilter.all);
    expect(state.appliedQuery, isEmpty);

    viewModel.applyFilters();
    state = container.read(tabbedListSearchScreenControllerProvider);
    expect(state.appliedFilter, TabbedListSearchFilter.archived);
    expect(state.appliedQuery, 'bolts');
  });

  test('reset clears pending and applied filters without changing the tab', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final subscription = container.listen(tabbedListSearchScreenControllerProvider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(tabbedListSearchScreenControllerProvider.notifier);

    viewModel.selectTab(TabbedListSearchTab.all);
    viewModel.selectFilter(TabbedListSearchFilter.active);
    viewModel.updateQuery('item');
    viewModel.applyFilters();
    viewModel.resetFilters();

    expect(
      container.read(tabbedListSearchScreenControllerProvider),
      const TabbedListSearchScreenState(selectedTab: TabbedListSearchTab.all),
    );
  });
}
