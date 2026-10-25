// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_reservations_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns screen interaction and delegates business actions to its Flow.

@ProviderFor(StockReservationsViewModel)
final stockReservationsViewModelProvider = StockReservationsViewModelProvider._();

/// Owns screen interaction and delegates business actions to its Flow.
final class StockReservationsViewModelProvider
    extends $NotifierProvider<StockReservationsViewModel, StockReservationsViewState> {
  /// Owns screen interaction and delegates business actions to its Flow.
  StockReservationsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stockReservationsViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockReservationsViewModelHash();

  @$internal
  @override
  StockReservationsViewModel create() => StockReservationsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockReservationsViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockReservationsViewState>(value));
  }
}

String _$stockReservationsViewModelHash() => r'55468b0f19d28053c9f1e3ebea0963df94f78419';

/// Owns screen interaction and delegates business actions to its Flow.

abstract class _$StockReservationsViewModel extends $Notifier<StockReservationsViewState> {
  StockReservationsViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StockReservationsViewState, StockReservationsViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StockReservationsViewState, StockReservationsViewState>,
              StockReservationsViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
