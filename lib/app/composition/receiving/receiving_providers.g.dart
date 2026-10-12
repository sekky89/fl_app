// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receiving_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Composes only the data operations used by the receiving flow.

@ProviderFor(receivingRepository)
final receivingRepositoryProvider = ReceivingRepositoryProvider._();

/// Composes only the data operations used by the receiving flow.

final class ReceivingRepositoryProvider
    extends
        $FunctionalProvider<
          ReceivingRepository,
          ReceivingRepository,
          ReceivingRepository
        >
    with $Provider<ReceivingRepository> {
  /// Composes only the data operations used by the receiving flow.
  ReceivingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receivingRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receivingRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReceivingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReceivingRepository create(Ref ref) {
    return receivingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceivingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReceivingRepository>(value),
    );
  }
}

String _$receivingRepositoryHash() =>
    r'88862d115157e1c583127314ca943f3ba62f5726';
