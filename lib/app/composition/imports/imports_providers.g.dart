// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The imports flow's independent access boundary.

@ProviderFor(importsRepository)
final importsRepositoryProvider = ImportsRepositoryProvider._();

/// The imports flow's independent access boundary.

final class ImportsRepositoryProvider
    extends
        $FunctionalProvider<
          ImportsRepository,
          ImportsRepository,
          ImportsRepository
        >
    with $Provider<ImportsRepository> {
  /// The imports flow's independent access boundary.
  ImportsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ImportsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ImportsRepository create(Ref ref) {
    return importsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImportsRepository>(value),
    );
  }
}

String _$importsRepositoryHash() => r'f96172500ba3ea326913adf9759bcf6fe4fc3737';

/// Supplies identities retained by the flow for explicit retries.

@ProviderFor(importsOperationIdFactory)
final importsOperationIdFactoryProvider = ImportsOperationIdFactoryProvider._();

/// Supplies identities retained by the flow for explicit retries.

final class ImportsOperationIdFactoryProvider
    extends
        $FunctionalProvider<
          LogisticsOperationIdFactory,
          LogisticsOperationIdFactory,
          LogisticsOperationIdFactory
        >
    with $Provider<LogisticsOperationIdFactory> {
  /// Supplies identities retained by the flow for explicit retries.
  ImportsOperationIdFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importsOperationIdFactoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importsOperationIdFactoryHash();

  @$internal
  @override
  $ProviderElement<LogisticsOperationIdFactory> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LogisticsOperationIdFactory create(Ref ref) {
    return importsOperationIdFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsOperationIdFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LogisticsOperationIdFactory>(value),
    );
  }
}

String _$importsOperationIdFactoryHash() =>
    r'e16c6d89aaebd7a2c297c08ad32466f3bc2938bd';
