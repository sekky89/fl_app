import 'package:design_system/design_system.dart' as ds;

abstract final class TestAutomationIds {
  static const primary = ds.AutomationId('test.primary');
  static const secondary = ds.AutomationId('test.secondary');
  static const disabled = ds.AutomationId('test.disabled');
  static const loading = ds.AutomationId('test.loading');
  static const state = ds.AutomationId('test.state');
  static const stateAction = ds.AutomationId('test.state.action');
  static const dialog = ds.AutomationId('test.dialog');
  static const dialogCancel = ds.AutomationId('test.dialog.cancel');
  static const dialogConfirm = ds.AutomationId('test.dialog.confirm');
  static const sheet = ds.AutomationId('test.sheet');
  static const overlay = ds.AutomationId('test.overlay');
  static const overlayPrimary = ds.AutomationId('test.overlay.primary');
  static const overlaySecondary = ds.AutomationId('test.overlay.secondary');
}
