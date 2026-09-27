// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_screen_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Shared screen-scoped UI state for typed workflow navigation effects.

@ProviderFor(WorkflowScreenController)
final workflowScreenControllerProvider = WorkflowScreenControllerFamily._();

/// Shared screen-scoped UI state for typed workflow navigation effects.
final class WorkflowScreenControllerProvider
    extends
        $NotifierProvider<
          WorkflowScreenController,
          WorkflowScreenControllerState
        > {
  /// Shared screen-scoped UI state for typed workflow navigation effects.
  WorkflowScreenControllerProvider._({
    required WorkflowScreenControllerFamily super.from,
    required WorkflowScreen super.argument,
  }) : super(
         retry: null,
         name: r'workflowScreenControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workflowScreenControllerHash();

  @override
  String toString() {
    return r'workflowScreenControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WorkflowScreenController create() => WorkflowScreenController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkflowScreenControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkflowScreenControllerState>(
        value,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is WorkflowScreenControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workflowScreenControllerHash() =>
    r'd47f6c7c535efbd7640ed561852e47df0fc016d2';

/// Shared screen-scoped UI state for typed workflow navigation effects.

final class WorkflowScreenControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          WorkflowScreenController,
          WorkflowScreenControllerState,
          WorkflowScreenControllerState,
          WorkflowScreenControllerState,
          WorkflowScreen
        > {
  WorkflowScreenControllerFamily._()
    : super(
        retry: null,
        name: r'workflowScreenControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Shared screen-scoped UI state for typed workflow navigation effects.

  WorkflowScreenControllerProvider call(WorkflowScreen screen) =>
      WorkflowScreenControllerProvider._(argument: screen, from: this);

  @override
  String toString() => r'workflowScreenControllerProvider';
}

/// Shared screen-scoped UI state for typed workflow navigation effects.

abstract class _$WorkflowScreenController
    extends $Notifier<WorkflowScreenControllerState> {
  late final _$args = ref.$arg as WorkflowScreen;
  WorkflowScreen get screen => _$args;

  WorkflowScreenControllerState build(WorkflowScreen screen);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              WorkflowScreenControllerState,
              WorkflowScreenControllerState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                WorkflowScreenControllerState,
                WorkflowScreenControllerState
              >,
              WorkflowScreenControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
