import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:fl_app/app/composition/imports/imports_providers.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/domain/imports/imports_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/imports/stores/upload/imports_upload_store.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'imports_upload_view_model.g.dart';
part 'imports_upload_view_model.freezed.dart';

/// Immutable screen-owned display and input state.
@freezed
abstract class ImportsUploadViewState with _$ImportsUploadViewState {
  /// Creates the immutable screen state.
  const factory ImportsUploadViewState({
    required int partnerId,
    @Default(false) bool busy,
    @Default(false) bool hasPendingUpload,
    String? error,
    String? notice,
    NavigationIntent? navigationIntent,
    int? officeId,
    LogisticsCsvSetting? setting,
    @Default('') String voucherType,
    @Default('import.csv') String fileName,
    @Default('') String csvText,
    LogisticsCsvFile? csvFile,
    @Default(LogisticsCsvEncoding.utf8) LogisticsCsvEncoding csvEncoding,
    ImportsUploadState? uploadSnapshot,
  }) = _ImportsUploadViewState;
  const ImportsUploadViewState._();

  /// Current submitted job from the upload owner.
  LogisticsImportJob? get importJob => uploadSnapshot?.job;
}

/// Owns this screen’s reads, actions and navigation effects.
@riverpod
final class ImportsUploadViewModel extends _$ImportsUploadViewModel {
  int _generation = 0;
  ImportsRepository get _repository => ref.read(importsRepositoryProvider);
  Future<void> _read(Future<void> Function(int generation) action) async {
    final generation = ++_generation;
    state = state.copyWith(busy: true, error: null);
    try {
      await action(generation);
    } on Object catch (error, stackTrace) {
      if (ref.mounted && generation == _generation) {
        if (error is! LogisticsFailure) {
          ref
              .read(appLoggerProvider)
              .error(
                AppLogEvent.logisticsOperationUnexpected,
                error,
                stackTrace,
                context: AppLogContext(attributes: {'workflow': 'imports', 'phase': 'screen-action'}),
              );
        }
        state = state.copyWith(error: error is LogisticsFailure ? error.code : 'unexpected_failure', notice: null);
      }
    } finally {
      if (ref.mounted && generation == _generation) {
        state = state.copyWith(busy: false, hasPendingUpload: _upload.hasPendingUpdate);
      }
    }
  }

  void _invalid() => state = state.copyWith(error: 'invalid_input', notice: null);

  /// Consumes only the navigation effect observed by the View.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }

  @override
  ImportsUploadViewState build(int partnerId, int settingId, {int? officeId}) {
    ref.onDispose(() {
      _generation++;
    });

    final initial = ref.read(importsUploadAccessProvider(partnerId, settingId, officeId: officeId));
    ref.onDispose(initial.close);
    ref.listen(importsUploadAccessProvider(partnerId, settingId, officeId: officeId), (previous, next) {
      state = state.copyWith(uploadSnapshot: next.snapshot, hasPendingUpload: next.hasPendingUpdate);
    });

    unawaited(
      Future<void>.microtask(() async {
        if (ref.mounted) await refresh();
      }),
    );
    return ImportsUploadViewState(
      partnerId: partnerId,
      officeId: officeId,
      uploadSnapshot: initial.snapshot,
      hasPendingUpload: initial.hasPendingUpdate,
    );
  }

  /// Changes the filename and ends the previous upload attempt.
  void setFileName(String value) {
    if (state.fileName == value) return;
    _resetUpload();
    state = state.copyWith(fileName: value);
  }

  /// Selects entered UTF-8 content and ends the previous attempt.
  void setCsv(String value) {
    if (state.csvText == value && state.csvFile == null) return;
    _resetUpload();
    state = state.copyWith(csvText: value, csvFile: null, csvEncoding: LogisticsCsvEncoding.utf8);
  }

  /// Changes the declared encoding and ends the previous attempt.
  void setEncoding(LogisticsCsvEncoding value) {
    if (state.csvEncoding == value) return;
    _resetUpload();
    state = state.copyWith(csvEncoding: value);
  }

  /// Selects file bytes without losing picker cancellation.
  Future<void> selectFile() => _read((generation) async {
    final file = await _repository.selectCsvFile();
    if (ref.mounted && generation == _generation && file != null) {
      _resetUpload();
      state = state.copyWith(csvFile: file, fileName: file.name, csvText: '');
    }
  });
  ImportsUploadAccess get _upload => ref.read(importsUploadAccessProvider(partnerId, settingId, officeId: officeId));
  bool _active = false;
  void _resetUpload() {
    _generation++;
    if (!_upload.hasPendingUpdate) {
      _upload.end();
      _active = false;
    }
    state = state.copyWith(busy: false, notice: null, hasPendingUpload: _upload.hasPendingUpdate);
  }

  /// Changes the displayed voucher type.
  void setVoucherType(String value) {
    if (value == state.voucherType) return;
    _resetUpload();
    state = state.copyWith(voucherType: value);
  }

  /// Retrieves the latest data for this screen or operation.
  Future<void> refresh() => _read((generation) async {
    final settings = await _repository.csvSettings(partnerId, officeId);
    final setting = settings.where((s) => s.id == settingId).firstOrNull;
    if (!ref.mounted || generation != _generation) return;
    if (setting == null) {
      _invalid();
      return;
    }
    state = state.copyWith(setting: setting, voucherType: setting.mappings.firstOrNull?.voucherType ?? '');
  });

  /// Validates and submits content using the saved setting.
  Future<void> importCsv() async {
    if (_upload.hasPendingUpdate) {
      state = state.copyWith(error: 'request.in_progress');
      return;
    }
    final setting = state.setting;
    if (setting == null ||
        state.voucherType.isEmpty ||
        !setting.mappings.any((m) => m.voucherType == state.voucherType) ||
        state.fileName.isEmpty ||
        (state.csvText.isEmpty && state.csvFile == null)) {
      _invalid();
      return;
    }
    if (!_active) {
      _upload.begin();
      _active = true;
    }
    final bytes = state.csvFile == null
        ? Uint8List.fromList(utf8.encode(state.csvText))
        : Uint8List.fromList(state.csvFile!.bytes);
    await _read((generation) async {
      final job = await _upload.upload(setting, state.voucherType, state.fileName, bytes, state.csvEncoding);
      if (ref.mounted && generation == _generation && job != null) state = state.copyWith(notice: 'submitted');
    });
  }

  /// Explicitly retries the retained submitted body, preserving an edited draft.
  Future<void> retryPending() => _read((generation) async {
    final result = await _upload.retry();
    if (ref.mounted && generation == _generation && result != null) state = state.copyWith(notice: 'submitted');
  });

  /// Refreshes the current job without starting another upload.
  Future<void> refreshImport() => _read((generation) async {
    await _upload.refresh();
  });
}
