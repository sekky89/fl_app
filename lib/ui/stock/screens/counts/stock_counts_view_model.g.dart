// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_counts_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen’s reads, actions and navigation effects.

@ProviderFor(StockCountsViewModel)
final stockCountsViewModelProvider = StockCountsViewModelFamily._();

/// Owns this screen’s reads, actions and navigation effects.
final class StockCountsViewModelProvider extends $NotifierProvider<StockCountsViewModel, StockCountsViewState> {
  /// Owns this screen’s reads, actions and navigation effects.
  StockCountsViewModelProvider._({
    required StockCountsViewModelFamily super.from,
    required (int, {int? stockId, int? countId}) super.argument,
  }) : super(
         retry: null,
         name: r'stockCountsViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$stockCountsViewModelHash();

  @override
  String toString() {
    return r'stockCountsViewModelProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  StockCountsViewModel create() => StockCountsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockCountsViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockCountsViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is StockCountsViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$stockCountsViewModelHash() => r'2a9bea35c87a7dcb5d7e401a17685be5ac12a5b2';

/// Owns this screen’s reads, actions and navigation effects.

final class StockCountsViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          StockCountsViewModel,
          StockCountsViewState,
          StockCountsViewState,
          StockCountsViewState,
          (int, {int? stockId, int? countId})
        > {
  StockCountsViewModelFamily._()
    : super(
        retry: null,
        name: r'stockCountsViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns this screen’s reads, actions and navigation effects.

  StockCountsViewModelProvider call(int ownerOrgId, {int? stockId, int? countId}) =>
      StockCountsViewModelProvider._(argument: (ownerOrgId, stockId: stockId, countId: countId), from: this);

  @override
  String toString() => r'stockCountsViewModelProvider';
}

/// Owns this screen’s reads, actions and navigation effects.

abstract class _$StockCountsViewModel extends $Notifier<StockCountsViewState> {
  late final _$args = ref.$arg as (int, {int? stockId, int? countId});
  int get ownerOrgId => _$args.$1;
  int? get stockId => _$args.stockId;
  int? get countId => _$args.countId;

  StockCountsViewState build(int ownerOrgId, {int? stockId, int? countId});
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
    return element.handleCreate(ref, () => build(_$args.$1, stockId: _$args.stockId, countId: _$args.countId));
  }
}
