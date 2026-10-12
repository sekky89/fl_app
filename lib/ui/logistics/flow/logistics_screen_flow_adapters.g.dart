// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logistics_screen_flow_adapters.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Logistics hub data.

@ProviderFor(logisticsHubData)
final logisticsHubDataProvider = LogisticsHubDataProvider._();

/// Logistics hub data.

final class LogisticsHubDataProvider extends $FunctionalProvider<LogisticsHubData, LogisticsHubData, LogisticsHubData>
    with $Provider<LogisticsHubData> {
  /// Logistics hub data.
  LogisticsHubDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsHubDataProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsHubDataHash();

  @$internal
  @override
  $ProviderElement<LogisticsHubData> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LogisticsHubData create(Ref ref) {
    return logisticsHubData(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsHubData value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LogisticsHubData>(value));
  }
}

String _$logisticsHubDataHash() => r'3b9e60a1f496643d595cb51db9aabd9b6cb5ceb4';

/// Logistics work data.

@ProviderFor(logisticsWorkData)
final logisticsWorkDataProvider = LogisticsWorkDataProvider._();

/// Logistics work data.

final class LogisticsWorkDataProvider
    extends $FunctionalProvider<LogisticsWorkData, LogisticsWorkData, LogisticsWorkData>
    with $Provider<LogisticsWorkData> {
  /// Logistics work data.
  LogisticsWorkDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsWorkDataProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsWorkDataHash();

  @$internal
  @override
  $ProviderElement<LogisticsWorkData> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LogisticsWorkData create(Ref ref) {
    return logisticsWorkData(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsWorkData value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LogisticsWorkData>(value));
  }
}

String _$logisticsWorkDataHash() => r'08992f2ca3aaf83bc35e4073cd0213ac562015ee';

/// Logistics hub flow.

@ProviderFor(logisticsHubFlow)
final logisticsHubFlowProvider = LogisticsHubFlowProvider._();

/// Logistics hub flow.

final class LogisticsHubFlowProvider
    extends $FunctionalProvider<LogisticsHubFlowContract, LogisticsHubFlowContract, LogisticsHubFlowContract>
    with $Provider<LogisticsHubFlowContract> {
  /// Logistics hub flow.
  LogisticsHubFlowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsHubFlowProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsHubFlowHash();

  @$internal
  @override
  $ProviderElement<LogisticsHubFlowContract> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LogisticsHubFlowContract create(Ref ref) {
    return logisticsHubFlow(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsHubFlowContract value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LogisticsHubFlowContract>(value));
  }
}

String _$logisticsHubFlowHash() => r'82c018ea0693340512d863570507b7edf214a70d';

/// Logistics work flow.

@ProviderFor(logisticsWorkFlow)
final logisticsWorkFlowProvider = LogisticsWorkFlowProvider._();

/// Logistics work flow.

final class LogisticsWorkFlowProvider
    extends $FunctionalProvider<LogisticsWorkFlowContract, LogisticsWorkFlowContract, LogisticsWorkFlowContract>
    with $Provider<LogisticsWorkFlowContract> {
  /// Logistics work flow.
  LogisticsWorkFlowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logisticsWorkFlowProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logisticsWorkFlowHash();

  @$internal
  @override
  $ProviderElement<LogisticsWorkFlowContract> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LogisticsWorkFlowContract create(Ref ref) {
    return logisticsWorkFlow(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogisticsWorkFlowContract value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LogisticsWorkFlowContract>(value));
  }
}

String _$logisticsWorkFlowHash() => r'8384dfad917887e256819c191c88196590be2777';
