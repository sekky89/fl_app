// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_counts_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen interaction and delegates business actions to its Flow.

@ProviderFor(StockCountsViewModel)
final stockCountsViewModelProvider = StockCountsViewModelProvider._();

/// Owns screen interaction and delegates business actions to its Flow.
final class StockCountsViewModelProvider extends $NotifierProvider<StockCountsViewModel, StockCountsViewState> {
  /// Owns screen interaction and delegates business actions to its Flow.
  StockCountsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stockCountsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockCountsViewModelHash();

  @$internal
  @override
  StockCountsViewModel create() => StockCountsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockCountsViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockCountsViewState>(value));
  }
}

String _$stockCountsViewModelHash() => r'eac5e6849fefd9f7a116731f6c20e4e954f8d55c';

/// Owns screen interaction and delegates business actions to its Flow.

abstract class _$StockCountsViewModel extends $Notifier<StockCountsViewState> {
  StockCountsViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StockCountsViewState, StockCountsViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StockCountsViewState, StockCountsViewState>,
              StockCountsViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
