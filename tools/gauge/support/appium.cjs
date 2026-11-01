const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const net = require('node:net');
const { spawn, spawnSync } = require('node:child_process');
const { once } = require('node:events');
const { setTimeout: delay } = require('node:timers/promises');
const { createHash, randomUUID } = require('node:crypto');
const { remote } = require('webdriverio');

const root = path.resolve(__dirname, '../../..');
let driver, server, log, directory, recorder;
let recording = false;
const evidence = { schemaVersion: 1, platform: 'iOS', deviceClass: 'Simulator', buildMode: 'debug', flavor: 'dev', status: 'failed', steps: [] };

function command(program, args) {
  const result = spawnSync(program, args, { cwd: root, encoding: 'utf8', timeout: 120000 });
  assert.ifError(result.error);
  assert.equal(result.status, 0, `${program}: ${result.stderr}`);
  return result.stdout;
}

async function freePort() {
  const listener = net.createServer();
  listener.listen(0, '127.0.0.1');
  await once(listener, 'listening');
  const port = listener.address().port;
  await new Promise((resolve) => listener.close(resolve));
  return port;
}

function save() {
  if (!directory) return;
  fs.writeFileSync(path.join(directory, 'manifest.json'), JSON.stringify(evidence, null, 2));
  const escape = (value) => String(value).replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  fs.writeFileSync(path.join(directory, 'index.html'), `<!doctype html><meta charset="utf-8"><title>Gauge Appium evidence</title><h1>Gauge + Appium / iOS Simulator</h1><p>${escape(evidence.status)}</p><a href="manifest.json">Manifest</a> <a href="appium.log">Appium log</a>${evidence.video ? '<video controls style="max-width:100%" src="scenario.mp4"></video>' : ''}${evidence.steps.map((s) => `<h2>${escape(s.name)}</h2><p>${escape(s.status)}</p><a href="${s.tree}">Accessibility tree</a><br><img style="max-width:420px" src="${s.image}">`).join('')}`);
}

async function stop() {
  const errors = [];
  try {
    if (recorder && recorder.pid && recording) {
      assert.equal(recorder.exitCode, null, 'Simulator recorder exited before finalization');
      assert.equal(recorder.signalCode, null, 'Simulator recorder was interrupted before finalization');
      const ended = once(recorder, 'exit');
      recorder.kill('SIGINT');
      const exit = await Promise.race([ended, delay(15000).then(() => null)]);
      if (!exit) {
        recorder.kill('SIGKILL');
        await ended;
        throw new Error('Simulator recorder did not finish');
      }
      assert.equal(exit[0], 0, 'Simulator recorder failed');
      recording = false;
      const file = path.join(directory, 'scenario.mp4');
      const probe = JSON.parse(command('ffprobe', ['-v', 'error', '-count_frames', '-show_entries', 'stream=codec_type,nb_read_frames,width,height,duration', '-of', 'json', file]));
      assert.ok(probe.streams.some((s) => s.codec_type === 'video' && Number(s.nb_read_frames) > 0 && s.width > 0 && s.height > 0), 'No complete recorded video frames');
      command('ffmpeg', ['-v', 'error', '-i', file, '-f', 'null', '-']);
      evidence.video = probe;
    }
  } catch (error) { errors.push(error); }
  try { if (driver) await driver.deleteSession(); } catch (error) { errors.push(error); }
  driver = undefined;
  if (server && server.pid && server.exitCode === null && server.signalCode === null) {
    const ended = once(server, 'exit');
    server.kill('SIGTERM');
    const result = await Promise.race([ended, delay(15000).then(() => null)]);
    if (!result) {
      server.kill('SIGKILL');
      await ended;
      errors.push(new Error('Appium did not stop gracefully'));
    }
  }
  if (log) fs.closeSync(log);
  log = undefined;
  if (directory) {
    evidence.finishedAt = new Date().toISOString();
    evidence.status = !errors.length && evidence.steps.length === 5 && evidence.steps.every((s) => s.status === 'passed') && evidence.video ? 'passed' : 'failed';
    evidence.cleanupErrors = errors.map(String);
    save();
    console.log(`Appium evidence: ${path.join(directory, 'index.html')}`);
    if (evidence.status !== 'passed' && !errors.length) errors.push(new Error('Incomplete or failed Appium scenario evidence'));
  }
  if (errors.length) throw new AggregateError(errors, 'Appium evidence or cleanup failed');
}

