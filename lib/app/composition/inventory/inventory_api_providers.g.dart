// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_api_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the generated API client for the active application configuration.

@ProviderFor(inventoryApiClient)
final inventoryApiClientProvider = InventoryApiClientProvider._();

/// Owns the generated API client for the active application configuration.

final class InventoryApiClientProvider
    extends
        $FunctionalProvider<
          ApiClientConnection,
          ApiClientConnection,
          ApiClientConnection
        >
    with $Provider<ApiClientConnection> {
  /// Owns the generated API client for the active application configuration.
  InventoryApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryApiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryApiClientHash();

  @$internal
  @override
  $ProviderElement<ApiClientConnection> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ApiClientConnection create(Ref ref) {
    return inventoryApiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiClientConnection value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiClientConnection>(value),
    );
  }
}

String _$inventoryApiClientHash() =>
    r'40277b2e57310af01c5b5aa41ac7d88dfba1cd50';

/// Keeps inventory HTTP requests aligned with the resolved application language.

@ProviderFor(inventoryApiAcceptLanguage)
final inventoryApiAcceptLanguageProvider =
    InventoryApiAcceptLanguageProvider._();

/// Keeps inventory HTTP requests aligned with the resolved application language.

final class InventoryApiAcceptLanguageProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// Keeps inventory HTTP requests aligned with the resolved application language.
  InventoryApiAcceptLanguageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryApiAcceptLanguageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryApiAcceptLanguageHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return inventoryApiAcceptLanguage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$inventoryApiAcceptLanguageHash() =>
    r'7ec7831c91ad429322a6c49c8f9e7902fadfa8d3';

/// Composes remote inventory updates from the configured client and language.

@ProviderFor(inventoryRemoteSubmissionService)
final inventoryRemoteSubmissionServiceProvider =
    InventoryRemoteSubmissionServiceProvider._();

/// Composes remote inventory updates from the configured client and language.

final class InventoryRemoteSubmissionServiceProvider
    extends
        $FunctionalProvider<
          InventoryRemoteSubmissionService,
          InventoryRemoteSubmissionService,
          InventoryRemoteSubmissionService
        >
    with $Provider<InventoryRemoteSubmissionService> {
  /// Composes remote inventory updates from the configured client and language.
  InventoryRemoteSubmissionServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryRemoteSubmissionServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryRemoteSubmissionServiceHash();

  @$internal
  @override
  $ProviderElement<InventoryRemoteSubmissionService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryRemoteSubmissionService create(Ref ref) {
    return inventoryRemoteSubmissionService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryRemoteSubmissionService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryRemoteSubmissionService>(
        value,
      ),
    );
  }
}

String _$inventoryRemoteSubmissionServiceHash() =>
    r'48e4ba68c6d53c58fd6b47bb8b8643b5330eb0bc';
