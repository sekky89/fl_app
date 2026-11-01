// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_selection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses a Repository Interface without a workflow-wide state owner.

@ProviderFor(PutawaySelectionViewModel)
final putawaySelectionViewModelProvider = PutawaySelectionViewModelFamily._();

/// Uses a Repository Interface without a workflow-wide state owner.
final class PutawaySelectionViewModelProvider
    extends $NotifierProvider<PutawaySelectionViewModel, PutawaySelectionState> {
  /// Uses a Repository Interface without a workflow-wide state owner.
  PutawaySelectionViewModelProvider._({
    required PutawaySelectionViewModelFamily super.from,
    required PutawaySelectionInput super.argument,
  }) : super(
         retry: null,
         name: r'putawaySelectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$putawaySelectionViewModelHash();

  @override
  String toString() {
    return r'putawaySelectionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PutawaySelectionViewModel create() => PutawaySelectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PutawaySelectionState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PutawaySelectionState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is PutawaySelectionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$putawaySelectionViewModelHash() => r'ab16015dd1a85b96fa6e0ae744d0616d93c387e2';

/// Uses a Repository Interface without a workflow-wide state owner.

final class PutawaySelectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          PutawaySelectionViewModel,
          PutawaySelectionState,
          PutawaySelectionState,
          PutawaySelectionState,
          PutawaySelectionInput
        > {
  PutawaySelectionViewModelFamily._()
    : super(
        retry: null,
        name: r'putawaySelectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Uses a Repository Interface without a workflow-wide state owner.

  PutawaySelectionViewModelProvider call(PutawaySelectionInput input) =>
      PutawaySelectionViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'putawaySelectionViewModelProvider';
}

/// Uses a Repository Interface without a workflow-wide state owner.

abstract class _$PutawaySelectionViewModel extends $Notifier<PutawaySelectionState> {
  late final _$args = ref.$arg as PutawaySelectionInput;
  PutawaySelectionInput get input => _$args;

  PutawaySelectionState build(PutawaySelectionInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PutawaySelectionState, PutawaySelectionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PutawaySelectionState, PutawaySelectionState>,
              PutawaySelectionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
