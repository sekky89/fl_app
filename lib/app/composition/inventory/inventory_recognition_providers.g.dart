// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_recognition_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// SDK-neutral recognition session selected by the app composition root.

@ProviderFor(inventoryRecognitionSession)
final inventoryRecognitionSessionProvider =
    InventoryRecognitionSessionProvider._();

/// SDK-neutral recognition session selected by the app composition root.

final class InventoryRecognitionSessionProvider
    extends
        $FunctionalProvider<
          ImageRecognitionSession,
          ImageRecognitionSession,
          ImageRecognitionSession
        >
    with $Provider<ImageRecognitionSession> {
  /// SDK-neutral recognition session selected by the app composition root.
  InventoryRecognitionSessionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryRecognitionSessionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryRecognitionSessionHash();

  @$internal
  @override
  $ProviderElement<ImageRecognitionSession> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ImageRecognitionSession create(Ref ref) {
    return inventoryRecognitionSession(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImageRecognitionSession value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImageRecognitionSession>(value),
    );
  }
}

String _$inventoryRecognitionSessionHash() =>
    r'453972cd6d6c36dceb2c02c423f4159a65f476cd';

/// Adapts SDK-neutral recognition results to inventory business values.

@ProviderFor(inventoryRecognitionAdapter)
final inventoryRecognitionAdapterProvider =
    InventoryRecognitionAdapterProvider._();

/// Adapts SDK-neutral recognition results to inventory business values.

final class InventoryRecognitionAdapterProvider
    extends
        $FunctionalProvider<
          InventoryRecognitionAdapter,
          InventoryRecognitionAdapter,
          InventoryRecognitionAdapter
        >
    with $Provider<InventoryRecognitionAdapter> {
  /// Adapts SDK-neutral recognition results to inventory business values.
  InventoryRecognitionAdapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryRecognitionAdapterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryRecognitionAdapterHash();

  @$internal
  @override
  $ProviderElement<InventoryRecognitionAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryRecognitionAdapter create(Ref ref) {
    return inventoryRecognitionAdapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryRecognitionAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryRecognitionAdapter>(value),
    );
  }
}

String _$inventoryRecognitionAdapterHash() =>
    r'95613a1cf1cac7d1c1b648a025fac489106d4206';

/// Optional deterministic controls available only for validation fixtures.

@ProviderFor(inventoryRecognitionFixtureControl)
final inventoryRecognitionFixtureControlProvider =
    InventoryRecognitionFixtureControlProvider._();

/// Optional deterministic controls available only for validation fixtures.

final class InventoryRecognitionFixtureControlProvider
    extends
        $FunctionalProvider<
          InventoryRecognitionFixtureControl?,
          InventoryRecognitionFixtureControl?,
          InventoryRecognitionFixtureControl?
        >
    with $Provider<InventoryRecognitionFixtureControl?> {
  /// Optional deterministic controls available only for validation fixtures.
  InventoryRecognitionFixtureControlProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryRecognitionFixtureControlProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$inventoryRecognitionFixtureControlHash();

  @$internal
  @override
  $ProviderElement<InventoryRecognitionFixtureControl?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryRecognitionFixtureControl? create(Ref ref) {
    return inventoryRecognitionFixtureControl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryRecognitionFixtureControl? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryRecognitionFixtureControl?>(
        value,
      ),
    );
  }
}

String _$inventoryRecognitionFixtureControlHash() =>
    r'c6379f9178dd1d1381fd367758a767fbfb5b19d5';
