import 'dart:convert';
import 'dart:typed_data';
import 'package:fl_app/app/composition/imports/imports_providers.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/imports/imports_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/imports/flow/imports_stages.dart';
import 'package:fl_app/ui/imports/flow/imports_upload_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'imports_flow_store.freezed.dart';
part 'imports_flow_store.g.dart';

/// Unsaved column input, including temporarily invalid numeric text.
@freezed
abstract class CsvColumnDraft with _$CsvColumnDraft {
  /// Creates one semantic field input.
  const factory CsvColumnDraft({required LogisticsCsvField field, required String rawNumber}) = _CsvColumnDraft;
}

/// Unsaved mappings for one voucher type; all types share one draft owner.
@freezed
abstract class CsvTypeDraft with _$CsvTypeDraft {
  /// Creates a type-specific mapping draft.
  const factory CsvTypeDraft({required String voucherType, required List<CsvColumnDraft> columns}) = _CsvTypeDraft;
}

/// State owned exclusively by one imports business flow.
@freezed
abstract class ImportsFlowState with _$ImportsFlowState {
  /// Creates the imports flow state value.
  const factory ImportsFlowState({
    LogisticsMasters? masters,
    @Default(false) bool busy,
    String? error,
    String? notice,
    int? partnerId,
    int? officeId,
    @Default([]) List<LogisticsCsvSetting> settings,
    LogisticsCsvSetting? setting,
    @Default('') String settingCode,
    @Default('') String settingName,
    @Default('0') String skipRecords,
    @Default([]) List<CsvTypeDraft> mappingDrafts,
    @Default('') String voucherType,
    @Default('import.csv') String fileName,
    @Default('') String csvText,
    LogisticsCsvFile? csvFile,
    @Default(LogisticsCsvEncoding.utf8) LogisticsCsvEncoding csvEncoding,
    @Default(false) bool uploadActive,
  }) = _ImportsFlowState;
  const ImportsFlowState._();

  /// A file may only use the saved mapping, never an unsaved draft.
  bool get canUpload {
    final saved = setting;
    if (saved?.id == null ||
        saved!.code != settingCode ||
        saved.name != settingName ||
        saved.skipRecords != int.tryParse(skipRecords)) {
      return false;
    }
    final drafts = mappingDrafts.where((draft) => draft.columns.isNotEmpty).toList();
    if (drafts.length != saved.mappings.length) return false;
    return drafts.every((draft) {
      final mapping = saved.mappings.where((m) => m.voucherType == draft.voucherType).firstOrNull;
      return mapping != null &&
          mapping.columns.length == draft.columns.length &&
          draft.columns.every(
            (c) => mapping.columns.any(
              (column) => column.field == c.field.wireKey && column.number == int.tryParse(c.rawNumber),
            ),
          );
    });
  }

  /// Whether choosing another setting would discard entered configuration.
  bool get hasSettingChanges =>
      !canUpload &&
      (setting != null ||
          settingCode.isNotEmpty ||
          settingName.isNotEmpty ||
          skipRecords != '0' ||
          mappingDrafts.any((draft) => draft.columns.isNotEmpty));

  /// Upload content belongs to the currently selected saved setting.
  bool get hasUploadContent => csvFile != null || csvText.isNotEmpty || uploadActive;

  /// Scope changes clear only this flow's local draft and status.
  bool get hasScopeContent =>
      hasSettingChanges || setting != null || csvFile != null || csvText.isNotEmpty || uploadActive;
}

/// Owns the imports flow and its retry identities.
@riverpod
final class ImportsFlowStore extends _$ImportsFlowStore {
  int _generation = 0;
  String? _pendingSignature;
  String? _pendingKey;
  ProviderSubscription<ImportsUploadState>? _uploadSubscription;
  ImportsUploadStore? _uploadOwner;

  void _endUpload() {
    final subscription = _uploadSubscription;
    if (subscription == null) return;
    if (ref.read(importsUploadStoreProvider).busy) _generation++;
    ref.read(importsUploadStoreProvider.notifier).end();
    state = state.copyWith(uploadActive: false, busy: false, error: null, notice: null);
    _uploadSubscription = null;
    _uploadOwner = null;
    subscription.close();
  }

  ImportsUploadStore _holdUpload() {
    if (_uploadSubscription == null) {
      _uploadSubscription = ref.listen(importsUploadStoreProvider, (_, _) {});
      ref.read(importsUploadStoreProvider.notifier).begin();
      state = state.copyWith(uploadActive: true);
    }
    final owner = ref.read(importsUploadStoreProvider.notifier);
    _uploadOwner = owner;
    return owner;
  }

  /// Resolves a declared stage in the immutable session workflow snapshot.
  String? routeForStage(ImportsStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return null;
    return session.configuration.workflows
        .where((w) => w.workflowId == 'imports')
        .firstOrNull
        ?.steps
        .where((step) => step.stepId == stage.name)
        .firstOrNull
        ?.routeId;
  }