async function start() {
  assert.equal(process.platform, 'darwin', 'This adapter currently supports iOS Simulator on macOS');
  assert.equal(process.env.FNOX_PROFILE, 'dev', 'Select FNOX_PROFILE=dev explicitly');
  const udid = process.env.GAUGE_IOS_UDID;
  const app = process.env.GAUGE_IOS_APP;
  assert.ok(udid && app, 'GAUGE_IOS_UDID and GAUGE_IOS_APP are required');
  const simulator = Object.values(JSON.parse(command('xcrun', ['simctl', 'list', 'devices', '--json'])).devices).flat().find((d) => d.udid === udid);
  assert.ok(simulator && simulator.state === 'Booted' && simulator.name.startsWith('Gauge Appium'), 'Use a booted dedicated Gauge Appium Simulator');
  const info = JSON.parse(command('plutil', ['-convert', 'json', '-o', '-', path.join(app, 'Info.plist')]));
  assert.equal(info.CFBundleIdentifier, 'com.h4cca.camel.dev');
  assert.equal(info.DTPlatformName, 'iphonesimulator');
  const kernel = path.join(app, 'Frameworks/App.framework/flutter_assets/kernel_blob.bin');
  assert.ok(fs.existsSync(kernel), 'Use a debug Simulator build containing the Dart kernel');
  command('ffmpeg', ['-version']);
  command('ffprobe', ['-version']);
  const output = path.join(root, 'build/gauge/appium');
  fs.mkdirSync(output, { recursive: true });
  directory = fs.mkdtempSync(path.join(output, 'run-'));
  evidence.startedAt = new Date().toISOString();
  evidence.device = simulator;
  evidence.app = { bundleId: info.CFBundleIdentifier, executableSha256: createHash('sha256').update(fs.readFileSync(path.join(app, info.CFBundleExecutable))).digest('hex'), dartKernelSha256: createHash('sha256').update(fs.readFileSync(kernel)).digest('hex') };
  evidence.source = { revision: command('git', ['rev-parse', 'HEAD']).trim(), dirty: command('git', ['status', '--porcelain']).length > 0, trackedDiffSha256: createHash('sha256').update(command('git', ['diff', 'HEAD'])).digest('hex') };
  save();
  try {
    const port = await freePort();
    const wdaPort = await freePort();
    const mjpegPort = await freePort();
    assert.equal(new Set([port, wdaPort, mjpegPort]).size, 3, 'Appium ports must be distinct');
    const basePath = `/gauge-${randomUUID()}`;
    log = fs.openSync(path.join(directory, 'appium.log'), 'w');
    server = spawn('appium', ['--address', '127.0.0.1', '--port', String(port), '--base-path', basePath, '--log-timestamp', '--log-no-colors'], { cwd: root, env: process.env, stdio: ['ignore', log, log] });
    let startupError;
    server.on('error', (error) => { startupError = error; });
    let ready = false;
    for (let attempt = 0; attempt < 120; attempt++) {
      if (startupError) throw startupError;
      assert.equal(server.exitCode, null, 'Owned Appium process exited during startup');
      try {
        const response = await fetch(`http://127.0.0.1:${port}${basePath}/status`, { signal: AbortSignal.timeout(1000) });
        const status = await response.json();
        if (status.value?.ready && status.value?.build?.version === '3.9.0') { ready = true; break; }
      } catch (_) { /* Wait for this owned server, never reuse a listener. */ }
      await delay(250);
    }
    assert.ok(ready, 'Owned Appium server did not become ready');
    driver = await remote({ hostname: '127.0.0.1', port, path: basePath, logLevel: 'warn', connectionRetryTimeout: 300000, connectionRetryCount: 0, capabilities: {
      platformName: 'iOS', 'appium:automationName': 'XCUITest', 'appium:udid': udid,
      'appium:app': app, 'appium:noReset': true, 'appium:autoLaunch': false,
      'appium:autoAcceptAlerts': false, 'appium:wdaLocalPort': wdaPort,
      'appium:mjpegServerPort': mjpegPort, 'appium:wdaLaunchTimeout': 240000,
      'appium:newCommandTimeout': 180, 'appium:showXcodeLog': false,
    } });
    evidence.sessionId = driver.sessionId;
    evidence.osVersion = driver.capabilities.platformVersion;
    await driver.terminateApp(info.CFBundleIdentifier);
    await driver.activateApp(info.CFBundleIdentifier);
    await driver.takeScreenshot();
    recorder = spawn('xcrun', ['simctl', 'io', udid, 'recordVideo', '--codec=h264', path.join(directory, 'scenario.mp4')], { stdio: ['ignore', 'pipe', 'pipe'] });
    let recorderError;
    let recorderReady = false;
    recorder.on('error', (error) => { recorderError = error; });
    const output = (data) => {
      const message = data.toString();
      fs.appendFileSync(path.join(directory, 'recording.log'), message);
      if (message.includes('Recording started')) recorderReady = true;
    };
    recorder.stdout.on('data', output);
    recorder.stderr.on('data', output);
    recording = true;
    for (let attempt = 0; attempt < 100; attempt++) {
      if (recorderError) throw recorderError;
      assert.equal(recorder.exitCode, null, 'Simulator recorder exited early');
      if (recorderReady) break;
      await delay(100);
    }
    assert.ok(recorderReady, 'Simulator recording did not become ready');
    evidence.recordingBackend = 'xcrun simctl io recordVideo';
  } catch (error) {
    evidence.startupError = String(error);
    try { await stop(); } catch (_) { /* Preserve startup error. */ }
    throw error;
  }
}

