// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_overview_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen interaction and delegates business actions to its Flow.

@ProviderFor(StockOverviewViewModel)
final stockOverviewViewModelProvider = StockOverviewViewModelProvider._();

/// Owns screen interaction and delegates business actions to its Flow.
final class StockOverviewViewModelProvider extends $NotifierProvider<StockOverviewViewModel, StockOverviewViewState> {
  /// Owns screen interaction and delegates business actions to its Flow.
  StockOverviewViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stockOverviewViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockOverviewViewModelHash();

  @$internal
  @override
  StockOverviewViewModel create() => StockOverviewViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockOverviewViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockOverviewViewState>(value));
  }
}

String _$stockOverviewViewModelHash() => r'2cfc245fac83ae303e73fd00a1934d2d1f38c778';

/// Owns screen interaction and delegates business actions to its Flow.

abstract class _$StockOverviewViewModel extends $Notifier<StockOverviewViewState> {
  StockOverviewViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StockOverviewViewState, StockOverviewViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StockOverviewViewState, StockOverviewViewState>,
              StockOverviewViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
