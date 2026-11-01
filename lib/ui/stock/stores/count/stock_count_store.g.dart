// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_count_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the selected count, cancellation and the current update's retry identity.

@ProviderFor(StockCountStore)
final stockCountStoreProvider = StockCountStoreFamily._();

/// Owns the selected count, cancellation and the current update's retry identity.
final class StockCountStoreProvider extends $NotifierProvider<StockCountStore, StockCountState> {
  /// Owns the selected count, cancellation and the current update's retry identity.
  StockCountStoreProvider._({
    required StockCountStoreFamily super.from,
    required (int, {int? stockId, int? countId}) super.argument,
  }) : super(
         retry: null,
         name: r'stockCountStoreProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$stockCountStoreHash();

  @override
  String toString() {
    return r'stockCountStoreProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  StockCountStore create() => StockCountStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockCountState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockCountState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is StockCountStoreProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$stockCountStoreHash() => r'b5ed1c93db0fc113f5a8f9da9c8674a2e47d6387';

/// Owns the selected count, cancellation and the current update's retry identity.

final class StockCountStoreFamily extends $Family
    with
        $ClassFamilyOverride<
          StockCountStore,
          StockCountState,
          StockCountState,
          StockCountState,
          (int, {int? stockId, int? countId})
        > {
  StockCountStoreFamily._()
    : super(
        retry: null,
        name: r'stockCountStoreProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns the selected count, cancellation and the current update's retry identity.

  StockCountStoreProvider call(int ownerOrgId, {int? stockId, int? countId}) =>
      StockCountStoreProvider._(argument: (ownerOrgId, stockId: stockId, countId: countId), from: this);

  @override
  String toString() => r'stockCountStoreProvider';
}

/// Owns the selected count, cancellation and the current update's retry identity.

abstract class _$StockCountStore extends $Notifier<StockCountState> {
  late final _$args = ref.$arg as (int, {int? stockId, int? countId});
  int get ownerOrgId => _$args.$1;
  int? get stockId => _$args.stockId;
  int? get countId => _$args.countId;

  StockCountState build(int ownerOrgId, {int? stockId, int? countId});
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StockCountState, StockCountState>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<StockCountState, StockCountState>, StockCountState, Object?, Object?>;
    return element.handleCreate(ref, () => build(_$args.$1, stockId: _$args.stockId, countId: _$args.countId));
  }
}

/// Keeps one count alive only while a screen consumes its contract.

@ProviderFor(stockCountAccess)
final stockCountAccessProvider = StockCountAccessFamily._();

/// Keeps one count alive only while a screen consumes its contract.

final class StockCountAccessProvider extends $FunctionalProvider<StockCountAccess, StockCountAccess, StockCountAccess>
    with $Provider<StockCountAccess> {
  /// Keeps one count alive only while a screen consumes its contract.
  StockCountAccessProvider._({
    required StockCountAccessFamily super.from,
    required (int, {int? stockId, int? countId}) super.argument,
  }) : super(
         retry: null,
         name: r'stockCountAccessProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$stockCountAccessHash();

  @override
  String toString() {
    return r'stockCountAccessProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $ProviderElement<StockCountAccess> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  StockCountAccess create(Ref ref) {
    final argument = this.argument as (int, {int? stockId, int? countId});
    return stockCountAccess(ref, argument.$1, stockId: argument.stockId, countId: argument.countId);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockCountAccess value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockCountAccess>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is StockCountAccessProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$stockCountAccessHash() => r'7ff8de41eb95db0ba43795962d28f2f5ae72c436';

/// Keeps one count alive only while a screen consumes its contract.

final class StockCountAccessFamily extends $Family
    with $FunctionalFamilyOverride<StockCountAccess, (int, {int? stockId, int? countId})> {
  StockCountAccessFamily._()
    : super(
        retry: null,
        name: r'stockCountAccessProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Keeps one count alive only while a screen consumes its contract.

  StockCountAccessProvider call(int ownerOrgId, {int? stockId, int? countId}) =>
      StockCountAccessProvider._(argument: (ownerOrgId, stockId: stockId, countId: countId), from: this);

  @override
  String toString() => r'stockCountAccessProvider';
}
