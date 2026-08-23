// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_page_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Shared page-scoped UI state for typed workflow navigation effects.

@ProviderFor(WorkflowPageViewModel)
final workflowPageViewModelProvider = WorkflowPageViewModelFamily._();

/// Shared page-scoped UI state for typed workflow navigation effects.
final class WorkflowPageViewModelProvider
    extends $NotifierProvider<WorkflowPageViewModel, WorkflowPageState> {
  /// Shared page-scoped UI state for typed workflow navigation effects.
  WorkflowPageViewModelProvider._({
    required WorkflowPageViewModelFamily super.from,
    required PageInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'workflowPageViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workflowPageViewModelHash();

  @override
  String toString() {
    return r'workflowPageViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WorkflowPageViewModel create() => WorkflowPageViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkflowPageState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkflowPageState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is WorkflowPageViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workflowPageViewModelHash() =>
    r'b9f2085d54b6c3db5a3f3265dc05d3d7f6a4fb4c';

/// Shared page-scoped UI state for typed workflow navigation effects.

final class WorkflowPageViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          WorkflowPageViewModel,
          WorkflowPageState,
          WorkflowPageState,
          WorkflowPageState,
          PageInstanceId
        > {
  WorkflowPageViewModelFamily._()
    : super(
        retry: null,
        name: r'workflowPageViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Shared page-scoped UI state for typed workflow navigation effects.

  WorkflowPageViewModelProvider call(PageInstanceId pageInstanceId) =>
      WorkflowPageViewModelProvider._(argument: pageInstanceId, from: this);

  @override
  String toString() => r'workflowPageViewModelProvider';
}

/// Shared page-scoped UI state for typed workflow navigation effects.

abstract class _$WorkflowPageViewModel extends $Notifier<WorkflowPageState> {
  late final _$args = ref.$arg as PageInstanceId;
  PageInstanceId get pageInstanceId => _$args;

  WorkflowPageState build(PageInstanceId pageInstanceId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WorkflowPageState, WorkflowPageState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WorkflowPageState, WorkflowPageState>,
              WorkflowPageState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
