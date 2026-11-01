import 'dart:async';
import 'package:fl_app/app/composition/imports/imports_providers.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/logistics/logistics_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/imports/imports_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/imports/screens/imports_stages.dart';
import 'package:fl_app/ui/imports/screens/settings/csv_setting_draft.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'imports_settings_view_model.freezed.dart';
part 'imports_settings_view_model.g.dart';

/// Immutable screen-owned display and input state.
@freezed
abstract class ImportsSettingsViewState with _$ImportsSettingsViewState {
  /// Creates the immutable screen state.
  const factory ImportsSettingsViewState({
    required int partnerId,
    @Default(false) bool busy,
    @Default(false) bool hasPendingUpdate,
    String? error,
    String? notice,
    NavigationIntent? navigationIntent,
    int? officeId,
    @Default([]) List<LogisticsCsvSetting> settings,
    LogisticsCsvSetting? setting,
    @Default('') String settingCode,
    @Default('') String settingName,
    @Default('0') String skipRecords,
    @Default([]) List<CsvTypeDraft> mappingDrafts,
    @Default('') String voucherType,
  }) = _ImportsSettingsViewState;
  const ImportsSettingsViewState._();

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

  /// Whether this screen owns upload content.
  bool get hasUploadContent => false;

  /// Converts validated input into the immutable saved-setting definition.
  LogisticsCsvSetting? toDefinition() {
    final org = partnerId;
    final skip = int.tryParse(skipRecords);
    final mappings = <LogisticsCsvMapping>[];
    for (final draft in mappingDrafts) {
      if (draft.columns.isEmpty) continue;
      final columns = <LogisticsCsvColumn>[];
      for (final input in draft.columns) {
        final number = int.tryParse(input.rawNumber);
        if (number == null || number < 1) {
          return null;
        }
        columns.add(LogisticsCsvColumn(number: number, field: input.field.wireKey));
      }
      mappings.add(LogisticsCsvMapping(voucherType: draft.voucherType, columns: List.unmodifiable(columns)));
    }
    if (skip == null ||
        skip < 0 ||
        mappings.isEmpty ||
        mappings.any((mapping) => mapping.voucherType.isEmpty) ||
        settingCode.trim().isEmpty ||
        settingName.trim().isEmpty) {
      return null;
    }
    final original = setting;
    return LogisticsCsvSetting(
      id: original?.id,
      orgId: original?.orgId ?? org,
      officeId: original == null ? officeId : original.officeId,
      version: original?.version ?? 1,
      code: settingCode,
      name: settingName,
      skipRecords: skip,
      mappings: List.unmodifiable(mappings),
    );
  }

  /// Creates editable values from a saved setting without changing route scope.
  ImportsSettingsViewState withSetting(LogisticsCsvSetting? setting) {
    return copyWith(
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
}

/// Owns this screen’s reads, actions and navigation effects.
@riverpod
final class ImportsSettingsViewModel extends _$ImportsSettingsViewModel {
  int _generation = 0;
  String? _pendingSignature;
  String? _pendingKey;
  Future<void> Function(String, int)? _pendingMutation;
  final _effects = UiEffectIdSequence('imports-screen');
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
      if (ref.mounted && generation == _generation) state = state.copyWith(busy: false);
    }
  }

  Future<void> _mutate(String signature, Future<void> Function(String key, int generation) action) async {
    if (_pendingSignature != null && _pendingSignature != signature) {
      state = state.copyWith(error: 'request.in_progress');
      return;
    }
    _pendingSignature ??= signature;
    _pendingKey ??= ref.read(logisticsOperationIdFactoryProvider)();
    _pendingMutation ??= action;
    state = state.copyWith(hasPendingUpdate: true);
    await retryPending();
  }

