// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_submission_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(configuredInventorySubmissionContext)
final configuredInventorySubmissionContextProvider =
    ConfiguredInventorySubmissionContextProvider._();

final class ConfiguredInventorySubmissionContextProvider
    extends
        $FunctionalProvider<
          InventorySubmissionContext,
          InventorySubmissionContext,
          InventorySubmissionContext
        >
    with $Provider<InventorySubmissionContext> {
  ConfiguredInventorySubmissionContextProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'configuredInventorySubmissionContextProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$configuredInventorySubmissionContextHash();

  @$internal
  @override
  $ProviderElement<InventorySubmissionContext> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventorySubmissionContext create(Ref ref) {
    return configuredInventorySubmissionContext(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventorySubmissionContext value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventorySubmissionContext>(value),
    );
  }
}

String _$configuredInventorySubmissionContextHash() =>
    r'b6994435cb18771e469eb504803178f1cbcebc47';

@ProviderFor(inventorySubmissionUseCase)
final inventorySubmissionUseCaseProvider =
    InventorySubmissionUseCaseProvider._();

final class InventorySubmissionUseCaseProvider
    extends
        $FunctionalProvider<
          SubmitInventoryUseCase,
          SubmitInventoryUseCase,
          SubmitInventoryUseCase
        >
    with $Provider<SubmitInventoryUseCase> {
  InventorySubmissionUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventorySubmissionUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventorySubmissionUseCaseHash();

  @$internal
  @override
  $ProviderElement<SubmitInventoryUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SubmitInventoryUseCase create(Ref ref) {
    return inventorySubmissionUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubmitInventoryUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubmitInventoryUseCase>(value),
    );
  }
}

String _$inventorySubmissionUseCaseHash() =>
    r'f8d1e01e9f63de0fd83a2c7884f841f0adf38759';

/// Application action consumed by the Inventory flow state owner.

@ProviderFor(submitInventoryUseCase)
final submitInventoryUseCaseProvider = SubmitInventoryUseCaseProvider._();

/// Application action consumed by the Inventory flow state owner.

final class SubmitInventoryUseCaseProvider
    extends
        $FunctionalProvider<
          SubmitInventoryUseCase,
          SubmitInventoryUseCase,
          SubmitInventoryUseCase
        >
    with $Provider<SubmitInventoryUseCase> {
  /// Application action consumed by the Inventory flow state owner.
  SubmitInventoryUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'submitInventoryUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$submitInventoryUseCaseHash();

  @$internal
  @override
  $ProviderElement<SubmitInventoryUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SubmitInventoryUseCase create(Ref ref) {
    return submitInventoryUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubmitInventoryUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubmitInventoryUseCase>(value),
    );
  }
}

String _$submitInventoryUseCaseHash() =>
    r'08b164b5185723bcaf63455898aaeb4ff4d67b1f';

/// Login-session metadata consumed when the Inventory flow submits.

@ProviderFor(inventorySubmissionContext)
final inventorySubmissionContextProvider =
    InventorySubmissionContextProvider._();

/// Login-session metadata consumed when the Inventory flow submits.

final class InventorySubmissionContextProvider
    extends
        $FunctionalProvider<
          InventorySubmissionContext,
          InventorySubmissionContext,
          InventorySubmissionContext
        >
    with $Provider<InventorySubmissionContext> {
  /// Login-session metadata consumed when the Inventory flow submits.
  InventorySubmissionContextProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventorySubmissionContextProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventorySubmissionContextHash();

  @$internal
  @override
  $ProviderElement<InventorySubmissionContext> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventorySubmissionContext create(Ref ref) {
    return inventorySubmissionContext(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventorySubmissionContext value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventorySubmissionContext>(value),
    );
  }
}

String _$inventorySubmissionContextHash() =>
    r'fde6fab3082011d3ad6fda268ec1fae089c8dc02';
