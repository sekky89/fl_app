import 'package:fl_app/ui/devtools/validation/view_models/validation_probe_config_provider.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

export 'package:fl_app/ui/devtools/validation/view_models/validation_probe_config_provider.dart'
    show InventoryDataSource;

part 'validation_lab_view_model.freezed.dart';
part 'validation_lab_view_model.g.dart';

/// Feedback combinations exercised by the scan-decision performance probe.
enum FeedbackProbeFixture { none, audioOnly, hapticOnly, audioAndHaptic }

@freezed
abstract class ValidationLabState with _$ValidationLabState {
  const ValidationLabState._();

  const factory ValidationLabState({
    required ValidationProbeConfig config,
    required FeedbackProbeFixture feedbackProbeFixture,
  }) = _ValidationLabState;

  InventoryDataProfile get activeDataProfile => config.activeDataProfile;
  InventoryDataProfile get pendingDataProfile => config.pendingDataProfile;
  SendOutcomeFixture get activeSendOutcome => config.activeSendOutcome;
  SendOutcomeFixture get pendingSendOutcome => config.pendingSendOutcome;
  InventoryDataSource get activeDataSource => config.activeDataSource;
  InventoryDataSource get pendingDataSource => config.pendingDataSource;
  String get activeApiBaseUrl => config.activeApiBaseUrl;
  String get pendingApiBaseUrl => config.pendingApiBaseUrl;
  bool get hasPendingChanges => config.hasPendingChanges;
}

@Riverpod(keepAlive: true)
final class _FeedbackProbeFixture extends _$FeedbackProbeFixture {
  @override
  FeedbackProbeFixture build() => FeedbackProbeFixture.audioAndHaptic;

  void select(FeedbackProbeFixture fixture) => state = fixture;
}

/// UI-facing command facade for the App-scoped validation configuration.
@Riverpod(keepAlive: true)
final class ValidationLabController extends _$ValidationLabController {
  @override
  ValidationLabState build() => ValidationLabState(
    config: ref.watch(validationProbeConfigControllerProvider),
    feedbackProbeFixture: ref.watch(_feedbackProbeFixtureProvider),
  );

  void selectDataProfile(InventoryDataProfile profile) {
    ref.read(validationProbeConfigControllerProvider.notifier).selectDataProfile(profile);
  }

  void selectSendOutcome(SendOutcomeFixture outcome) {
    ref.read(validationProbeConfigControllerProvider.notifier).selectSendOutcome(outcome);
  }

  void selectDataSource(InventoryDataSource source) {
    ref.read(validationProbeConfigControllerProvider.notifier).selectDataSource(source);
  }

  void setApiBaseUrl(String value) {
    ref.read(validationProbeConfigControllerProvider.notifier).setApiBaseUrl(value);
  }

  void selectFeedbackProbeFixture(FeedbackProbeFixture fixture) {
    ref.read(_feedbackProbeFixtureProvider.notifier).select(fixture);
  }

  void activatePending() {
    ref.read(validationProbeConfigControllerProvider.notifier).activatePending();
  }
}
