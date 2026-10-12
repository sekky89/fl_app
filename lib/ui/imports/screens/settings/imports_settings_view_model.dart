import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/imports/flow/contracts/imports_screen_contracts.dart';
import 'package:fl_app/ui/imports/flow/imports_screen_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'imports_settings_view_model.freezed.dart';
part 'imports_settings_view_model.g.dart';

/// Screen state for settings.
@freezed
abstract class ImportsSettingsViewState with _$ImportsSettingsViewState {
  /// Creates the imports settings view state value.
  const factory ImportsSettingsViewState({NavigationIntent? navigationIntent}) = _ImportsSettingsViewState;
}

/// Depends exclusively on the settings port.
@riverpod
final class ImportsSettingsViewModel extends _$ImportsSettingsViewModel {
  final _effects = UiEffectIdSequence('imports-settings');
  ImportsSettingsFlow get _flow => ref.read(importsSettingsFlowProvider);
  @override
  ImportsSettingsViewState build() => const ImportsSettingsViewState();

  /// editSetting.
  void editSetting(LogisticsCsvSetting? value) => _flow.editSetting(value);

  /// setSettingCode.
  void setSettingCode(String value) => _flow.setSettingCode(value);

  /// setSettingName.
  void setSettingName(String value) => _flow.setSettingName(value);

  /// setSkipRecords.
  void setSkipRecords(String value) => _flow.setSkipRecords(value);

  /// setMappingColumn.
  void setMappingColumn(LogisticsCsvField field, String column) => _flow.setMappingColumn(field, column);

  /// setVoucherType.
  void setVoucherType(String value) => _flow.setVoucherType(value);

  /// saveSetting.
  Future<void> saveSetting() => _flow.saveSetting();

  /// loadSettings.
  Future<bool> loadSettings() => _flow.loadSettings();

  /// Opens a declared stage without transferring business data through routes.
  void openStage(ImportsStage stage) {
    final routeId = _flow.routeForStage(stage);
    if (routeId == null) return;
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(id: _effects.next(), routeId: routeId),
    );
  }

  /// Consumes one navigation effect.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}
