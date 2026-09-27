// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_screen_flow_binding.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Selects the screen-facing implementation for this flow instance.

@ProviderFor(inventoryShelfSelectionFlowPort)
final inventoryShelfSelectionFlowPortProvider =
    InventoryShelfSelectionFlowPortFamily._();

/// Selects the screen-facing implementation for this flow instance.

final class InventoryShelfSelectionFlowPortProvider
    extends
        $FunctionalProvider<
          InventoryShelfSelectionFlowPort,
          InventoryShelfSelectionFlowPort,
          InventoryShelfSelectionFlowPort
        >
    with $Provider<InventoryShelfSelectionFlowPort> {
  /// Selects the screen-facing implementation for this flow instance.
  InventoryShelfSelectionFlowPortProvider._({
    required InventoryShelfSelectionFlowPortFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryShelfSelectionFlowPortProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryShelfSelectionFlowPortHash();

  @override
  String toString() {
    return r'inventoryShelfSelectionFlowPortProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<InventoryShelfSelectionFlowPort> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryShelfSelectionFlowPort create(Ref ref) {
    final argument = this.argument as FlowInstanceId;
    return inventoryShelfSelectionFlowPort(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryShelfSelectionFlowPort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryShelfSelectionFlowPort>(
        value,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryShelfSelectionFlowPortProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryShelfSelectionFlowPortHash() =>
    r'609b61c8e5bb7d174585913f274df0fff48b84df';

/// Selects the screen-facing implementation for this flow instance.

final class InventoryShelfSelectionFlowPortFamily extends $Family
    with
        $FunctionalFamilyOverride<
          InventoryShelfSelectionFlowPort,
          FlowInstanceId
        > {
  InventoryShelfSelectionFlowPortFamily._()
    : super(
        retry: null,
        name: r'inventoryShelfSelectionFlowPortProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Selects the screen-facing implementation for this flow instance.

  InventoryShelfSelectionFlowPortProvider call(FlowInstanceId flowId) =>
      InventoryShelfSelectionFlowPortProvider._(argument: flowId, from: this);

  @override
  String toString() => r'inventoryShelfSelectionFlowPortProvider';
}

@ProviderFor(inventoryCountingFlowPort)
final inventoryCountingFlowPortProvider = InventoryCountingFlowPortFamily._();

final class InventoryCountingFlowPortProvider
    extends
        $FunctionalProvider<
          InventoryCountingFlowPort,
          InventoryCountingFlowPort,
          InventoryCountingFlowPort
        >
    with $Provider<InventoryCountingFlowPort> {
  InventoryCountingFlowPortProvider._({
    required InventoryCountingFlowPortFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryCountingFlowPortProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryCountingFlowPortHash();

  @override
  String toString() {
    return r'inventoryCountingFlowPortProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<InventoryCountingFlowPort> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryCountingFlowPort create(Ref ref) {
    final argument = this.argument as FlowInstanceId;
    return inventoryCountingFlowPort(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryCountingFlowPort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryCountingFlowPort>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryCountingFlowPortProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryCountingFlowPortHash() =>
    r'07e7433399c21a8c9687f5b587c677ab524ea97d';

final class InventoryCountingFlowPortFamily extends $Family
    with $FunctionalFamilyOverride<InventoryCountingFlowPort, FlowInstanceId> {
  InventoryCountingFlowPortFamily._()
    : super(
        retry: null,
        name: r'inventoryCountingFlowPortProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InventoryCountingFlowPortProvider call(FlowInstanceId flowId) =>
      InventoryCountingFlowPortProvider._(argument: flowId, from: this);

  @override
  String toString() => r'inventoryCountingFlowPortProvider';
}

@ProviderFor(inventoryReviewFlowPort)
final inventoryReviewFlowPortProvider = InventoryReviewFlowPortFamily._();

final class InventoryReviewFlowPortProvider
    extends
        $FunctionalProvider<
          InventoryReviewFlowPort,
          InventoryReviewFlowPort,
          InventoryReviewFlowPort
        >
    with $Provider<InventoryReviewFlowPort> {
  InventoryReviewFlowPortProvider._({
    required InventoryReviewFlowPortFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryReviewFlowPortProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryReviewFlowPortHash();

  @override
  String toString() {
    return r'inventoryReviewFlowPortProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<InventoryReviewFlowPort> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryReviewFlowPort create(Ref ref) {
    final argument = this.argument as FlowInstanceId;
    return inventoryReviewFlowPort(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryReviewFlowPort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryReviewFlowPort>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryReviewFlowPortProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryReviewFlowPortHash() =>
    r'6a7b0f8ac034f640ee403819a9eb494897f51402';

final class InventoryReviewFlowPortFamily extends $Family
    with $FunctionalFamilyOverride<InventoryReviewFlowPort, FlowInstanceId> {
  InventoryReviewFlowPortFamily._()
    : super(
        retry: null,
        name: r'inventoryReviewFlowPortProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InventoryReviewFlowPortProvider call(FlowInstanceId flowId) =>
      InventoryReviewFlowPortProvider._(argument: flowId, from: this);

  @override
  String toString() => r'inventoryReviewFlowPortProvider';
}
