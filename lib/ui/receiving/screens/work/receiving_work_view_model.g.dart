// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receiving_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen's reads, updates, retry identities and immutable draft.

@ProviderFor(ReceivingWorkViewModel)
final receivingWorkViewModelProvider = ReceivingWorkViewModelFamily._();

/// Owns this screen's reads, updates, retry identities and immutable draft.
final class ReceivingWorkViewModelProvider extends $NotifierProvider<ReceivingWorkViewModel, ReceivingWorkViewState> {
  /// Owns this screen's reads, updates, retry identities and immutable draft.
  ReceivingWorkViewModelProvider._({
    required ReceivingWorkViewModelFamily super.from,
    required ReceivingWorkInput super.argument,
  }) : super(
         retry: null,
         name: r'receivingWorkViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$receivingWorkViewModelHash();

  @override
  String toString() {
    return r'receivingWorkViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReceivingWorkViewModel create() => ReceivingWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivingWorkViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ReceivingWorkViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is ReceivingWorkViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$receivingWorkViewModelHash() => r'0c4dbd4cfd623cb9f0e8d2e3d3821c60af431bc1';

/// Owns this screen's reads, updates, retry identities and immutable draft.

final class ReceivingWorkViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ReceivingWorkViewModel,
          ReceivingWorkViewState,
          ReceivingWorkViewState,
          ReceivingWorkViewState,
          ReceivingWorkInput
        > {
  ReceivingWorkViewModelFamily._()
    : super(
        retry: null,
        name: r'receivingWorkViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns this screen's reads, updates, retry identities and immutable draft.

  ReceivingWorkViewModelProvider call(ReceivingWorkInput input) =>
      ReceivingWorkViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'receivingWorkViewModelProvider';
}

/// Owns this screen's reads, updates, retry identities and immutable draft.

abstract class _$ReceivingWorkViewModel extends $Notifier<ReceivingWorkViewState> {
  late final _$args = ref.$arg as ReceivingWorkInput;
  ReceivingWorkInput get input => _$args;

  ReceivingWorkViewState build(ReceivingWorkInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ReceivingWorkViewState, ReceivingWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceivingWorkViewState, ReceivingWorkViewState>,
              ReceivingWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
