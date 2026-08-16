import 'package:design_system/design_system.dart' as ds;

abstract final class TestSemanticIds {
  static const primary = ds.SemanticId('test.primary');
  static const state = ds.SemanticId('test.state');
  static const stateAction = ds.SemanticId('test.state.action');
  static const dialog = ds.SemanticId('test.dialog');
  static const dialogCancel = ds.SemanticId('test.dialog.cancel');
  static const dialogConfirm = ds.SemanticId('test.dialog.confirm');
  static const sheet = ds.SemanticId('test.sheet');
  static const overlay = ds.SemanticId('test.overlay');
  static const overlayPrimary = ds.SemanticId('test.overlay.primary');
  static const overlaySecondary = ds.SemanticId('test.overlay.secondary');
}
