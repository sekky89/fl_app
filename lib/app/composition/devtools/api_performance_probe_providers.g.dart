// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_performance_probe_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(measuredApiClientFactory)
final measuredApiClientFactoryProvider = MeasuredApiClientFactoryProvider._();

final class MeasuredApiClientFactoryProvider
    extends
        $FunctionalProvider<
          MeasuredApiClientFactory,
          MeasuredApiClientFactory,
          MeasuredApiClientFactory
        >
    with $Provider<MeasuredApiClientFactory> {
  MeasuredApiClientFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'measuredApiClientFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$measuredApiClientFactoryHash();

  @$internal
  @override
  $ProviderElement<MeasuredApiClientFactory> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MeasuredApiClientFactory create(Ref ref) {
    return measuredApiClientFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MeasuredApiClientFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MeasuredApiClientFactory>(value),
    );
  }
}

String _$measuredApiClientFactoryHash() =>
    r'7063c3c75a4fb757bdd46a512ac2c721ada3d8fa';

@ProviderFor(apiPerformanceProbeRunner)
final apiPerformanceProbeRunnerProvider = ApiPerformanceProbeRunnerProvider._();

final class ApiPerformanceProbeRunnerProvider
    extends
        $FunctionalProvider<
          ApiPerformanceProbeRunner,
          ApiPerformanceProbeRunner,
          ApiPerformanceProbeRunner
        >
    with $Provider<ApiPerformanceProbeRunner> {
  ApiPerformanceProbeRunnerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiPerformanceProbeRunnerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiPerformanceProbeRunnerHash();

  @$internal
  @override
  $ProviderElement<ApiPerformanceProbeRunner> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ApiPerformanceProbeRunner create(Ref ref) {
    return apiPerformanceProbeRunner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiPerformanceProbeRunner value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiPerformanceProbeRunner>(value),
    );
  }
}

String _$apiPerformanceProbeRunnerHash() =>
    r'f0b49259e0e89092d176c8fa02d89fb89694dc02';
