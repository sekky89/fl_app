// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_scope_lifecycle.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(workflowScopeLifecycleObserver)
final workflowScopeLifecycleObserverProvider =
    WorkflowScopeLifecycleObserverProvider._();

final class WorkflowScopeLifecycleObserverProvider
    extends
        $FunctionalProvider<
          WorkflowScopeLifecycleObserver,
          WorkflowScopeLifecycleObserver,
          WorkflowScopeLifecycleObserver
        >
    with $Provider<WorkflowScopeLifecycleObserver> {
  WorkflowScopeLifecycleObserverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workflowScopeLifecycleObserverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workflowScopeLifecycleObserverHash();

  @$internal
  @override
  $ProviderElement<WorkflowScopeLifecycleObserver> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WorkflowScopeLifecycleObserver create(Ref ref) {
    return workflowScopeLifecycleObserver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkflowScopeLifecycleObserver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkflowScopeLifecycleObserver>(
        value,
      ),
    );
  }
}

String _$workflowScopeLifecycleObserverHash() =>
    r'a8911e8ca1466a6f4505af5d397544f059f75f58';
