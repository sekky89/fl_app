import 'package:fl_app/domain/validation/validation_scenario.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'validation_probe_config_controller.freezed.dart';
part 'validation_probe_config_controller.g.dart';

/// Selects whether a login session uses deterministic in-process fixtures or
/// the generated client connected to the strict mock API.
enum InventoryDataSource { fixture, mockApi }

@freezed
abstract class ValidationProbeConfig with _$ValidationProbeConfig {
  const ValidationProbeConfig._();

  const factory ValidationProbeConfig({
    @Default(InventoryDataProfile.small) InventoryDataProfile activeDataProfile,
    @Default(InventoryDataProfile.small) InventoryDataProfile pendingDataProfile,
    @Default(SendOutcomeFixture.onlineSuccess) SendOutcomeFixture activeSendOutcome,
    @Default(SendOutcomeFixture.onlineSuccess) SendOutcomeFixture pendingSendOutcome,
    @Default(InventoryDataSource.fixture) InventoryDataSource activeDataSource,
    @Default(InventoryDataSource.fixture) InventoryDataSource pendingDataSource,
    @Default('http://127.0.0.1:8080') String activeApiBaseUrl,
    @Default('http://127.0.0.1:8080') String pendingApiBaseUrl,
  }) = _ValidationProbeConfig;

  bool get hasPendingChanges =>
      activeDataProfile != pendingDataProfile ||
      activeSendOutcome != pendingSendOutcome ||
      activeDataSource != pendingDataSource ||
      activeApiBaseUrl != pendingApiBaseUrl;
}

/// App-scoped probe configuration. Pending values become active atomically at
/// the next login-session boundary.
@Riverpod(keepAlive: true)
final class ValidationProbeConfigController extends _$ValidationProbeConfigController {
  @override
  ValidationProbeConfig build() => const ValidationProbeConfig();

  void selectDataProfile(InventoryDataProfile profile) {
    state = state.copyWith(pendingDataProfile: profile);
  }

  void selectSendOutcome(SendOutcomeFixture outcome) {
    state = state.copyWith(pendingSendOutcome: outcome);
  }

  void selectDataSource(InventoryDataSource source) {
    state = state.copyWith(pendingDataSource: source);
  }

  void setApiBaseUrl(String value) {
    state = state.copyWith(pendingApiBaseUrl: value.trim());
  }

  void activatePending() {
    state = state.copyWith(
      activeDataProfile: state.pendingDataProfile,
      activeSendOutcome: state.pendingSendOutcome,
      activeDataSource: state.pendingDataSource,
      activeApiBaseUrl: state.pendingApiBaseUrl,
    );
  }
}
