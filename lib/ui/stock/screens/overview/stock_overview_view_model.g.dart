// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_overview_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Depends exclusively on the overview port.

@ProviderFor(StockOverviewViewModel)
final stockOverviewViewModelProvider = StockOverviewViewModelProvider._();

/// Depends exclusively on the overview port.
final class StockOverviewViewModelProvider
    extends $NotifierProvider<StockOverviewViewModel, StockOverviewViewState> {
  /// Depends exclusively on the overview port.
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
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StockOverviewViewState>(value),
    );
  }
}

String _$stockOverviewViewModelHash() =>
    r'6bf39f73a0ab8ed595fc3d95234593a715b7544f';

/// Depends exclusively on the overview port.

abstract class _$StockOverviewViewModel
    extends $Notifier<StockOverviewViewState> {
  StockOverviewViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<StockOverviewViewState, StockOverviewViewState>;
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
