import 'package:fl_app/domain/logistics/logistics_models.dart';

/// Data visible only to the scope screen.
abstract interface class ImportsScopeData {
  /// busy.
  bool get busy;

  /// error.
  String? get error;

  /// notice.
  String? get notice;

  /// masters.
  LogisticsMasters? get masters;

  /// partnerId.
  int? get partnerId;

  /// officeId.
  int? get officeId;

  /// Whether changing scope clears local work.
  bool get hasScopeContent;
}

/// Actions supported by the scope screen.
abstract interface class ImportsScopeFlow {
  /// Resolves a declared route from the immutable session snapshot.
  String? routeForStage(ImportsStage stage);

  /// setPartner.
  void setPartner(int? value);

  /// setOffice.
  void setOffice(int? value);

  /// loadSettings.
  Future<bool> loadSettings();

  /// retryLoad.
  Future<void> retryLoad();
}

/// Data visible only to the settings screen.
abstract interface class ImportsSettingsData {
  /// busy.
  bool get busy;

  /// error.
  String? get error;

  /// notice.
  String? get notice;

  /// settings.
  List<LogisticsCsvSetting> get settings;

  /// setting.
  LogisticsCsvSetting? get setting;

  /// settingCode.
  String get settingCode;

  /// settingName.
  String get settingName;

  /// skipRecords.
  String get skipRecords;

  /// voucherType.
  String get voucherType;

  /// mappingText.
  String get mappingText;

  /// canUpload.
  bool get canUpload;

  /// Whether switching settings would discard a draft.
  bool get hasSettingChanges;

  /// Whether another setting would abandon local upload content.
  bool get hasUploadContent;
}

/// Actions supported by the settings screen.
abstract interface class ImportsSettingsFlow {
  /// Resolves a declared route from the immutable session snapshot.
  String? routeForStage(ImportsStage stage);

  /// editSetting.
  void editSetting(LogisticsCsvSetting? value);

  /// setSettingCode.
  void setSettingCode(String value);

  /// setSettingName.
  void setSettingName(String value);

  /// setSkipRecords.
  void setSkipRecords(String value);

  /// setMappingColumn.
  void setMappingColumn(LogisticsCsvField field, String column);

  /// setVoucherType.
  void setVoucherType(String value);

  /// saveSetting.
  Future<void> saveSetting();

  /// loadSettings.
  Future<bool> loadSettings();
}

/// Data visible only to the upload screen.
abstract interface class ImportsUploadData {
  /// busy.
  bool get busy;

  /// error.
  String? get error;

  /// notice.
  String? get notice;

  /// setting.
  LogisticsCsvSetting? get setting;

  /// voucherType.
  String get voucherType;

  /// fileName.
  String get fileName;

  /// csvText.
  String get csvText;

  /// csvFile.
  LogisticsCsvFile? get csvFile;

  /// csvEncoding.
  LogisticsCsvEncoding get csvEncoding;

  /// importJob.
  LogisticsImportJob? get importJob;
}

/// Actions supported by the upload screen.
abstract interface class ImportsUploadFlow {
  /// Resolves a declared route from the immutable session snapshot.
  String? routeForStage(ImportsStage stage);

  /// setVoucherType.
  void setVoucherType(String value);

  /// setFileName.
  void setFileName(String value);

  /// setCsv.
  void setCsv(String value);

  /// setEncoding.
  void setEncoding(LogisticsCsvEncoding value);

  /// selectFile.
  Future<void> selectFile();

  /// importCsv.
  Future<void> importCsv();

  /// refreshImport.
  Future<void> refreshImport();
}

/// Typed stages declared by the immutable session workflow.
enum ImportsStage {
  /// The scope screen stage.
  scope,

  /// The settings screen stage.
  settings,

  /// The upload screen stage.
  upload,
}
