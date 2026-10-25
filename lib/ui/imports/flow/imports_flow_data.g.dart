// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'imports_flow_data.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Observes a child only while its parent explicitly owns its logical lifetime.

@ProviderFor(importsFlowData)
final importsFlowDataProvider = ImportsFlowDataProvider._();

/// Observes a child only while its parent explicitly owns its logical lifetime.

final class ImportsFlowDataProvider extends $FunctionalProvider<ImportsFlowData, ImportsFlowData, ImportsFlowData>
    with $Provider<ImportsFlowData> {
  /// Observes a child only while its parent explicitly owns its logical lifetime.
  ImportsFlowDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importsFlowDataProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importsFlowDataHash();

  @$internal
  @override
  $ProviderElement<ImportsFlowData> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  ImportsFlowData create(Ref ref) {
    return importsFlowData(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportsFlowData value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ImportsFlowData>(value));
  }
}

String _$importsFlowDataHash() => r'10a412b42fcee2ad78b078bf2473c3af152f8d18';
