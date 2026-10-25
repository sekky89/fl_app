import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/imports/flow/imports_flow_store.dart';
import 'package:fl_app/ui/imports/flow/imports_stages.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'imports_upload_view_model.freezed.dart';
part 'imports_upload_view_model.g.dart';

/// Screen state for upload.
@freezed
abstract class ImportsUploadViewState with _$ImportsUploadViewState {
  /// Creates the imports upload view state value.
  const factory ImportsUploadViewState({NavigationIntent? navigationIntent}) = _ImportsUploadViewState;
}

/// Owns screen interaction and delegates business actions to its Flow.
@riverpod
final class ImportsUploadViewModel extends _$ImportsUploadViewModel {
  final _effects = UiEffectIdSequence('imports-upload');
  ImportsFlowStore get _flow => ref.read(importsFlowStoreProvider.notifier);
  @override
  ImportsUploadViewState build() => const ImportsUploadViewState();

  /// setVoucherType.
  void setVoucherType(String value) => _flow.setVoucherType(value);

  /// setFileName.
  void setFileName(String value) => _flow.setFileName(value);

  /// setCsv.
  void setCsv(String value) => _flow.setCsv(value);

  /// setEncoding.
  void setEncoding(LogisticsCsvEncoding value) => _flow.setEncoding(value);

  /// selectFile.
  Future<void> selectFile() => _flow.selectFile();

  /// importCsv.
  Future<void> importCsv() => _flow.importCsv();

  /// refreshImport.
  Future<void> refreshImport() => _flow.refreshImport();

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
