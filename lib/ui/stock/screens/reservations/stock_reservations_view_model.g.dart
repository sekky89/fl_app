// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_reservations_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Depends exclusively on the reservations port.

@ProviderFor(StockReservationsViewModel)
final stockReservationsViewModelProvider =
    StockReservationsViewModelProvider._();

/// Depends exclusively on the reservations port.
final class StockReservationsViewModelProvider
    extends
        $NotifierProvider<
          StockReservationsViewModel,
          StockReservationsViewState
        > {
  /// Depends exclusively on the reservations port.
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
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StockReservationsViewState>(value),
    );
  }
}

String _$stockReservationsViewModelHash() =>
    r'de20996d40911092e9e31c0df908d3a27e32e063';

/// Depends exclusively on the reservations port.

abstract class _$StockReservationsViewModel
    extends $Notifier<StockReservationsViewState> {
  StockReservationsViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<StockReservationsViewState, StockReservationsViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                StockReservationsViewState,
                StockReservationsViewState
              >,
              StockReservationsViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
