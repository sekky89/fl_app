import 'dart:typed_data';
import 'package:fl_app/app/composition/imports/imports_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/domain/core/operation_cancellation.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'imports_upload_store.freezed.dart';
part 'imports_upload_store.g.dart';

/// Result of the currently owned upload attempt.
@freezed
abstract class ImportsUploadState with _$ImportsUploadState {
  /// Creates an inactive or submitted attempt snapshot.
  const factory ImportsUploadState({LogisticsImportJob? job, @Default(false) bool busy}) = _ImportsUploadState;
}

/// Owns one upload attempt and its two retry identities, never a history of payloads.
@riverpod
final class ImportsUploadStore extends _$ImportsUploadStore {
  OperationCancellationScope? _cancellation;
  String? _createKey;
  String? _uploadKey;
  int _generation = 0;
  _UploadSnapshot? _snapshot;
  bool _unresolved = false;

  @override
  ImportsUploadState build(int partnerId, int settingId, {int? officeId}) {
    ref.onDispose(_cancel);
    return const ImportsUploadState();
  }

  /// Stops resources without publishing state, for parent teardown.
  void stopResources() => _cancel();

  void _cancel() {
    _generation++;
    _cancellation?.cancel();
    _cancellation?.dispose();
    _cancellation = null;
    _createKey = _uploadKey = null;
    _snapshot = null;
    _unresolved = false;
  }

  /// Starts a fresh logical attempt before any request is issued.
  void begin() {
    end();
    _cancellation = OperationCancellationScope();
  }

  /// Cancels transport and discards job and identities even with listeners present.
  void end() {
    _cancel();
    state = const ImportsUploadState();
  }

  /// Retries the current unchanged attempt with the same create and upload keys.
  Future<LogisticsImportJob?> upload(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    LogisticsCsvEncoding encoding,
  ) async {
    if (_cancellation == null) return null;
    final proposed = _UploadSnapshot(setting, voucherType, fileName, bytes, encoding);
    if (_snapshot != null && !_snapshot!.matches(proposed)) {
      if (_unresolved) throw const LogisticsFailure('request.in_progress');
      begin();
    }
    _snapshot ??= proposed;
    final snapshot = _snapshot!;
    _createKey ??= ref.read(logisticsOperationIdFactoryProvider)();
    _uploadKey ??= ref.read(logisticsOperationIdFactoryProvider)();
    final createKey = _createKey!;
    final uploadKey = _uploadKey!;
    final generation = _generation;
    _unresolved = true;
    try {
      final result = await _request(
        (cancellation) => ref
            .read(importsRepositoryProvider)
            .importCsv(
              snapshot.setting,
              snapshot.voucherType,
              snapshot.fileName,
              Uint8List.fromList(snapshot.bytes),
              createKey,
              uploadKey,
              snapshot.encoding,
              cancellation: cancellation,
            ),
      );
      if (ref.mounted && generation == _generation) _unresolved = false;
      return result;
    } on LogisticsFailure catch (error) {
      if (ref.mounted && generation == _generation && error.outcome == LogisticsFailureOutcome.notApplied) {
        _unresolved = false;
      }
      rethrow;
    }
  }

  /// Repeats the retained request, independently of current editable values.
  Future<LogisticsImportJob?> retry() async {
    final snapshot = _snapshot;
    if (snapshot == null) return null;
    return await upload(
      snapshot.setting,
      snapshot.voucherType,
      snapshot.fileName,
      Uint8List.fromList(snapshot.bytes),
      snapshot.encoding,
    );
  }

  /// Refreshes only the current submitted job.
  Future<LogisticsImportJob?> refresh() async {
    final job = state.job;
    if (job == null || _cancellation == null) return null;
    return await _request(
      (cancellation) => ref.read(importsRepositoryProvider).importStatus(job.id, cancellation: cancellation),
    );
  }

  Future<LogisticsImportJob?> _request(Future<LogisticsImportJob> Function(OperationCancellation) action) async {
    final generation = _generation;
    state = state.copyWith(busy: true);
    try {
      final result = await action(_cancellation!.cancellation);
      if (!ref.mounted || generation != _generation) return null;
      state = ImportsUploadState(job: result);
      return result;
    } finally {
      if (ref.mounted && generation == _generation) state = state.copyWith(busy: false);
    }
  }
}

/// Screen-facing upload contract independent of generated Notifiers.
abstract interface class ImportsUploadAccess {
  /// Immutable snapshot of the currently owned operation.
  ImportsUploadState get snapshot;

  /// Whether a sent attempt requires its original snapshot and identities.
  bool get hasPendingUpdate;

  /// Retries the retained immutable attempt rather than an edited draft.
  Future<LogisticsImportJob?> retry();

  /// Begins a fresh upload attempt and its cancellation lifetime.
  void begin();

  /// Ends the logical operation and clears its published snapshot.
  void end();

  /// Cancels resources during owner teardown without publishing state.
  void close();

  /// Submits immutable file content using the current retry identities.
  Future<LogisticsImportJob?> upload(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    LogisticsCsvEncoding encoding,
  );

  /// Retrieves the latest data for this screen or operation.
  Future<void> refresh();
}

final class _ImportsUploadAccess implements ImportsUploadAccess {
  _ImportsUploadAccess(this.snapshot, this._owner);
  @override
  final ImportsUploadState snapshot;
  final ImportsUploadStore _owner;
  @override
  bool get hasPendingUpdate => _owner._unresolved;
  @override
  Future<LogisticsImportJob?> retry() => _owner.retry();
  @override
  void begin() => _owner.begin();
  @override
  void end() => _owner.end();
  @override
  void close() => _owner.stopResources();
  @override
  Future<LogisticsImportJob?> upload(
    LogisticsCsvSetting setting,
    String voucherType,
    String fileName,
    Uint8List bytes,
    LogisticsCsvEncoding encoding,
  ) => _owner.upload(setting, voucherType, fileName, bytes, encoding);
  @override
  Future<void> refresh() async {
    await _owner.refresh();
  }
}

/// Exposes the upload contract while its consuming screen is alive.
@riverpod
ImportsUploadAccess importsUploadAccess(Ref ref, int partnerId, int settingId, {int? officeId}) {
  final provider = importsUploadStoreProvider(partnerId, settingId, officeId: officeId);
  return _ImportsUploadAccess(ref.watch(provider), ref.read(provider.notifier));
}

final class _UploadSnapshot {
  _UploadSnapshot(this.setting, this.voucherType, this.fileName, Uint8List bytes, this.encoding)
    : bytes = List<int>.unmodifiable(bytes);
  final LogisticsCsvSetting setting;
  final String voucherType;
  final String fileName;
  final List<int> bytes;
  final LogisticsCsvEncoding encoding;
  bool matches(_UploadSnapshot other) =>
      setting == other.setting &&
      voucherType == other.voucherType &&
      fileName == other.fileName &&
      encoding == other.encoding &&
      bytes.length == other.bytes.length &&
      Iterable<int>.generate(bytes.length).every((index) => bytes[index] == other.bytes[index]);
}
