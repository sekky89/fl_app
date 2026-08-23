// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serial_scan_sample_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(serialReferenceCache)
final serialReferenceCacheProvider = SerialReferenceCacheProvider._();

final class SerialReferenceCacheProvider
    extends $FunctionalProvider<SerialReferenceCache, SerialReferenceCache, SerialReferenceCache>
    with $Provider<SerialReferenceCache> {
  SerialReferenceCacheProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serialReferenceCacheProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serialReferenceCacheHash();

  @$internal
  @override
  $ProviderElement<SerialReferenceCache> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  SerialReferenceCache create(Ref ref) {
    return serialReferenceCache(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SerialReferenceCache value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SerialReferenceCache>(value));
  }
}

String _$serialReferenceCacheHash() => r'744bd526ea30c461d863bc4e806dcbdedc764d6f';

@ProviderFor(serialReferenceRepository)
final serialReferenceRepositoryProvider = SerialReferenceRepositoryProvider._();

final class SerialReferenceRepositoryProvider
    extends $FunctionalProvider<SerialReferenceRepository, SerialReferenceRepository, SerialReferenceRepository>
    with $Provider<SerialReferenceRepository> {
  SerialReferenceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serialReferenceRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serialReferenceRepositoryHash();

  @$internal
  @override
  $ProviderElement<SerialReferenceRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  SerialReferenceRepository create(Ref ref) {
    return serialReferenceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SerialReferenceRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SerialReferenceRepository>(value));
  }
}

String _$serialReferenceRepositoryHash() => r'2fc2bcc58ad5e245b751db3ebb752ce339af3c97';
