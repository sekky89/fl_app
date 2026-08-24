// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_api_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the generated client for one active validation session.

@ProviderFor(inventoryApiClient)
final inventoryApiClientProvider = InventoryApiClientProvider._();

/// Owns the generated client for one active validation session.

final class InventoryApiClientProvider
    extends
        $FunctionalProvider<
          ApiClientConnection?,
          ApiClientConnection?,
          ApiClientConnection?
        >
    with $Provider<ApiClientConnection?> {
  /// Owns the generated client for one active validation session.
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
  $ProviderElement<ApiClientConnection?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ApiClientConnection? create(Ref ref) {
    return inventoryApiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiClientConnection? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiClientConnection?>(value),
    );
  }
}

String _$inventoryApiClientHash() =>
    r'd2ca3e4bf051ec334fd8d3340de00cc0e1c5b43e';

@ProviderFor(inventoryApiAcceptLanguage)
final inventoryApiAcceptLanguageProvider =
    InventoryApiAcceptLanguageProvider._();

final class InventoryApiAcceptLanguageProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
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

@ProviderFor(inventoryApiReadHeaders)
final inventoryApiReadHeadersProvider = InventoryApiReadHeadersProvider._();

final class InventoryApiReadHeadersProvider
    extends
        $FunctionalProvider<
          Map<String, dynamic>,
          Map<String, dynamic>,
          Map<String, dynamic>
        >
    with $Provider<Map<String, dynamic>> {
  InventoryApiReadHeadersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryApiReadHeadersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryApiReadHeadersHash();

  @$internal
  @override
  $ProviderElement<Map<String, dynamic>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<String, dynamic> create(Ref ref) {
    return inventoryApiReadHeaders(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, dynamic> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, dynamic>>(value),
    );
  }
}

String _$inventoryApiReadHeadersHash() =>
    r'5599a38dcf2703e8cad3f9414f9de6aa94daeb28';

@ProviderFor(inventoryApiSubmissionHeaders)
final inventoryApiSubmissionHeadersProvider =
    InventoryApiSubmissionHeadersProvider._();

final class InventoryApiSubmissionHeadersProvider
    extends
        $FunctionalProvider<
          Map<String, dynamic>,
          Map<String, dynamic>,
          Map<String, dynamic>
        >
    with $Provider<Map<String, dynamic>> {
  InventoryApiSubmissionHeadersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryApiSubmissionHeadersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryApiSubmissionHeadersHash();

  @$internal
  @override
  $ProviderElement<Map<String, dynamic>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Map<String, dynamic> create(Ref ref) {
    return inventoryApiSubmissionHeaders(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, dynamic> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, dynamic>>(value),
    );
  }
}

String _$inventoryApiSubmissionHeadersHash() =>
    r'755e5de59e4025d4266d5f6872223432c0cc61e7';

@ProviderFor(inventoryRemoteSubmissionService)
final inventoryRemoteSubmissionServiceProvider =
    InventoryRemoteSubmissionServiceProvider._();

final class InventoryRemoteSubmissionServiceProvider
    extends
        $FunctionalProvider<
          InventoryRemoteSubmissionService,
          InventoryRemoteSubmissionService,
          InventoryRemoteSubmissionService
        >
    with $Provider<InventoryRemoteSubmissionService> {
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
    r'd42a241a5a63e904d24e0cac1e5e5e60c45e04e7';
