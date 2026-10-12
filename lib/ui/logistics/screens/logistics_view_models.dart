import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/logistics/flow/logistics_screen_flow_adapters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'logistics_view_models.freezed.dart';
part 'logistics_view_models.g.dart';

/// Typed logistics hub view state.
@freezed
abstract class LogisticsHubViewState with _$LogisticsHubViewState {
  /// Creates the logistics hub view state value.
  const factory LogisticsHubViewState({@Default('') String search, NavigationIntent? navigationIntent}) =
      _LogisticsHubViewState;
}

/// Owns screen-only filtering and navigation effects, without business state copies.
@riverpod
final class LogisticsHubViewModel extends _$LogisticsHubViewModel {
  final _effects = UiEffectIdSequence('logistics-hub');

  /// Build.
  @override
  LogisticsHubViewState build() => const LogisticsHubViewState();

  /// Search.
  void search(String value) => state = state.copyWith(search: value);

  /// Selects  for the current operation.
  Future<void> select(LogisticsCandidate candidate) async {
    final accepted = await ref.read(logisticsHubFlowProvider).chooseCandidate(candidate);
    if (!ref.mounted || !accepted) return;
    final workflow = ref.read(logisticsHubDataProvider).workflow;
    if (workflow == null) return;
    final session = ref.read(sessionViewProvider);
    if (session is! SessionReady) return;
    final declaration = session.configuration.workflows.singleWhere((entry) => entry.workflowId == workflow.name);
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(
        id: _effects.next(),
        routeId: declaration.step2.routeId,
        pathParameters: [
          RouteParameter(name: 'workflowId', value: workflow.name),
          RouteParameter(name: 'step1ItemId', value: '${candidate.id}'),
        ],
      ),
    );
  }

  /// Consume navigation.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }
}

/// Typed logistics work view state.
@freezed
abstract class LogisticsWorkViewState with _$LogisticsWorkViewState {
  /// Creates the logistics work view state value.
  const factory LogisticsWorkViewState({
    @Default(false) bool shipmentConfirmed,
    @Default(false) bool confirmationRequired,
  }) = _LogisticsWorkViewState;
}

/// Owns the shipment check confirmation separately from persisted business data.
@riverpod
final class LogisticsWorkViewModel extends _$LogisticsWorkViewModel {
  /// Build.
  @override
  LogisticsWorkViewState build() => const LogisticsWorkViewState();

  /// Confirm shipment.
  void confirmShipment({required bool value}) =>
      state = state.copyWith(shipmentConfirmed: value, confirmationRequired: false);

  /// Submit.
  Future<void> submit() async {
    final data = ref.read(logisticsWorkDataProvider);
    if (data.workflow == LogisticsWorkflow.shipping && !state.shipmentConfirmed) {
      state = state.copyWith(confirmationRequired: true);
      return;
    }
    await ref.read(logisticsWorkFlowProvider).submitWork();
    if (ref.mounted) state = state.copyWith(shipmentConfirmed: false);
  }
}
