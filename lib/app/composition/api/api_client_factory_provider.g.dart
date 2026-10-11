// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_client_factory_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Supplies the common API transport policy for one app configuration.

@ProviderFor(apiClientFactory)
final apiClientFactoryProvider = ApiClientFactoryFamily._();

/// Supplies the common API transport policy for one app configuration.

final class ApiClientFactoryProvider
    extends
        $FunctionalProvider<
          ApiClientFactory,
          ApiClientFactory,
          ApiClientFactory
        >
    with $Provider<ApiClientFactory> {
  /// Supplies the common API transport policy for one app configuration.
  ApiClientFactoryProvider._({
    required ApiClientFactoryFamily super.from,
    required AppConfig super.argument,
  }) : super(
         retry: null,
         name: r'apiClientFactoryProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$apiClientFactoryHash();

  @override
  String toString() {
    return r'apiClientFactoryProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<ApiClientFactory> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ApiClientFactory create(Ref ref) {
    final argument = this.argument as AppConfig;
    return apiClientFactory(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiClientFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiClientFactory>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ApiClientFactoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$apiClientFactoryHash() => r'2da59da71fc4330854392b11e2e5e40b77740fad';

/// Supplies the common API transport policy for one app configuration.

final class ApiClientFactoryFamily extends $Family
    with $FunctionalFamilyOverride<ApiClientFactory, AppConfig> {
  ApiClientFactoryFamily._()
    : super(
        retry: null,
        name: r'apiClientFactoryProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Supplies the common API transport policy for one app configuration.

  ApiClientFactoryProvider call(AppConfig configuration) =>
      ApiClientFactoryProvider._(argument: configuration, from: this);

  @override
  String toString() => r'apiClientFactoryProvider';
}
