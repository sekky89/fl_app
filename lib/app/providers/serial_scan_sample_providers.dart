import 'package:fl_app/data/scan_sample/fixture_serial_reference_repository.dart';
import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'serial_scan_sample_providers.g.dart';

@Riverpod(keepAlive: true)
SerialReferenceCache serialReferenceCache(Ref ref) => InMemorySerialReferenceCache(
  fixtureSerialReferenceSnapshot(capturedAt: DateTime.utc(2026, 1, 1)),
);

@Riverpod(keepAlive: true)
SerialReferenceRepository serialReferenceRepository(Ref ref) =>
    CachedSerialReferenceRepository(ref.watch(serialReferenceCacheProvider));
