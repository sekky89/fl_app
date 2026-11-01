// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_location_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reads through a Repository Interface and passes only selected identities.

@ProviderFor(PutawayLocationViewModel)
final putawayLocationViewModelProvider = PutawayLocationViewModelFamily._();

/// Reads through a Repository Interface and passes only selected identities.
final class PutawayLocationViewModelProvider
    extends $NotifierProvider<PutawayLocationViewModel, PutawayLocationViewState> {
  /// Reads through a Repository Interface and passes only selected identities.
  PutawayLocationViewModelProvider._({
    required PutawayLocationViewModelFamily super.from,
    required PutawayLocationInput super.argument,
  }) : super(
         retry: null,
         name: r'putawayLocationViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$putawayLocationViewModelHash();

  @override
  String toString() {
    return r'putawayLocationViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PutawayLocationViewModel create() => PutawayLocationViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PutawayLocationViewState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PutawayLocationViewState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is PutawayLocationViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$putawayLocationViewModelHash() => r'fe3b7f7f5d3bbd25a6ddf56fb6d011f205ef46de';

/// Reads through a Repository Interface and passes only selected identities.

final class PutawayLocationViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          PutawayLocationViewModel,
          PutawayLocationViewState,
          PutawayLocationViewState,
          PutawayLocationViewState,
          PutawayLocationInput
        > {
  PutawayLocationViewModelFamily._()
    : super(
        retry: null,
        name: r'putawayLocationViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Reads through a Repository Interface and passes only selected identities.

  PutawayLocationViewModelProvider call(PutawayLocationInput input) =>
      PutawayLocationViewModelProvider._(argument: input, from: this);

  @override
  String toString() => r'putawayLocationViewModelProvider';
}

/// Reads through a Repository Interface and passes only selected identities.

abstract class _$PutawayLocationViewModel extends $Notifier<PutawayLocationViewState> {
  late final _$args = ref.$arg as PutawayLocationInput;
  PutawayLocationInput get input => _$args;

  PutawayLocationViewState build(PutawayLocationInput input);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PutawayLocationViewState, PutawayLocationViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PutawayLocationViewState, PutawayLocationViewState>,
              PutawayLocationViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
