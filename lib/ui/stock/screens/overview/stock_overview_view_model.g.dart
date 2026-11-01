// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_overview_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen’s reads, actions and navigation effects.

@ProviderFor(StockOverviewViewModel)
final stockOverviewViewModelProvider = StockOverviewViewModelProvider._();

/// Owns this screen’s reads, actions and navigation effects.
final class StockOverviewViewModelProvider extends $NotifierProvider<StockOverviewViewModel, StockOverviewViewState> {
  /// Owns this screen’s reads, actions and navigation effects.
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

String _$stockOverviewViewModelHash() => r'9a463d30be78f8b53a934b55b46d88793e3258b1';

/// Owns this screen’s reads, actions and navigation effects.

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