  ImportsRepository get _repository => ref.read(importsRepositoryProvider);
  @override
  ImportsFlowState build() {
    _generation++;
    _pendingSignature = null;
    _pendingKey = null;
    ref.onDispose(() {
      _generation++;
      _uploadOwner?.stopResources();
      _uploadOwner = null;
      _uploadSubscription?.close();
      _uploadSubscription = null;
    });
    ref.watch(importsRepositoryProvider);
    return const ImportsFlowState();
  }

  /// Loads master data once for the active flow.
  Future<void> activate() async {
    if (state.masters != null || state.busy) return;
    await _read((generation) async {
      final masters = await _repository.masters();
      if (ref.mounted && generation == _generation) state = state.copyWith(masters: masters);
    });
  }

  /// Retries master loading after a failure.
  Future<void> retryLoad() => activate();

  /// Updates the code in the active setting draft.
  void setSettingCode(String value) => state = state.copyWith(settingCode: value);

  /// Updates the name in the active setting draft.
  void setSettingName(String value) => state = state.copyWith(settingName: value);

  /// Preserves the raw leading-record count for validation.
  void setSkipRecords(String value) => state = state.copyWith(skipRecords: value);

  /// Updates one field while retaining drafts for other voucher types.
  void setMappingColumn(LogisticsCsvField field, String column) {
    if (state.voucherType.isEmpty) {
      _invalid();
      return;
    }
    final current = state.mappingDrafts.where((draft) => draft.voucherType == state.voucherType).firstOrNull;
    final columns = [
      for (final input in current?.columns ?? <CsvColumnDraft>[])
        if (input.field != field) input,
      if (column.trim().isNotEmpty) CsvColumnDraft(field: field, rawNumber: column.trim()),
    ];
    state = state.copyWith(
      mappingDrafts: [
        for (final draft in state.mappingDrafts)
          if (draft.voucherType != state.voucherType) draft,
        CsvTypeDraft(voucherType: state.voucherType, columns: List.unmodifiable(columns)),
      ],
    );
  }

  /// Changes the displayed voucher type without losing its mapping draft.
  void setVoucherType(String value) {
    if (state.voucherType == value) return;
    _endUpload();
    state = state.copyWith(voucherType: value);
  }

  /// Updates the upload filename.
  void setFileName(String value) {
    if (state.fileName == value) return;
    _endUpload();
    state = state.copyWith(fileName: value);
  }

  /// Selects entered UTF-8 content instead of the picked file.
  void setCsv(String value) {
    if (state.csvText == value && state.csvFile == null) return;
    _endUpload();
    state = state.copyWith(csvText: value, csvFile: null, csvEncoding: LogisticsCsvEncoding.utf8);
  }

  /// Declares the encoding of the selected file bytes.
  void setEncoding(LogisticsCsvEncoding value) {
    if (state.csvEncoding == value) return;
    _endUpload();
    state = state.copyWith(csvEncoding: value);
  }

  /// Loads saved settings in the chosen organization and office scope.
  Future<bool> loadSettings() async {
    if (state.busy) return false;
    final generationAtStart = _generation;
    var loaded = false;
    final org = state.partnerId;
    if (org == null) {
      _invalid();
      return false;
    }
    await _read((generation) async {
      final settings = await _repository.csvSettings(org, state.officeId);
      if (ref.mounted && generation == _generation) {
        state = state.copyWith(settings: settings);
        loaded = true;
      }
    });
    return loaded && ref.mounted && generationAtStart == _generation;
  }

  /// Initializes the editable definition from a saved setting or a new draft.
  void editSetting(LogisticsCsvSetting? setting) {
    final changingSetting = state.setting?.id != setting?.id || state.setting?.version != setting?.version;
    if (changingSetting) _endUpload();
    state = state.copyWith(
      csvFile: changingSetting ? null : state.csvFile,
      csvText: changingSetting ? '' : state.csvText,
      setting: setting,
      settingCode: setting?.code ?? '',
      settingName: setting?.name ?? '',
      skipRecords: '${setting?.skipRecords ?? 0}',
      voucherType: setting?.mappings.firstOrNull?.voucherType ?? '',
      mappingDrafts: [
        for (final mapping in setting?.mappings ?? <LogisticsCsvMapping>[])
          CsvTypeDraft(
            voucherType: mapping.voucherType,
            columns: [
              for (final column in mapping.columns)
                CsvColumnDraft(
                  field: LogisticsCsvField.values.singleWhere((field) => field.wireKey == column.field),
                  rawNumber: '${column.number}',
                ),
            ],
          ),
      ],
    );
  }

