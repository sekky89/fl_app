// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_counts_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Depends exclusively on the counts port.

@ProviderFor(StockCountsViewModel)
final stockCountsViewModelProvider = StockCountsViewModelProvider._();

/// Depends exclusively on the counts port.
final class StockCountsViewModelProvider
    extends $NotifierProvider<StockCountsViewModel, StockCountsViewState> {
  /// Depends exclusively on the counts port.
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
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StockCountsViewState>(value),
    );
  }
}

String _$stockCountsViewModelHash() =>
    r'0a91a3ae94518d939554654a00dc62828f037f57';

/// Depends exclusively on the counts port.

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
