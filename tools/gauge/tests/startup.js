const assert = require('node:assert/strict');
const { spawnSync } = require('node:child_process');
const path = require('node:path');
const fs = require('node:fs');
const { pathToFileURL } = require('node:url');
const { Buffer } = require('node:buffer');
const { createHash } = require('node:crypto');
const { crc32, inflateSync } = require('node:zlib');

const root = path.resolve(__dirname, '../../..');
const testFile = 'test/ui/startup/startup_failure_test.dart';
const evidenceRoot = path.join(root, 'build/gauge/evidence');
fs.mkdirSync(evidenceRoot, { recursive: true });
const runDirectory = fs.mkdtempSync(path.join(evidenceRoot, 'run-'));
const results = [];
const flutterPath = spawnSync('mise', ['which', 'flutter'], { cwd: root, encoding: 'utf8' });
assert.equal(flutterPath.status, 0, flutterPath.stderr);
const fontDirectory = path.join(path.dirname(fs.realpathSync(flutterPath.stdout.trim())), 'cache/artifacts/material_fonts');

function git(...args) {
  const result = spawnSync('git', args, { cwd: root, encoding: 'utf8' });
  assert.ifError(result.error);
  assert.equal(result.status, 0, result.stderr);
  return result.stdout;
}
const source = {
  revision: git('rev-parse', 'HEAD').trim(),
  dirty: git('status', '--porcelain').length > 0,
  trackedDiffSha256: createHash('sha256').update(git('diff', 'HEAD')).digest('hex'),
};

function validatePng(bytes) {
  assert.ok(bytes.subarray(0, 8).equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10])), 'Invalid PNG signature');
  const data = [];
  let ended = false;
  let header = false;
  for (let offset = 8; offset < bytes.length;) {
    assert.ok(offset + 12 <= bytes.length, 'Truncated PNG chunk');
    const size = bytes.readUInt32BE(offset);
    const end = offset + 12 + size;
    assert.ok(end <= bytes.length, 'Truncated PNG data');
    const type = bytes.toString('ascii', offset + 4, offset + 8);
    assert.equal(crc32(bytes.subarray(offset + 4, end - 4)), bytes.readUInt32BE(end - 4), 'PNG checksum mismatch');
    if (!header) {
      assert.equal(type, 'IHDR');
      assert.equal(size, 13);
      assert.ok(bytes.readUInt32BE(offset + 8) > 0 && bytes.readUInt32BE(offset + 12) > 0);
      header = true;
    }
    if (type === 'IDAT') data.push(bytes.subarray(offset + 8, end - 4));
    if (type === 'IEND') {
      assert.equal(size, 0);
      assert.equal(end, bytes.length);
      ended = true;
    }
    offset = end;
  }
  assert.ok(ended && data.length > 0, 'Incomplete PNG');
  assert.ok(inflateSync(Buffer.concat(data)).length > 0, 'Empty PNG pixels');
}

function saveIndex() {
  fs.writeFileSync(path.join(runDirectory, 'manifest.json'), JSON.stringify({
    schemaVersion: 1,
    platform: process.platform,
    deviceClass: 'host-widget-test',
    buildMode: 'debug',
    flavor: 'fixture',
    source,
    results,
  }, null, 2));
  const escape = (text) => text.replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
  fs.writeFileSync(path.join(runDirectory, 'index.html'), `<!doctype html><meta charset="utf-8"><title>Gauge evidence</title><h1>Gauge evidence</h1><p>Host widget tests / debug / fixture</p>${results.map((item) => `<section><h2>${escape(item.name)}</h2><p>${item.status}</p><a href="${item.id}/flutter.log">Flutter log</a>${item.screenshots.map((file) => `<figure><img style="max-width:100%" src="${item.id}/${file}"><figcaption>${file}</figcaption></figure>`).join('')}</section>`).join('')}`);
}

// Reuse the existing UI assertions and fixtures; each step is one complete flow.
function verifyWidgetFlow(name) {
  const id = `scenario-${results.length + 1}`;
  const directory = path.join(runDirectory, id);
  fs.mkdirSync(directory);
  const record = { id, name, startedAt: new Date().toISOString(), status: 'failed', screenshots: [] };
  results.push(record);
  const result = spawnSync(
    'mise',
    ['run', 'test:gauge:widget', testFile, '--plain-name', name, '--machine', `--dart-define=GAUGE_EVIDENCE_DIR=${directory}`, `--dart-define=GAUGE_EVIDENCE_FONT_DIR=${fontDirectory}`],
    { cwd: root, encoding: 'utf8', timeout: 110000, maxBuffer: 8 * 1024 * 1024 },
  );
  fs.writeFileSync(path.join(directory, 'flutter.log'), `${result.stdout || ''}\n${result.stderr || ''}`);
  try {
    assert.ifError(result.error);
    assert.equal(result.status, 0, `${result.stdout}\n${result.stderr}`);

    const events = result.stdout.split('\n').filter((line) => line.startsWith('{')).map((line) => JSON.parse(line));
    const selected = events.filter((event) => event.type === 'testStart' && event.test.name === name);
    assert.equal(selected.length, 1, `Expected exactly one matching widget test: ${result.stdout}`);
    const completed = events.filter((event) => event.type === 'testDone' && event.testID === selected[0].test.id);
    assert.equal(completed.length, 1, 'Widget test did not complete');
    assert.equal(completed[0].result, 'success');
    assert.equal(completed[0].skipped, false);
    assert.ok(events.some((event) => event.type === 'done' && event.success === true), 'Missing successful test run completion');
    const files = fs.readdirSync(directory).filter((file) => file.endsWith('.png'));
    assert.equal(files.length, name.startsWith('retryable') ? 2 : 1, 'Missing screenshot checkpoints');
    for (const file of files) {
      const bytes = fs.readFileSync(path.join(directory, file));
      validatePng(bytes);
    }
    record.status = 'passed';
  } finally {
    record.screenshots = fs.readdirSync(directory).filter((file) => file.endsWith('.png')).sort();
    record.finishedAt = new Date().toISOString();
    saveIndex();
    console.log(`Evidence: ${pathToFileURL(path.join(runDirectory, 'index.html')).href}`);
  }
}

step('起動処理が一度失敗しても、再試行するとログイン画面が表示される', () => {
  verifyWidgetFlow('retryable startup failure offers recovery and retry completes bootstrap');
});

step('起動設定が不正な場合、エラーを表示して再試行を提供しない', () => {
  verifyWidgetFlow('invalid configuration is classified as fatal without retry');
});