  /// Validates and saves all voucher-type mappings atomically.
  Future<void> saveSetting() async {
    if (state.busy) return;
    final operationGeneration = _generation;
    final org = state.partnerId;
    final skip = int.tryParse(state.skipRecords);
    final mappings = <LogisticsCsvMapping>[];
    for (final draft in state.mappingDrafts) {
      if (draft.columns.isEmpty) continue;
      final columns = <LogisticsCsvColumn>[];
      for (final input in draft.columns) {
        final number = int.tryParse(input.rawNumber);
        if (number == null || number < 1) {
          _invalid();
          return;
        }
        columns.add(LogisticsCsvColumn(number: number, field: input.field.wireKey));
      }
      mappings.add(LogisticsCsvMapping(voucherType: draft.voucherType, columns: List.unmodifiable(columns)));
    }
    if (org == null ||
        skip == null ||
        skip < 0 ||
        mappings.isEmpty ||
        mappings.any((mapping) => mapping.voucherType.isEmpty) ||
        state.settingCode.trim().isEmpty ||
        state.settingName.trim().isEmpty) {
      _invalid();
      return;
    }
    final original = state.setting;
    final definition = LogisticsCsvSetting(
      id: original?.id,
      orgId: original?.orgId ?? org,
      officeId: original == null ? state.officeId : original.officeId,
      version: original?.version ?? 1,
      code: state.settingCode,
      name: state.settingName,
      skipRecords: skip,
      mappings: List.unmodifiable(mappings),
    );
    await _mutate('setting:$definition', (key, generation) async {
      final result = await _repository.saveCsvSetting(definition, key);
      if (ref.mounted && generation == _generation) editSetting(result);
    });
    if (ref.mounted && operationGeneration == _generation && state.error == null) await loadSettings();
  }

  /// Selects a native CSV file and preserves cancellation.
  Future<void> selectFile() => _read((generation) async {
    final file = await _repository.selectCsvFile();
    if (ref.mounted && generation == _generation && file != null) {
      _endUpload();
      state = state.copyWith(csvFile: file, fileName: file.name, csvText: '');
    }
  });

  /// Creates and uploads an import with identities retained for retry.
  Future<void> importCsv() async {
    if (state.busy) return;
    final setting = state.setting;
    if (setting?.id == null ||
        !state.canUpload ||
        state.voucherType.isEmpty ||
        !setting!.mappings.any((mapping) => mapping.voucherType == state.voucherType) ||
        state.fileName.isEmpty ||
        (state.csvText.isEmpty && state.csvFile == null)) {
      _invalid();
      return;
    }
    final bytes = state.csvFile == null
        ? Uint8List.fromList(utf8.encode(state.csvText))
        : Uint8List.fromList(state.csvFile!.bytes);
    final child = _holdUpload();
    await _read((generation) async {
      final job = await child.upload(setting, state.voucherType, state.fileName, bytes, state.csvEncoding);
      if (ref.mounted && generation == _generation && job != null) state = state.copyWith(notice: 'submitted');
    });
  }

  /// Refreshes the current child job without creating a new upload attempt.
  Future<void> refreshImport() async {
    if (_uploadSubscription == null || ref.read(importsUploadStoreProvider).job == null) return;
    final child = ref.read(importsUploadStoreProvider.notifier);
    await _read((generation) async {
      await child.refresh();
    });
  }

  /// Changes organization scope and clears its local work.
  void setPartner(int? value) {
    if (state.busy || state.partnerId == value) return;
    _endUpload();
    _pendingSignature = _pendingKey = null;
    state = ImportsFlowState(masters: state.masters, partnerId: value);
  }

  /// Changes office scope and clears its local work.
  void setOffice(int? value) {
    if (state.busy || state.officeId == value) return;
    _endUpload();
    _pendingSignature = _pendingKey = null;
    state = ImportsFlowState(masters: state.masters, partnerId: state.partnerId, officeId: value);
  }

  Future<void> _read(Future<void> Function(int generation) action) async {
    if (state.busy) return;
    final generation = _generation;
    state = state.copyWith(busy: true, error: null);
    try {
      await action(generation);
      if (ref.mounted && generation == _generation) state = state.copyWith(busy: false);
    } on Object catch (error, stackTrace) {
      _failure(error, stackTrace, generation, phase: 'action');
    }
  }

  Future<void> _mutate(String signature, Future<void> Function(String key, int generation) action) async {
    if (state.busy) return;
    if (_pendingSignature != signature) {
      _pendingSignature = signature;
      _pendingKey = ref.read(logisticsOperationIdFactoryProvider)();
    }
    await _read((generation) async {
      await action(_pendingKey!, generation);
      if (!ref.mounted || generation != _generation) return;
      _pendingSignature = null;
      _pendingKey = null;
      if (ref.mounted && generation == _generation) state = state.copyWith(notice: 'saved');
    });
  }

  void _failure(Object error, StackTrace stackTrace, int generation, {required String phase}) {
    if (!ref.mounted || generation != _generation) return;
    if (error is LogisticsFailure) {
      state = state.copyWith(busy: false, error: error.code, notice: null);
      return;
    }
    ref
        .read(appLoggerProvider)
        .error(
          AppLogEvent.logisticsOperationUnexpected,
          error,
          stackTrace,
          context: AppLogContext(attributes: {'workflow': 'imports', 'phase': phase}),
        );
    state = state.copyWith(busy: false, error: 'unexpected_failure', notice: null);
  }

  void _invalid() => state = state.copyWith(error: 'invalid_input', notice: null);
}
