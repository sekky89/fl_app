import * as assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';

const installed: unknown = JSON.parse(execFileSync('appium', ['driver', 'list', '--installed', '--json'], { encoding: 'utf8' }));
assert.ok(typeof installed === 'object' && installed !== null && !Array.isArray(installed), 'Expected installed driver metadata');
if ('xcuitest' in installed && installed.xcuitest) {
  assert.ok(typeof installed.xcuitest === 'object' && 'version' in installed.xcuitest, 'Invalid XCUITest metadata');
  assert.equal(installed.xcuitest.version, '13.7.0', 'Remove the different project-local XCUITest version before installing');
} else {
  execFileSync('appium', ['driver', 'install', '--source=npm', 'appium-xcuitest-driver@13.7.0'], { stdio: 'inherit' });
}
