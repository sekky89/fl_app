import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_filter_view_model.freezed.dart';
part 'app_filter_view_model.g.dart';

/// Identifies a user-independent filter whose lifetime is the app process.
///
/// User-specific filters belong to a login-session keyed provider instead.
final class AppFilterId {
  const AppFilterId(this.value) : assert(value != '');

  final String value;

  @override
  bool operator ==(Object other) => other is AppFilterId && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

@freezed
abstract class AppFilterState with _$AppFilterState {
  const factory AppFilterState({@Default('') String query, @Default(<String>{}) Set<String> selectedValues}) =
      _AppFilterState;
}

/// Keeps an explicitly app-owned filter in memory until the process ends.
///
/// This provider intentionally has no persistence dependency. A new root
/// ProviderScope therefore starts from [AppFilterState]'s defaults.
@Riverpod(keepAlive: true)
final class AppFilterViewModel extends _$AppFilterViewModel {
  @override
  AppFilterState build(AppFilterId filterId) => const AppFilterState();

  void setQuery(String value) => state = state.copyWith(query: value);

  void setSelected(String value, {required bool selected}) {
    final next = {...state.selectedValues};
    selected ? next.add(value) : next.remove(value);
    state = state.copyWith(selectedValues: next);
  }

  void reset() => state = const AppFilterState();
}
