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
    r'557ba9e46ca4b993f7364a5ae51ceff4fe9dd18a';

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
    r'e7c765ada3b2484e955e452cb40cb4c2ccf43c79';

@ProviderFor(submitInventoryUseCase)
final submitInventoryUseCaseProvider = SubmitInventoryUseCaseProvider._();

final class SubmitInventoryUseCaseProvider
    extends
        $FunctionalProvider<
          SubmitInventoryUseCase,
          SubmitInventoryUseCase,
          SubmitInventoryUseCase
        >
    with $Provider<SubmitInventoryUseCase> {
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

@ProviderFor(inventorySubmissionContext)
final inventorySubmissionContextProvider =
    InventorySubmissionContextProvider._();

final class InventorySubmissionContextProvider
    extends
        $FunctionalProvider<
          InventorySubmissionContext,
          InventorySubmissionContext,
          InventorySubmissionContext
        >
    with $Provider<InventorySubmissionContext> {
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
