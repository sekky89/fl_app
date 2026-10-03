import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tabbed_list_search_screen_controller.freezed.dart';
part 'tabbed_list_search_screen_controller.g.dart';

/// List segment selected by the screen-owned tab controller.
enum TabbedListSearchTab {
  /// Recently used list segment.
  recent,

  /// Assigned list segment.
  assigned,

  /// All entries without segment or status restriction.
  all,
}

/// Status filter available in the search controls.
enum TabbedListSearchFilter {
  /// All entries without segment or status restriction.
  all,

  /// Entries with active status.
  active,

  /// Entries with archived status.
  archived,
}

/// Draft search controls and the last explicitly applied filter snapshot.
@freezed
abstract class TabbedListSearchScreenState with _$TabbedListSearchScreenState {
  /// Creates a snapshot of draft controls and explicitly applied search criteria.
  const factory TabbedListSearchScreenState({
    @Default(TabbedListSearchTab.recent) TabbedListSearchTab selectedTab,
    @Default(TabbedListSearchFilter.all) TabbedListSearchFilter selectedFilter,
    @Default('') String query,
    @Default(TabbedListSearchFilter.all) TabbedListSearchFilter appliedFilter,
    @Default('') String appliedQuery,
  }) = _TabbedListSearchScreenState;
}

/// Owns draft and applied filters for the lifetime of the search screen.
@riverpod
final class TabbedListSearchScreenController extends _$TabbedListSearchScreenController {
  @override
  TabbedListSearchScreenState build() => const TabbedListSearchScreenState();

  /// Updates the selected list segment without changing applied filters.
  void selectTab(TabbedListSearchTab tab) {
    if (state.selectedTab == tab) return;
    state = state.copyWith(selectedTab: tab);
  }

  /// Updates the draft status filter without applying it.
  void selectFilter(TabbedListSearchFilter filter) {
    if (state.selectedFilter == filter) return;
    state = state.copyWith(selectedFilter: filter);
  }

  /// Updates draft search text without applying it.
  void updateQuery(String query) {
    if (state.query == query) return;
    state = state.copyWith(query: query);
  }

  /// Clears draft and applied search criteria while retaining the selected tab.
  void resetFilters() {
    state = state.copyWith(
      selectedFilter: TabbedListSearchFilter.all,
      query: '',
      appliedFilter: TabbedListSearchFilter.all,
      appliedQuery: '',
    );
  }

  /// Copies the draft filter and trimmed query into the applied snapshot.
  void applyFilters() {
    state = state.copyWith(appliedFilter: state.selectedFilter, appliedQuery: state.query.trim());
  }
}
