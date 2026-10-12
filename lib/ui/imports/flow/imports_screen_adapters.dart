import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/imports/flow/contracts/imports_screen_contracts.dart';
import 'package:fl_app/ui/imports/flow/imports_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'imports_screen_adapters.g.dart';

/// Scope data projection.
@riverpod
ImportsScopeData importsScopeData(Ref ref) => ref.watch(importsFlowStoreProvider);

/// Scope action port.
@riverpod
ImportsScopeFlow importsScopeFlow(Ref ref) => _ScopePort(ref);

class _ScopePort implements ImportsScopeFlow {
  const _ScopePort(this.ref);
  @override
  String? routeForStage(ImportsStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return null;
    return session.configuration.workflows
        .where((w) => w.workflowId == 'imports')
        .firstOrNull
        ?.steps
        .where((s) => s.stepId == stage.name)
        .firstOrNull
        ?.routeId;
  }

  final Ref ref;
  ImportsFlowStore get _flow => ref.read(importsFlowStoreProvider.notifier);
  @override
  void setPartner(int? value) => _flow.setPartner(value);
  @override
  void setOffice(int? value) => _flow.setOffice(value);
  @override
  Future<bool> loadSettings() => _flow.loadSettings();
  @override
  Future<void> retryLoad() => _flow.retryLoad();
}

/// Settings data projection.
@riverpod
ImportsSettingsData importsSettingsData(Ref ref) => ref.watch(importsFlowStoreProvider);

/// Settings action port.
@riverpod
ImportsSettingsFlow importsSettingsFlow(Ref ref) => _SettingsPort(ref);

class _SettingsPort implements ImportsSettingsFlow {
  const _SettingsPort(this.ref);
  @override
  String? routeForStage(ImportsStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return null;
    return session.configuration.workflows
        .where((w) => w.workflowId == 'imports')
        .firstOrNull
        ?.steps
        .where((s) => s.stepId == stage.name)
        .firstOrNull
        ?.routeId;
  }

  final Ref ref;
  ImportsFlowStore get _flow => ref.read(importsFlowStoreProvider.notifier);
  @override
  void editSetting(LogisticsCsvSetting? value) => _flow.editSetting(value);
  @override
  void setSettingCode(String value) => _flow.setSettingCode(value);
  @override
  void setSettingName(String value) => _flow.setSettingName(value);
  @override
  void setSkipRecords(String value) => _flow.setSkipRecords(value);
  @override
  void setMappingColumn(LogisticsCsvField field, String column) => _flow.setMappingColumn(field, column);
  @override
  void setVoucherType(String value) => _flow.setVoucherType(value);
  @override
  Future<void> saveSetting() => _flow.saveSetting();
  @override
  Future<bool> loadSettings() => _flow.loadSettings();
}

/// Upload data projection.
@riverpod
ImportsUploadData importsUploadData(Ref ref) => ref.watch(importsFlowStoreProvider);

/// Upload action port.
@riverpod
ImportsUploadFlow importsUploadFlow(Ref ref) => _UploadPort(ref);

class _UploadPort implements ImportsUploadFlow {
  const _UploadPort(this.ref);
  @override
  String? routeForStage(ImportsStage stage) {
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return null;
    return session.configuration.workflows
        .where((w) => w.workflowId == 'imports')
        .firstOrNull
        ?.steps
        .where((s) => s.stepId == stage.name)
        .firstOrNull
        ?.routeId;
  }

  final Ref ref;
  ImportsFlowStore get _flow => ref.read(importsFlowStoreProvider.notifier);
  @override
  void setVoucherType(String value) => _flow.setVoucherType(value);
  @override
  void setFileName(String value) => _flow.setFileName(value);
  @override
  void setCsv(String value) => _flow.setCsv(value);
  @override
  void setEncoding(LogisticsCsvEncoding value) => _flow.setEncoding(value);
  @override
  Future<void> selectFile() => _flow.selectFile();
  @override
  Future<void> importCsv() => _flow.importCsv();
  @override
  Future<void> refreshImport() => _flow.refreshImport();
}
