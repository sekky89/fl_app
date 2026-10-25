// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_edit_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen interaction and delegates business actions to its Flow.

@ProviderFor(StockEditViewModel)
final stockEditViewModelProvider = StockEditViewModelProvider._();

/// Owns screen interaction and delegates business actions to its Flow.
final class StockEditViewModelProvider extends $NotifierProvider<StockEditViewModel, StockEditViewState> {
  /// Owns screen interaction and delegates business actions to its Flow.
  StockEditViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stockEditViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockEditViewModelHash();

  @$internal
  @override
  StockEditViewModel create() => StockEditViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockEditViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockEditViewState>(value));
  }
}

String _$stockEditViewModelHash() => r'591bc438a62b8925abca6a7295a8f6274e45c804';

/// Owns screen interaction and delegates business actions to its Flow.

abstract class _$StockEditViewModel extends $Notifier<StockEditViewState> {
  StockEditViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StockEditViewState, StockEditViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StockEditViewState, StockEditViewState>,
              StockEditViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
