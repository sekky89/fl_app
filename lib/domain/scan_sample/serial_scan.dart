import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'serial_scan.freezed.dart';
part 'serial_scan.g.dart';

extension type const SerialNumber(String value) {
  factory SerialNumber.parse(String value) {
    final normalized = value.trim();
    if (normalized.isEmpty) {
      throw const FormatException('A serial number must not be empty.');
    }
    return SerialNumber(normalized);
  }
}

enum ReferenceSnapshotFreshness { fresh, stale }

@freezed
abstract class SerialReference with _$SerialReference {
  const factory SerialReference({required SerialNumber serial, required String displayName}) = _SerialReference;
}

/// An immutable repository snapshot used for one business decision.
@freezed
abstract class SerialReferenceSnapshot with _$SerialReferenceSnapshot {
  SerialReferenceSnapshot._({required Map<SerialNumber, SerialReference> references})
    : references = Map.unmodifiable(references);

  factory SerialReferenceSnapshot({
    required Map<SerialNumber, SerialReference> references,
    required ReferenceSnapshotFreshness freshness,
    required DateTime capturedAt,
    required String version,
  }) = _SerialReferenceSnapshot;

  @override
  final Map<SerialNumber, SerialReference> references;

  SerialReference? find(SerialNumber serial) => references[serial];
}

@DevelopmentTrace()
abstract interface class SerialReferenceRepository {
  Future<SerialReferenceSnapshot?> readSnapshot();
}

sealed class SerialScanOutcome {
  const SerialScanOutcome();
}

final class SerialScanAccepted extends SerialScanOutcome {
  const SerialScanAccepted(this.reference);

  final SerialReference reference;
}

/// The stale snapshot contains the scanned serial, but cannot authorize a
/// definitive update without an explicit product decision.
final class SerialScanMatchedStaleData extends SerialScanOutcome {
  const SerialScanMatchedStaleData({required this.reference, required this.capturedAt});

  final SerialReference reference;
  final DateTime capturedAt;
}

/// A stale snapshot cannot prove that an unknown serial is invalid.
final class SerialScanRefreshRequired extends SerialScanOutcome {
  const SerialScanRefreshRequired({required this.serial, this.cachedAt});

  final SerialNumber serial;
  final DateTime? cachedAt;
}

final class SerialScanRejected extends SerialScanOutcome {
  const SerialScanRejected(this.serial);

  final SerialNumber serial;
}

/// Pure business policy. It owns no state and performs no I/O.
abstract final class ScannedSerialPolicy {
  static SerialScanOutcome evaluate({required SerialNumber serial, required SerialReferenceSnapshot? snapshot}) {
    if (snapshot == null) {
      return SerialScanRefreshRequired(serial: serial);
    }

    final reference = snapshot.find(serial);
    if (snapshot.freshness == ReferenceSnapshotFreshness.stale) {
      return reference == null
          ? SerialScanRefreshRequired(serial: serial, cachedAt: snapshot.capturedAt)
          : SerialScanMatchedStaleData(reference: reference, capturedAt: snapshot.capturedAt);
    }

    return reference == null ? SerialScanRejected(serial) : SerialScanAccepted(reference);
  }
}
