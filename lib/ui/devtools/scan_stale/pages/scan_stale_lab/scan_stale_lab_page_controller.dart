import 'package:fl_app/app/composition/devtools/serial_scan_sample_providers.dart';
import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'scan_stale_lab_page_controller.freezed.dart';
part 'scan_stale_lab_page_controller.g.dart';

@freezed
sealed class ScanStaleLabPageState with _$ScanStaleLabPageState {
  const factory ScanStaleLabPageState.ready() = ScanStaleLabReady;

  const factory ScanStaleLabPageState.evaluating(SerialNumber serial) = ScanStaleLabEvaluating;

  const factory ScanStaleLabPageState.accepted(SerialReference reference) = ScanStaleLabAccepted;

  const factory ScanStaleLabPageState.staleMatch({required SerialReference reference, required DateTime cachedAt}) =
      ScanStaleLabStaleMatch;

  const factory ScanStaleLabPageState.refreshRequired({required SerialNumber serial, DateTime? cachedAt}) =
      ScanStaleLabRefreshRequired;

  const factory ScanStaleLabPageState.rejected(SerialNumber serial) = ScanStaleLabRejected;
}

@riverpod
final class ScanStaleLabPageController extends _$ScanStaleLabPageController {
  SerialReferenceSnapshot? _snapshot;
  bool _snapshotLoaded = false;

  @override
  ScanStaleLabPageState build() => const ScanStaleLabPageState.ready();

  Future<void> onSerialScanned(SerialNumber serial) async {
    if (state is ScanStaleLabEvaluating) return;

    state = ScanStaleLabPageState.evaluating(serial);
    final snapshot = await _loadSnapshotOnce();
    if (!ref.mounted) return;
    final outcome = ScannedSerialPolicy.evaluate(serial: serial, snapshot: snapshot);

    state = switch (outcome) {
      SerialScanAccepted(:final reference) => ScanStaleLabPageState.accepted(reference),
      SerialScanMatchedStaleData(:final reference, :final capturedAt) => ScanStaleLabPageState.staleMatch(
        reference: reference,
        cachedAt: capturedAt,
      ),
      SerialScanRefreshRequired(:final serial, :final cachedAt) => ScanStaleLabPageState.refreshRequired(
        serial: serial,
        cachedAt: cachedAt,
      ),
      SerialScanRejected(:final serial) => ScanStaleLabPageState.rejected(serial),
    };
  }

  void reset() => state = const ScanStaleLabPageState.ready();

  Future<SerialReferenceSnapshot?> _loadSnapshotOnce() async {
    if (_snapshotLoaded) return _snapshot;

    final snapshot = await ref.read(loadSerialReferenceSnapshotUseCaseProvider).execute();
    if (!ref.mounted) return snapshot;
    _snapshot = snapshot;
    _snapshotLoaded = true;
    return snapshot;
  }
}
