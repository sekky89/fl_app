import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tabbed_list_search_screen_controller.freezed.dart';
part 'tabbed_list_search_screen_controller.g.dart';

enum TabbedListSearchTab { recent, assigned, all }

enum TabbedListSearchFilter { all, active, archived }

@freezed
abstract class TabbedListSearchScreenState with _$TabbedListSearchScreenState {
  const factory TabbedListSearchScreenState({
    @Default(TabbedListSearchTab.recent) TabbedListSearchTab selectedTab,
    @Default(TabbedListSearchFilter.all) TabbedListSearchFilter selectedFilter,
    @Default('') String query,
    @Default(TabbedListSearchFilter.all) TabbedListSearchFilter appliedFilter,
    @Default('') String appliedQuery,
  }) = _TabbedListSearchScreenState;
}

@riverpod
final class TabbedListSearchScreenController extends _$TabbedListSearchScreenController {
  @override
  TabbedListSearchScreenState build() => const TabbedListSearchScreenState();

  void selectTab(TabbedListSearchTab tab) {
    if (state.selectedTab == tab) return;
    state = state.copyWith(selectedTab: tab);
  }

  void selectFilter(TabbedListSearchFilter filter) {
    if (state.selectedFilter == filter) return;
    state = state.copyWith(selectedFilter: filter);
  }

  void updateQuery(String query) {
    if (state.query == query) return;
    state = state.copyWith(query: query);
  }

  void resetFilters() {
    state = state.copyWith(
      selectedFilter: TabbedListSearchFilter.all,
      query: '',
      appliedFilter: TabbedListSearchFilter.all,
      appliedQuery: '',
    );
  }

  void applyFilters() {
    state = state.copyWith(appliedFilter: state.selectedFilter, appliedQuery: state.query.trim());
  }
}
