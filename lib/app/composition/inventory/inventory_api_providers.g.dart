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
    r'911014e1dcdd9b7a4b93c6e830a2d87a3b39d71f';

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

/// Composes unavailable updates while the replacement inventory API is pending.

@ProviderFor(inventoryRemoteSubmissionService)
final inventoryRemoteSubmissionServiceProvider =
    InventoryRemoteSubmissionServiceProvider._();

/// Composes unavailable updates while the replacement inventory API is pending.

final class InventoryRemoteSubmissionServiceProvider
    extends
        $FunctionalProvider<
          InventoryRemoteSubmissionService,
          InventoryRemoteSubmissionService,
          InventoryRemoteSubmissionService
        >
    with $Provider<InventoryRemoteSubmissionService> {
  /// Composes unavailable updates while the replacement inventory API is pending.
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
    r'6cb07a05363fe95f5bf0621ae55758ca580e7b9b';
