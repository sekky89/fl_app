import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/imports/flow/imports_flow_store.dart';
import 'package:fl_app/ui/imports/flow/imports_upload_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'imports_flow_data.g.dart';

/// Read-only composition of parent facts and the active child, never stored by either owner.
class ImportsFlowData {
  /// Composes current immutable snapshots without retaining an inactive child.
  const ImportsFlowData(this.flow, this.child);

  /// Parent flow facts.
  final ImportsFlowState flow;

  /// Active child snapshot, absent after logical end.
  final ImportsUploadState? child;

  /// Current masters.
  LogisticsMasters? get masters => flow.masters;

  /// Current busy.
  bool get busy => flow.busy;

  /// Current error.
  String? get error => flow.error;

  /// Current notice.
  String? get notice => flow.notice;

  /// Current partnerId.
  int? get partnerId => flow.partnerId;

  /// Current officeId.
  int? get officeId => flow.officeId;

  /// Current settings.
  List<LogisticsCsvSetting> get settings => flow.settings;

  /// Current setting.
  LogisticsCsvSetting? get setting => flow.setting;

  /// Current settingCode.
  String get settingCode => flow.settingCode;

  /// Current settingName.
  String get settingName => flow.settingName;

  /// Current skipRecords.
  String get skipRecords => flow.skipRecords;

  /// Current voucherType.
  String get voucherType => flow.voucherType;

  /// Current canUpload.
  bool get canUpload => flow.canUpload;

  /// Current hasSettingChanges.
  bool get hasSettingChanges => flow.hasSettingChanges;

  /// Current hasUploadContent.
  bool get hasUploadContent => flow.hasUploadContent;

  /// Current hasScopeContent.
  bool get hasScopeContent => flow.hasScopeContent;

  /// Current fileName.
  String get fileName => flow.fileName;

  /// Current csvText.
  String get csvText => flow.csvText;

  /// Current csvFile.
  LogisticsCsvFile? get csvFile => flow.csvFile;

  /// Current csvEncoding.
  LogisticsCsvEncoding get csvEncoding => flow.csvEncoding;

  /// Current upload job from its sole business owner.
  LogisticsImportJob? get importJob => child?.job;
}

/// Observes a child only while its parent explicitly owns its logical lifetime.
@riverpod
ImportsFlowData importsFlowData(Ref ref) {
  final flow = ref.watch(importsFlowStoreProvider);
  return ImportsFlowData(flow, flow.uploadActive ? ref.watch(importsUploadStoreProvider) : null);
}
