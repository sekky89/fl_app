import 'package:design_system/design_system.dart';

abstract final class TestAutomationIds {
  static const primary = AutomationId('test.primary');
  static const secondary = AutomationId('test.secondary');
  static const disabled = AutomationId('test.disabled');
  static const loading = AutomationId('test.loading');
  static const state = AutomationId('test.state');
  static const stateAction = AutomationId('test.state.action');
  static const dialog = AutomationId('test.dialog');
  static const dialogCancel = AutomationId('test.dialog.cancel');
  static const dialogConfirm = AutomationId('test.dialog.confirm');
  static const sheet = AutomationId('test.sheet');
  static const overlay = AutomationId('test.overlay');
  static const overlayPrimary = AutomationId('test.overlay.primary');
  static const overlaySecondary = AutomationId('test.overlay.secondary');
}
