// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tabbed_list_search_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TabbedListSearchViewModel)
final tabbedListSearchViewModelProvider = TabbedListSearchViewModelProvider._();

final class TabbedListSearchViewModelProvider
    extends
        $NotifierProvider<TabbedListSearchViewModel, TabbedListSearchState> {
  TabbedListSearchViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tabbedListSearchViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tabbedListSearchViewModelHash();

  @$internal
  @override
  TabbedListSearchViewModel create() => TabbedListSearchViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TabbedListSearchState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TabbedListSearchState>(value),
    );
  }
}

String _$tabbedListSearchViewModelHash() =>
    r'e000bcab42415c5cb1836cd5c26dac19d4f5ceef';

abstract class _$TabbedListSearchViewModel
    extends $Notifier<TabbedListSearchState> {
  TabbedListSearchState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TabbedListSearchState, TabbedListSearchState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TabbedListSearchState, TabbedListSearchState>,
              TabbedListSearchState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
