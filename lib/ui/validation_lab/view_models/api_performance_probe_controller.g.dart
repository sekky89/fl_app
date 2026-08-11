// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_performance_probe_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ApiPerformanceProbeController)
final apiPerformanceProbeControllerProvider =
    ApiPerformanceProbeControllerProvider._();

final class ApiPerformanceProbeControllerProvider
    extends
        $NotifierProvider<
          ApiPerformanceProbeController,
          ApiPerformanceProbeState
        > {
  ApiPerformanceProbeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiPerformanceProbeControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiPerformanceProbeControllerHash();

  @$internal
  @override
  ApiPerformanceProbeController create() => ApiPerformanceProbeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiPerformanceProbeState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiPerformanceProbeState>(value),
    );
  }
}

String _$apiPerformanceProbeControllerHash() =>
    r'c4c969a253b5442dc041001d936320de27f81a46';

abstract class _$ApiPerformanceProbeController
    extends $Notifier<ApiPerformanceProbeState> {
  ApiPerformanceProbeState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<ApiPerformanceProbeState, ApiPerformanceProbeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ApiPerformanceProbeState, ApiPerformanceProbeState>,
              ApiPerformanceProbeState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
