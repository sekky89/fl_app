import assert from 'node:assert/strict';
import { AfterStep, AfterSuite, BeforeSuite, Step, type ExecutionContext } from 'gauge-ts';
import * as device from '../support/appium';

export default class AuthenticationSteps {
  @BeforeSuite()
  start() { return device.start(); }

  @AfterStep()
  capture(context: ExecutionContext) {
    const currentStep = context.getCurrentStep();
    const text = currentStep?.getDynamicText() ?? currentStep?.getText();
    const failed = currentStep?.getIsFailing();
    assert.ok(text && typeof failed === 'boolean', 'Gauge did not supply current step metadata');
    return device.capture({ currentStep: { step: { actualStepText: text }, isFailed: failed } });
  }

  @AfterSuite()
  stop() { return device.stop(); }

  @Step('起動時の認証画面をキャンセルする')
  cancelInitialAuthentication() { return device.cancelAuthentication(); }

  @Step('ログイン画面とログインボタンを識別子で確認する')
  verifyLogin() { return device.verifyLogin(); }

  @Step('識別子でログインボタンを押す')
  signIn() { return device.signIn(); }

  @Step('再表示された認証画面をキャンセルする')
  cancelAuthentication() { return device.cancelAuthentication(); }
}
