// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_reservations_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen’s reads, actions and navigation effects.

@ProviderFor(StockReservationsViewModel)
final stockReservationsViewModelProvider = StockReservationsViewModelFamily._();

/// Owns this screen’s reads, actions and navigation effects.
final class StockReservationsViewModelProvider
    extends $NotifierProvider<StockReservationsViewModel, StockReservationsViewState> {
  /// Owns this screen’s reads, actions and navigation effects.
  StockReservationsViewModelProvider._({
    required StockReservationsViewModelFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'stockReservationsViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$stockReservationsViewModelHash();

  @override
  String toString() {
    return r'stockReservationsViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  StockReservationsViewModel create() => StockReservationsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockReservationsViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockReservationsViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is StockReservationsViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$stockReservationsViewModelHash() => r'f568513068c727d29a7422fb032cff78a2bf611e';

/// Owns this screen’s reads, actions and navigation effects.

final class StockReservationsViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          StockReservationsViewModel,
          StockReservationsViewState,
          StockReservationsViewState,
          StockReservationsViewState,
          int
        > {
  StockReservationsViewModelFamily._()
    : super(
        retry: null,
        name: r'stockReservationsViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns this screen’s reads, actions and navigation effects.

  StockReservationsViewModelProvider call(int ownerOrgId) =>
      StockReservationsViewModelProvider._(argument: ownerOrgId, from: this);

  @override
  String toString() => r'stockReservationsViewModelProvider';
}

/// Owns this screen’s reads, actions and navigation effects.

abstract class _$StockReservationsViewModel extends $Notifier<StockReservationsViewState> {
  late final _$args = ref.$arg as int;
  int get ownerOrgId => _$args;

  StockReservationsViewState build(int ownerOrgId);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
