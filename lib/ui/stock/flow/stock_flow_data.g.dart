// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_flow_data.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Observes a child only while its parent explicitly owns its logical lifetime.

@ProviderFor(stockFlowData)
final stockFlowDataProvider = StockFlowDataProvider._();

/// Observes a child only while its parent explicitly owns its logical lifetime.

final class StockFlowDataProvider extends $FunctionalProvider<StockFlowData, StockFlowData, StockFlowData>
    with $Provider<StockFlowData> {
  /// Observes a child only while its parent explicitly owns its logical lifetime.
  StockFlowDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'stockFlowDataProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$stockFlowDataHash();

  @$internal
  @override
  $ProviderElement<StockFlowData> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  StockFlowData create(Ref ref) {
    return stockFlowData(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StockFlowData value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<StockFlowData>(value));
  }
}

String _$stockFlowDataHash() => r'1549fb9d7b69504526f43019a74c26eccde6d240';
