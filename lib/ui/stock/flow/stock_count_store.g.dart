// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_count_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the selected count, cancellation and the current update's retry identity.

@ProviderFor(StockCountStore)
final stockCountStoreProvider = StockCountStoreProvider._();

/// Owns the selected count, cancellation and the current update's retry identity.
final class StockCountStoreProvider extends $NotifierProvider<StockCountStore, StockCountState> {
  /// Owns the selected count, cancellation and the current update's retry identity.
  StockCountStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stockCountStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockCountStoreHash();

  @$internal
  @override
  StockCountStore create() => StockCountStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockCountState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockCountState>(value));
  }
}

String _$stockCountStoreHash() => r'f6b2eb7c768e16c2c07ffdfea5f3841b084ad555';

/// Owns the selected count, cancellation and the current update's retry identity.

abstract class _$StockCountStore extends $Notifier<StockCountState> {
  StockCountState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StockCountState, StockCountState>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<StockCountState, StockCountState>, StockCountState, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}
