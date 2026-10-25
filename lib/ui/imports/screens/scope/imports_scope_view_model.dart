import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/imports/flow/imports_flow_store.dart';
import 'package:fl_app/ui/imports/flow/imports_stages.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'imports_scope_view_model.freezed.dart';
part 'imports_scope_view_model.g.dart';

/// Screen state for scope.
@freezed
abstract class ImportsScopeViewState with _$ImportsScopeViewState {
  /// Creates the imports scope view state value.
  const factory ImportsScopeViewState({NavigationIntent? navigationIntent}) = _ImportsScopeViewState;
}

/// Owns screen interaction and delegates business actions to its Flow.
@riverpod
final class ImportsScopeViewModel extends _$ImportsScopeViewModel {
  final _effects = UiEffectIdSequence('imports-scope');
  ImportsFlowStore get _flow => ref.read(importsFlowStoreProvider.notifier);
  @override
  ImportsScopeViewState build() => const ImportsScopeViewState();

  /// Offices shown for the selected organization.
  List<LogisticsMaster> availableOffices() {
    final flow = ref.read(importsFlowStoreProvider);
    return flow.masters?.offices.where((office) => office.orgId == flow.partnerId).toList() ?? [];
  }

  /// setPartner.
  void setPartner(int? value) => _flow.setPartner(value);

  /// setOffice.
  void setOffice(int? value) => _flow.setOffice(value);

  /// loadSettings.
  Future<bool> loadSettings() => _flow.loadSettings();

  /// retryLoad.
  Future<void> retryLoad() => _flow.retryLoad();

  /// Loads settings before entering their stage.
  Future<void> loadAndOpenSettings() async {
    final loaded = await _flow.loadSettings();
    if (ref.mounted && loaded) openStage(ImportsStage.settings);
  }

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
