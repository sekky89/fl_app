import 'dart:async';
import 'package:fl_app/app/composition/imports/imports_providers.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/imports/imports_repository.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/imports/screens/imports_stages.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'imports_scope_view_model.g.dart';
part 'imports_scope_view_model.freezed.dart';

/// Immutable screen-owned display and input state.
@freezed
abstract class ImportsScopeViewState with _$ImportsScopeViewState {
  /// Creates the immutable screen state.
  const factory ImportsScopeViewState({
    @Default(false) bool busy,
    String? error,
    String? notice,
    NavigationIntent? navigationIntent,
    LogisticsMasters? masters,
    int? partnerId,
    int? officeId,
  }) = _ImportsScopeViewState;
  const ImportsScopeViewState._();

  /// Whether changing scope would discard screen-owned work.
  bool get hasScopeContent => false;
}

/// Owns this screen’s reads, actions and navigation effects.
@riverpod
final class ImportsScopeViewModel extends _$ImportsScopeViewModel {
  int _generation = 0;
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

  /// Consumes only the navigation effect observed by the View.
  void consumeNavigation(UiEffectId id) {
    if (state.navigationIntent?.id == id) state = state.copyWith(navigationIntent: null);
  }

  @override
  ImportsScopeViewState build() {
    ref.onDispose(() {
      _generation++;
    });

    unawaited(
      Future<void>.microtask(() async {
        if (ref.mounted) await refresh();
      }),
    );
    return const ImportsScopeViewState();
  }

  /// Returns offices belonging to the selected organization.
  List<LogisticsMaster> availableOffices() =>
      state.masters?.offices.where((r) => r.orgId == state.partnerId).toList() ?? [];

  /// Retrieves the latest data for this screen or operation.
  Future<void> refresh() => _read((generation) async {
    final masters = await _repository.masters();
    if (ref.mounted && generation == _generation) state = state.copyWith(masters: masters);
  });

  /// Retries this screen’s initial data loading.
  Future<void> retryLoad() => refresh();

  /// Changes organization and clears the previous office selection.
  void setPartner(int? value) => state = state.copyWith(partnerId: value, officeId: null);

  /// Changes the screen-owned office selection.
  void setOffice(int? value) => state = state.copyWith(officeId: value);

  /// Opens settings using the selected route scope.
  Future<void> loadAndOpenSettings() async => openStage(ImportsStage.settings);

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
    if (routeId == null || partner == null) return;
    state = state.copyWith(
      navigationIntent: OpenRouteNavigationIntent(
        id: _effects.next(),
        routeId: routeId,
        queryParameters: [
          RouteParameter(name: 'partnerId', value: '$partner'),
          if (state.officeId != null) RouteParameter(name: 'officeId', value: '${state.officeId}'),
        ],
      ),
    );
  }
}
