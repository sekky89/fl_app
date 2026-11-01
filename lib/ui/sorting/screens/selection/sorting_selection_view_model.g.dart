// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_selection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses a Repository Interface without a workflow-wide state owner.

@ProviderFor(SortingSelectionViewModel)
final sortingSelectionViewModelProvider = SortingSelectionViewModelFamily._();

/// Uses a Repository Interface without a workflow-wide state owner.
final class SortingSelectionViewModelProvider
    extends $NotifierProvider<SortingSelectionViewModel, SortingSelectionState> {
  /// Uses a Repository Interface without a workflow-wide state owner.
  SortingSelectionViewModelProvider._({
    required SortingSelectionViewModelFamily super.from,
    required SortingSelectionInput super.argument,
  }) : super(
         retry: null,
         name: r'sortingSelectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sortingSelectionViewModelHash();

  @override
  String toString() {
    return r'sortingSelectionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SortingSelectionViewModel create() => SortingSelectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortingSelectionState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SortingSelectionState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is SortingSelectionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sortingSelectionViewModelHash() => r'b5a3f5d3161528d05cf5e579c994d4798095f64d';

/// Uses a Repository Interface without a workflow-wide state owner.

final class SortingSelectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          SortingSelectionViewModel,
          SortingSelectionState,
          SortingSelectionState,
          SortingSelectionState,
          SortingSelectionInput
        > {
  SortingSelectionViewModelFamily._()
    : super(
        retry: null,
        name: r'sortingSelectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Uses a Repository Interface without a workflow-wide state owner.

  SortingSelectionViewModelProvider call(SortingSelectionInput input) =>
      SortingSelectionViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'sortingSelectionViewModelProvider';
}

/// Uses a Repository Interface without a workflow-wide state owner.

abstract class _$SortingSelectionViewModel extends $Notifier<SortingSelectionState> {
  late final _$args = ref.$arg as SortingSelectionInput;
  SortingSelectionInput get input => _$args;

  SortingSelectionState build(SortingSelectionInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SortingSelectionState, SortingSelectionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SortingSelectionState, SortingSelectionState>,
              SortingSelectionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
