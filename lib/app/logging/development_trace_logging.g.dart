// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'development_trace_logging.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(developmentTraceRuntime)
final developmentTraceRuntimeProvider = DevelopmentTraceRuntimeProvider._();

final class DevelopmentTraceRuntimeProvider
    extends $FunctionalProvider<DevelopmentTraceRuntime?, DevelopmentTraceRuntime?, DevelopmentTraceRuntime?>
    with $Provider<DevelopmentTraceRuntime?> {
  DevelopmentTraceRuntimeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'developmentTraceRuntimeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$developmentTraceRuntimeHash();

  @$internal
  @override
  $ProviderElement<DevelopmentTraceRuntime?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  DevelopmentTraceRuntime? create(Ref ref) {
    return developmentTraceRuntime(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DevelopmentTraceRuntime? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<DevelopmentTraceRuntime?>(value));
  }
}

String _$developmentTraceRuntimeHash() => r'7173cd23fcef3186478c285b83aad0520a51ea98';
