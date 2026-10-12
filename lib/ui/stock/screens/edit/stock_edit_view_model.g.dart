// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_edit_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Depends exclusively on the edit port.

@ProviderFor(StockEditViewModel)
final stockEditViewModelProvider = StockEditViewModelProvider._();

/// Depends exclusively on the edit port.
final class StockEditViewModelProvider
    extends $NotifierProvider<StockEditViewModel, StockEditViewState> {
  /// Depends exclusively on the edit port.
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
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StockEditViewState>(value),
    );
  }
}

String _$stockEditViewModelHash() =>
    r'b344f24d7ed094ed6b3e08cc0417fd0e141738e3';

/// Depends exclusively on the edit port.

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
