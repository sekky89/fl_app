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

  @override
  ImportsUploadState build() {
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
    if (_cancellation == null || state.busy) return null;
    _createKey ??= ref.read(logisticsOperationIdFactoryProvider)();
    _uploadKey ??= ref.read(logisticsOperationIdFactoryProvider)();
    return await _request(
      (cancellation) => ref
          .read(importsRepositoryProvider)
          .importCsv(
            setting,
            voucherType,
            fileName,
            bytes,
            _createKey!,
            _uploadKey!,
            encoding,
            cancellation: cancellation,
          ),
    );
  }

  /// Refreshes only the current submitted job.
  Future<LogisticsImportJob?> refresh() async {
    final job = state.job;
    if (job == null || _cancellation == null || state.busy) return null;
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
