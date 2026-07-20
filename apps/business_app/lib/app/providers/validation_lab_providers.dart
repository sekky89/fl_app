import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Deterministic update-send behavior selected for a validation session.
///
/// The classifications intentionally mirror the decisions an update client
/// and the outbox need to make, without exposing transport status codes to UI.
enum SendOutcomeFixture {
  onlineSuccess,
  offline,
  transientFailure,
  pessimisticLockConflict,
  dataConflict,
  serverValidation,
}

/// Selects whether a login session uses deterministic in-process fixtures or
/// the generated client connected to the strict mock API.
enum InventoryDataSource { fixture, mockApi }

/// Feedback combinations exercised by the scan-decision performance probe.
enum FeedbackProbeFixture { none, audioOnly, hapticOnly, audioAndHaptic }

final class ValidationLabState {
  const ValidationLabState({
    required this.activeDataProfile,
    required this.pendingDataProfile,
    required this.activeSendOutcome,
    required this.pendingSendOutcome,
    required this.activeDataSource,
    required this.pendingDataSource,
    required this.activeApiBaseUrl,
    required this.pendingApiBaseUrl,
    required this.feedbackProbeFixture,
  });

  const ValidationLabState.initial()
    : activeDataProfile = InventoryDataProfile.small,
      pendingDataProfile = InventoryDataProfile.small,
      activeSendOutcome = SendOutcomeFixture.onlineSuccess,
      pendingSendOutcome = SendOutcomeFixture.onlineSuccess,
      activeDataSource = InventoryDataSource.fixture,
      pendingDataSource = InventoryDataSource.fixture,
      activeApiBaseUrl = 'http://127.0.0.1:8080',
      pendingApiBaseUrl = 'http://127.0.0.1:8080',
      feedbackProbeFixture = FeedbackProbeFixture.audioAndHaptic;

  final InventoryDataProfile activeDataProfile;
  final InventoryDataProfile pendingDataProfile;
  final SendOutcomeFixture activeSendOutcome;
  final SendOutcomeFixture pendingSendOutcome;
  final InventoryDataSource activeDataSource;
  final InventoryDataSource pendingDataSource;
  final String activeApiBaseUrl;
  final String pendingApiBaseUrl;
  final FeedbackProbeFixture feedbackProbeFixture;

  bool get hasPendingChanges =>
      activeDataProfile != pendingDataProfile ||
      activeSendOutcome != pendingSendOutcome ||
      activeDataSource != pendingDataSource ||
      activeApiBaseUrl != pendingApiBaseUrl;
}

final validationLabControllerProvider = NotifierProvider<ValidationLabController, ValidationLabState>(
  ValidationLabController.new,
);

/// App-scoped debug fixture selection.
///
/// Pending changes become active only when a new login session starts, so an
/// in-progress business flow never observes a repository swap.
final class ValidationLabController extends Notifier<ValidationLabState> {
  @override
  ValidationLabState build() => const ValidationLabState.initial();

  void selectDataProfile(InventoryDataProfile profile) {
    state = ValidationLabState(
      activeDataProfile: state.activeDataProfile,
      pendingDataProfile: profile,
      activeSendOutcome: state.activeSendOutcome,
      pendingSendOutcome: state.pendingSendOutcome,
      activeDataSource: state.activeDataSource,
      pendingDataSource: state.pendingDataSource,
      activeApiBaseUrl: state.activeApiBaseUrl,
      pendingApiBaseUrl: state.pendingApiBaseUrl,
      feedbackProbeFixture: state.feedbackProbeFixture,
    );
  }

  void selectSendOutcome(SendOutcomeFixture outcome) {
    state = ValidationLabState(
      activeDataProfile: state.activeDataProfile,
      pendingDataProfile: state.pendingDataProfile,
      activeSendOutcome: state.activeSendOutcome,
      pendingSendOutcome: outcome,
      activeDataSource: state.activeDataSource,
      pendingDataSource: state.pendingDataSource,
      activeApiBaseUrl: state.activeApiBaseUrl,
      pendingApiBaseUrl: state.pendingApiBaseUrl,
      feedbackProbeFixture: state.feedbackProbeFixture,
    );
  }

  void selectDataSource(InventoryDataSource source) {
    state = ValidationLabState(
      activeDataProfile: state.activeDataProfile,
      pendingDataProfile: state.pendingDataProfile,
      activeSendOutcome: state.activeSendOutcome,
      pendingSendOutcome: state.pendingSendOutcome,
      activeDataSource: state.activeDataSource,
      pendingDataSource: source,
      activeApiBaseUrl: state.activeApiBaseUrl,
      pendingApiBaseUrl: state.pendingApiBaseUrl,
      feedbackProbeFixture: state.feedbackProbeFixture,
    );
  }

  void setApiBaseUrl(String value) {
    state = ValidationLabState(
      activeDataProfile: state.activeDataProfile,
      pendingDataProfile: state.pendingDataProfile,
      activeSendOutcome: state.activeSendOutcome,
      pendingSendOutcome: state.pendingSendOutcome,
      activeDataSource: state.activeDataSource,
      pendingDataSource: state.pendingDataSource,
      activeApiBaseUrl: state.activeApiBaseUrl,
      pendingApiBaseUrl: value.trim(),
      feedbackProbeFixture: state.feedbackProbeFixture,
    );
  }

  void selectFeedbackProbeFixture(FeedbackProbeFixture fixture) {
    state = ValidationLabState(
      activeDataProfile: state.activeDataProfile,
      pendingDataProfile: state.pendingDataProfile,
      activeSendOutcome: state.activeSendOutcome,
      pendingSendOutcome: state.pendingSendOutcome,
      activeDataSource: state.activeDataSource,
      pendingDataSource: state.pendingDataSource,
      activeApiBaseUrl: state.activeApiBaseUrl,
      pendingApiBaseUrl: state.pendingApiBaseUrl,
      feedbackProbeFixture: fixture,
    );
  }

  void activatePending() {
    state = ValidationLabState(
      activeDataProfile: state.pendingDataProfile,
      pendingDataProfile: state.pendingDataProfile,
      activeSendOutcome: state.pendingSendOutcome,
      pendingSendOutcome: state.pendingSendOutcome,
      activeDataSource: state.pendingDataSource,
      pendingDataSource: state.pendingDataSource,
      activeApiBaseUrl: state.pendingApiBaseUrl,
      pendingApiBaseUrl: state.pendingApiBaseUrl,
      feedbackProbeFixture: state.feedbackProbeFixture,
    );
  }
}
