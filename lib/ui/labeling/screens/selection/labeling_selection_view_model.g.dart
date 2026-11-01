// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labeling_selection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses a Repository Interface without a workflow-wide state owner.

@ProviderFor(LabelingSelectionViewModel)
final labelingSelectionViewModelProvider = LabelingSelectionViewModelFamily._();

/// Uses a Repository Interface without a workflow-wide state owner.
final class LabelingSelectionViewModelProvider
    extends $NotifierProvider<LabelingSelectionViewModel, LabelingSelectionState> {
  /// Uses a Repository Interface without a workflow-wide state owner.
  LabelingSelectionViewModelProvider._({
    required LabelingSelectionViewModelFamily super.from,
    required LabelingSelectionInput super.argument,
  }) : super(
         retry: null,
         name: r'labelingSelectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$labelingSelectionViewModelHash();

  @override
  String toString() {
    return r'labelingSelectionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  LabelingSelectionViewModel create() => LabelingSelectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabelingSelectionState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LabelingSelectionState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is LabelingSelectionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$labelingSelectionViewModelHash() => r'8e3905a2120bf0042bb9ddcf7138e2cdd0ab8a6c';

/// Uses a Repository Interface without a workflow-wide state owner.

final class LabelingSelectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          LabelingSelectionViewModel,
          LabelingSelectionState,
          LabelingSelectionState,
          LabelingSelectionState,
          LabelingSelectionInput
        > {
  LabelingSelectionViewModelFamily._()
    : super(
        retry: null,
        name: r'labelingSelectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Uses a Repository Interface without a workflow-wide state owner.

  LabelingSelectionViewModelProvider call(LabelingSelectionInput input) =>
      LabelingSelectionViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'labelingSelectionViewModelProvider';
}

/// Uses a Repository Interface without a workflow-wide state owner.

abstract class _$LabelingSelectionViewModel extends $Notifier<LabelingSelectionState> {
  late final _$args = ref.$arg as LabelingSelectionInput;
  LabelingSelectionInput get input => _$args;

  LabelingSelectionState build(LabelingSelectionInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LabelingSelectionState, LabelingSelectionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LabelingSelectionState, LabelingSelectionState>,
              LabelingSelectionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
