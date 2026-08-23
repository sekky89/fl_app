import 'package:fl_app/app/composition/devtools/serial_scan_sample_providers.dart';
import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'scan_stale_lab_view_model.freezed.dart';
part 'scan_stale_lab_view_model.g.dart';

@freezed
sealed class ScanStaleLabState with _$ScanStaleLabState {
  const factory ScanStaleLabState.ready() = ScanStaleLabReady;

  const factory ScanStaleLabState.evaluating(SerialNumber serial) = ScanStaleLabEvaluating;

  const factory ScanStaleLabState.accepted(SerialReference reference) = ScanStaleLabAccepted;

  const factory ScanStaleLabState.staleMatch({required SerialReference reference, required DateTime cachedAt}) =
      ScanStaleLabStaleMatch;

  const factory ScanStaleLabState.refreshRequired({required SerialNumber serial, DateTime? cachedAt}) =
      ScanStaleLabRefreshRequired;

  const factory ScanStaleLabState.rejected(SerialNumber serial) = ScanStaleLabRejected;
}

@riverpod
final class ScanStaleLabViewModel extends _$ScanStaleLabViewModel {
  SerialReferenceSnapshot? _snapshot;
  bool _snapshotLoaded = false;

  @override
  ScanStaleLabState build() => const ScanStaleLabState.ready();

  Future<void> onSerialScanned(SerialNumber serial) async {
    if (state is ScanStaleLabEvaluating) return;

    state = ScanStaleLabState.evaluating(serial);
    final snapshot = await _loadSnapshotOnce();
    if (!ref.mounted) return;
    final outcome = ScannedSerialPolicy.evaluate(serial: serial, snapshot: snapshot);

    state = switch (outcome) {
      SerialScanAccepted(:final reference) => ScanStaleLabState.accepted(reference),
      SerialScanMatchedStaleData(:final reference, :final capturedAt) => ScanStaleLabState.staleMatch(
        reference: reference,
        cachedAt: capturedAt,
      ),
      SerialScanRefreshRequired(:final serial, :final cachedAt) => ScanStaleLabState.refreshRequired(
        serial: serial,
        cachedAt: cachedAt,
      ),
      SerialScanRejected(:final serial) => ScanStaleLabState.rejected(serial),
    };
  }

  void reset() => state = const ScanStaleLabState.ready();

  Future<SerialReferenceSnapshot?> _loadSnapshotOnce() async {
    if (_snapshotLoaded) return _snapshot;

    final snapshot = await ref.read(loadSerialReferenceSnapshotUseCaseProvider).execute();
    if (!ref.mounted) return snapshot;
    _snapshot = snapshot;
    _snapshotLoaded = true;
    return snapshot;
  }
}
