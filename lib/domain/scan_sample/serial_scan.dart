import 'dart:collection';

import 'package:fl_app/domain/observability/development_trace.dart';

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

final class SerialReference {
  const SerialReference({required this.serial, required this.displayName});

  final SerialNumber serial;
  final String displayName;
}

/// An immutable repository snapshot used for one business decision.
final class SerialReferenceSnapshot {
  SerialReferenceSnapshot({
    required Iterable<SerialReference> references,
    required this.freshness,
    required this.capturedAt,
    required this.version,
  }) : references = UnmodifiableMapView({for (final reference in references) reference.serial: reference});

  final Map<SerialNumber, SerialReference> references;
  final ReferenceSnapshotFreshness freshness;
  final DateTime capturedAt;
  final String version;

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