async function cancelAuthentication() {
  await driver.waitUntil(async () => {
    const alert = await driver.$('-ios class chain:**/XCUIElementTypeAlert');
    if (await alert.isExisting()) {
      assert.match(await driver.getAlertText(), /auth0/i, 'Unexpected native permission dialog');
      await driver.acceptAlert();
      return false;
    }
    return (await driver.$('~TopBrowserBar')).isDisplayed();
  }, { timeout: 60000, interval: 250, timeoutMsg: 'Authentication browser did not appear' });
  const browser = await driver.$('~TopBrowserBar');
  const cancel = await browser.$('-ios predicate string:type == "XCUIElementTypeButton" AND (label == "Cancel" OR label == "キャンセル")');
  await cancel.waitForDisplayed({ timeout: 60000 });
  await cancel.click();
  await (await driver.$('~screen.login')).waitForDisplayed({ timeout: 30000 });
}

async function verifyLogin() {
  await (await driver.$('~screen.login')).waitForExist({ timeout: 30000 });
  const button = await driver.$('~login.submit');
  await button.waitForDisplayed({ timeout: 30000 });
  assert.ok(await button.isEnabled(), 'Sign-in button must be enabled');
}

async function signIn() {
  await (await driver.$('~login.submit')).click();
}

async function capture(info) {
  assert.ok(driver, 'Missing Appium session');
  const number = evidence.steps.length + 1;
  const image = `step-${number}.png`;
  const tree = `step-${number}.xml`;
  await driver.saveScreenshot(path.join(directory, image));
  command('ffmpeg', ['-v', 'error', '-i', path.join(directory, image), '-f', 'null', '-']);
  fs.writeFileSync(path.join(directory, tree), await driver.getPageSource());
  assert.ok(info.currentStep?.step?.actualStepText, 'Gauge did not supply current step metadata');
  evidence.steps.push({ name: info.currentStep.step.actualStepText, status: info.currentStep.isFailed ? 'failed' : 'passed', image, tree, at: new Date().toISOString() });
  save();
}

module.exports = { start, stop, cancelAuthentication, verifyLogin, signIn, capture };
