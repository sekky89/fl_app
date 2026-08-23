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
