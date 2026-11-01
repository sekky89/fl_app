// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receiving_selection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses a Repository Interface without a workflow-wide state owner.

@ProviderFor(ReceivingSelectionViewModel)
final receivingSelectionViewModelProvider = ReceivingSelectionViewModelFamily._();

/// Uses a Repository Interface without a workflow-wide state owner.
final class ReceivingSelectionViewModelProvider
    extends $NotifierProvider<ReceivingSelectionViewModel, ReceivingSelectionState> {
  /// Uses a Repository Interface without a workflow-wide state owner.
  ReceivingSelectionViewModelProvider._({
    required ReceivingSelectionViewModelFamily super.from,
    required ReceivingSelectionInput super.argument,
  }) : super(
         retry: null,
         name: r'receivingSelectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$receivingSelectionViewModelHash();

  @override
  String toString() {
    return r'receivingSelectionViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReceivingSelectionViewModel create() => ReceivingSelectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivingSelectionState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ReceivingSelectionState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is ReceivingSelectionViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$receivingSelectionViewModelHash() => r'3f165d2df66e39c931316f3b04216c5f67def15d';

/// Uses a Repository Interface without a workflow-wide state owner.

final class ReceivingSelectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ReceivingSelectionViewModel,
          ReceivingSelectionState,
          ReceivingSelectionState,
          ReceivingSelectionState,
          ReceivingSelectionInput
        > {
  ReceivingSelectionViewModelFamily._()
    : super(
        retry: null,
        name: r'receivingSelectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Uses a Repository Interface without a workflow-wide state owner.

  ReceivingSelectionViewModelProvider call(ReceivingSelectionInput input) =>
      ReceivingSelectionViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'receivingSelectionViewModelProvider';
}

/// Uses a Repository Interface without a workflow-wide state owner.

abstract class _$ReceivingSelectionViewModel extends $Notifier<ReceivingSelectionState> {
  late final _$args = ref.$arg as ReceivingSelectionInput;
  ReceivingSelectionInput get input => _$args;

  ReceivingSelectionState build(ReceivingSelectionInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ReceivingSelectionState, ReceivingSelectionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceivingSelectionState, ReceivingSelectionState>,
              ReceivingSelectionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
