// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns this screen's reads, updates, retry identities and immutable draft.

@ProviderFor(PutawayWorkViewModel)
final putawayWorkViewModelProvider = PutawayWorkViewModelFamily._();

/// Owns this screen's reads, updates, retry identities and immutable draft.
final class PutawayWorkViewModelProvider extends $NotifierProvider<PutawayWorkViewModel, PutawayWorkViewState> {
  /// Owns this screen's reads, updates, retry identities and immutable draft.
  PutawayWorkViewModelProvider._({
    required PutawayWorkViewModelFamily super.from,
    required PutawayWorkInput super.argument,
  }) : super(
         retry: null,
         name: r'putawayWorkViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$putawayWorkViewModelHash();

  @override
  String toString() {
    return r'putawayWorkViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PutawayWorkViewModel create() => PutawayWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PutawayWorkViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PutawayWorkViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is PutawayWorkViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$putawayWorkViewModelHash() => r'35cd5ec3cf2cda770240fc7a3e620e57c900c6ab';

/// Owns this screen's reads, updates, retry identities and immutable draft.

final class PutawayWorkViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          PutawayWorkViewModel,
          PutawayWorkViewState,
          PutawayWorkViewState,
          PutawayWorkViewState,
          PutawayWorkInput
        > {
  PutawayWorkViewModelFamily._()
    : super(
        retry: null,
        name: r'putawayWorkViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns this screen's reads, updates, retry identities and immutable draft.

  PutawayWorkViewModelProvider call(PutawayWorkInput input) =>
      PutawayWorkViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'putawayWorkViewModelProvider';
}

/// Owns this screen's reads, updates, retry identities and immutable draft.

abstract class _$PutawayWorkViewModel extends $Notifier<PutawayWorkViewState> {
  late final _$args = ref.$arg as PutawayWorkInput;
  PutawayWorkInput get input => _$args;

  PutawayWorkViewState build(PutawayWorkInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PutawayWorkViewState, PutawayWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PutawayWorkViewState, PutawayWorkViewState>,
              PutawayWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
