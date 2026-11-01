const assert = require('node:assert/strict');
const { execFileSync } = require('node:child_process');

const installed = JSON.parse(execFileSync('appium', ['driver', 'list', '--installed', '--json'], { encoding: 'utf8' }));
if (installed.xcuitest) {
  assert.equal(installed.xcuitest.version, '12.22.8', 'Remove the different project-local XCUITest version before installing');
} else {
  execFileSync('appium', ['driver', 'install', '--source=npm', 'appium-xcuitest-driver@12.22.8'], { stdio: 'inherit' });
}
