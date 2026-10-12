// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the stock flow and its retry identities.

@ProviderFor(StockFlowStore)
final stockFlowStoreProvider = StockFlowStoreProvider._();

/// Owns the stock flow and its retry identities.
final class StockFlowStoreProvider
    extends $NotifierProvider<StockFlowStore, StockFlowState> {
  /// Owns the stock flow and its retry identities.
  StockFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stockFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockFlowStoreHash();

  @$internal
  @override
  StockFlowStore create() => StockFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StockFlowState>(value),
    );
  }
}

String _$stockFlowStoreHash() => r'ec9b399c1c1f546fbfa1e9eb14a822c580c311d4';

/// Owns the stock flow and its retry identities.

abstract class _$StockFlowStore extends $Notifier<StockFlowState> {
  StockFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StockFlowState, StockFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StockFlowState, StockFlowState>,
              StockFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
