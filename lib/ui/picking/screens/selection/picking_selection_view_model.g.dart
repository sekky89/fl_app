// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picking_selection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses a Repository Interface without a workflow-wide state owner.

@ProviderFor(PickingSelectionViewModel)
final pickingSelectionViewModelProvider = PickingSelectionViewModelFamily._();

/// Uses a Repository Interface without a workflow-wide state owner.
final class PickingSelectionViewModelProvider
    extends $NotifierProvider<PickingSelectionViewModel, PickingSelectionState> {
  /// Uses a Repository Interface without a workflow-wide state owner.
  PickingSelectionViewModelProvider._({
    required PickingSelectionViewModelFamily super.from,
    required PickingSelectionInput super.argument,
  }) : super(
         retry: null,
         name: r'pickingSelectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$pickingSelectionViewModelHash();

  @override
  String toString() {
    return r'pickingSelectionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PickingSelectionViewModel create() => PickingSelectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PickingSelectionState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PickingSelectionState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is PickingSelectionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$pickingSelectionViewModelHash() => r'c1b1eb5012c8c72ce8c4af0cf1f24efe91d89bc0';

/// Uses a Repository Interface without a workflow-wide state owner.

final class PickingSelectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          PickingSelectionViewModel,
          PickingSelectionState,
          PickingSelectionState,
          PickingSelectionState,
          PickingSelectionInput
        > {
  PickingSelectionViewModelFamily._()
    : super(
        retry: null,
        name: r'pickingSelectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Uses a Repository Interface without a workflow-wide state owner.

  PickingSelectionViewModelProvider call(PickingSelectionInput input) =>
      PickingSelectionViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'pickingSelectionViewModelProvider';
}

/// Uses a Repository Interface without a workflow-wide state owner.

abstract class _$PickingSelectionViewModel extends $Notifier<PickingSelectionState> {
  late final _$args = ref.$arg as PickingSelectionInput;
  PickingSelectionInput get input => _$args;

  PickingSelectionState build(PickingSelectionInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PickingSelectionState, PickingSelectionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PickingSelectionState, PickingSelectionState>,
              PickingSelectionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
