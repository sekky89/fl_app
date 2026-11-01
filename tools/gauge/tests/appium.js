if (process.env.GAUGE_DEVICE_TEST === '1') {
  const device = require('../support/appium.cjs');
  beforeSuite(() => device.start());
  afterStep((info) => device.capture(info));
  afterSuite(() => device.stop());

  step('起動時の認証画面をキャンセルする', () => device.cancelAuthentication());
  step('ログイン画面とログインボタンを識別子で確認する', () => device.verifyLogin());
  step('識別子でログインボタンを押す', () => device.signIn());
  step('再表示された認証画面をキャンセルする', () => device.cancelAuthentication());
}