  /// Replays the original definition and ID without replacing the editable draft.
  Future<void> retryPending() async {
    final key = _pendingKey;
    final request = _pendingMutation;
    if (key == null || request == null) return;
    var applied = false;
    await _read((generation) async {
      try {
        await request(key, generation);
        if (!ref.mounted || generation != _generation || _pendingKey != key) return;
        _pendingSignature = _pendingKey = null;
        _pendingMutation = null;
        state = state.copyWith(notice: 'saved', hasPendingUpdate: false);
        applied = true;
      } on LogisticsFailure catch (error) {
        if (ref.mounted &&
            generation == _generation &&
            _pendingKey == key &&
            error.outcome == LogisticsFailureOutcome.notApplied) {
          _pendingSignature = _pendingKey = null;
          _pendingMutation = null;
          state = state.copyWith(hasPendingUpdate: false);
        }
        rethrow;
      }
    });
    if (ref.mounted && applied) await loadSettings();
  }

  void _invalid() => state = state.copyWith(error: 'invalid_input', notice: null);

  /// Consumes only the navigation effect observed by the View.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }

  @override
  ImportsSettingsViewState build(int partnerId, {int? officeId}) {
    ref.onDispose(() {
      _generation++;
    });

    unawaited(
      Future<void>.microtask(() async {
        if (ref.mounted) await refresh();
      }),
    );
    return ImportsSettingsViewState(partnerId: partnerId, officeId: officeId);
  }

  /// Updates the editable setting code.
  void setSettingCode(String value) => state = state.copyWith(settingCode: value);

  /// Updates the editable setting name.
  void setSettingName(String value) => state = state.copyWith(settingName: value);

  /// Preserves raw leading-record input for validation.
  void setSkipRecords(String value) => state = state.copyWith(skipRecords: value);

  /// Updates one field while retaining other type-specific drafts.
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

  /// Loads saved settings for the declared organization and office.
  Future<bool> loadSettings() async {
    final generationAtStart = _generation + 1;
    var loaded = false;
    final org = state.partnerId;
    await _read((generation) async {
      final settings = await _repository.csvSettings(org, state.officeId);
      if (ref.mounted && generation == _generation) {
        state = state.copyWith(settings: settings);
        loaded = true;
      }
    });
    return loaded && ref.mounted && generationAtStart == _generation;
  }

  /// Initializes editable model values from the selected saved setting.
  void editSetting(LogisticsCsvSetting? setting) => state = state.withSetting(setting);

  /// Validates the model, saves it and refreshes the scoped list.
  Future<void> saveSetting() async {
    final definition = state.toDefinition();
    if (definition == null) {
      _invalid();
      return;
    }
    await _mutate('setting:$definition', (key, generation) async {
      final result = await _repository.saveCsvSetting(definition, key);
      if (!ref.mounted || generation != _generation) return;
      if (state.toDefinition() == definition) {
        editSetting(result);
      } else if (state.setting?.id == definition.id) {
        // Keep a newer draft while advancing the saved version it will update.
        state = state.copyWith(setting: result);
      }
    });
  }

  /// Retrieves the latest data for this screen or operation.
  Future<void> refresh() async {
    await loadSettings();
  }

  /// Changes the displayed voucher type.
  void setVoucherType(String value) => state = state.copyWith(voucherType: value);

  /// Returns the raw column input for the displayed voucher type.
  String mappingColumn(LogisticsCsvField field) =>
      state.mappingDrafts
          .where((d) => d.voucherType == state.voucherType)
          .firstOrNull
          ?.columns
          .where((c) => c.field == field)
          .firstOrNull
          ?.rawNumber ??
      '';

  /// Emits navigation containing only route scope and target IDs.
  void openStage(ImportsStage stage) {
    final configuration = ref.read(sessionViewProvider).configuration;
    final routeId = configuration?.workflows
        .where((w) => w.workflowId == 'imports')
        .firstOrNull
        ?.steps
        .where((step) => step.stepId == stage.name)
        .firstOrNull
        ?.routeId;
    final partner = state.partnerId;
    if (routeId == null) return;
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(
        id: _effects.next(),
        routeId: routeId,
        queryParameters: [
          RouteParameter(name: 'partnerId', value: '$partner'),
          if (state.officeId != null) RouteParameter(name: 'officeId', value: '${state.officeId}'),
          if (stage == ImportsStage.upload && state.setting?.id != null)
            RouteParameter(name: 'settingId', value: '${state.setting!.id}'),
        ],
      ),
    );
  }
}
