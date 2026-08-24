// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_page_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Shared page-scoped UI state for typed workflow navigation effects.

@ProviderFor(WorkflowPageController)
final workflowPageControllerProvider = WorkflowPageControllerFamily._();

/// Shared page-scoped UI state for typed workflow navigation effects.
final class WorkflowPageControllerProvider
    extends
        $NotifierProvider<WorkflowPageController, WorkflowPageControllerState> {
  /// Shared page-scoped UI state for typed workflow navigation effects.
  WorkflowPageControllerProvider._({
    required WorkflowPageControllerFamily super.from,
    required PageInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'workflowPageControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workflowPageControllerHash();

  @override
  String toString() {
    return r'workflowPageControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WorkflowPageController create() => WorkflowPageController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkflowPageControllerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkflowPageControllerState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is WorkflowPageControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workflowPageControllerHash() =>
    r'a350e58d049cd4f7d0d877e92a8145532b2709c1';

/// Shared page-scoped UI state for typed workflow navigation effects.

final class WorkflowPageControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          WorkflowPageController,
          WorkflowPageControllerState,
          WorkflowPageControllerState,
          WorkflowPageControllerState,
          PageInstanceId
        > {
  WorkflowPageControllerFamily._()
    : super(
        retry: null,
        name: r'workflowPageControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Shared page-scoped UI state for typed workflow navigation effects.

  WorkflowPageControllerProvider call(PageInstanceId pageInstanceId) =>
      WorkflowPageControllerProvider._(argument: pageInstanceId, from: this);

  @override
  String toString() => r'workflowPageControllerProvider';
}

/// Shared page-scoped UI state for typed workflow navigation effects.

abstract class _$WorkflowPageController
    extends $Notifier<WorkflowPageControllerState> {
  late final _$args = ref.$arg as PageInstanceId;
  PageInstanceId get pageInstanceId => _$args;

  WorkflowPageControllerState build(PageInstanceId pageInstanceId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<WorkflowPageControllerState, WorkflowPageControllerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                WorkflowPageControllerState,
                WorkflowPageControllerState
              >,
              WorkflowPageControllerState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
